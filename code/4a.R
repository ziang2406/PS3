# Run from the repository root with Rscript code/4a.R.

g <- 0.0189 / 12
sigma_c <- 0.0150 / sqrt(12)
sigma_d <- 0.112 / sqrt(12)
rho_cd <- 0.2
sigma_cd <- rho_cd * sigma_c * sigma_d
phi <- 0.87^(1 / 12)
delta <- 0.89^(1 / 12)
gamma <- 2
S_bar <- 0.057
s_bar <- log(S_bar)
s_max <- s_bar + 0.5 * (1 - S_bar^2)
shock_covariance <- matrix(c(sigma_c^2, sigma_cd,
                             sigma_cd, sigma_d^2), 2, 2)

lambda <- function(s) {
  ifelse(s <= s_max,
         sqrt(pmax(0, 1 - 2 * (s - s_bar))) / S_bar - 1,
         0)
}

# Gauss-Hermite rule for expectations under a standard normal distribution.
normal_gh_rule <- function(n) {
  jacobi <- matrix(0, n, n)
  off_diagonal <- sqrt(seq_len(n - 1) / 2)
  jacobi[cbind(seq_len(n - 1), 2:n)] <- off_diagonal
  jacobi[cbind(2:n, seq_len(n - 1))] <- off_diagonal
  decomposition <- eigen(jacobi, symmetric = TRUE)
  ordering <- order(decomposition$values)
  list(nodes = sqrt(2) * decomposition$values[ordering],
       weights = decomposition$vectors[1, ordering]^2)
}

joint_normal_rule <- function(n, covariance) {
  one_dimensional <- normal_gh_rule(n)
  index <- expand.grid(first = seq_len(n), second = seq_len(n))
  independent_nodes <- rbind(one_dimensional$nodes[index$first],
                             one_dimensional$nodes[index$second])
  transformed_nodes <- t(chol(covariance)) %*% independent_nodes
  list(consumption = transformed_nodes[1, ],
       dividend = transformed_nodes[2, ],
       weights = one_dimensional$weights[index$first] *
         one_dimensional$weights[index$second])
}

# Linear interpolation with genuine linear extrapolation beyond the endpoints.
linear_interpolate <- function(grid, values, query) {
  interval <- findInterval(query, grid)
  inside <- interval >= 1L & interval < length(grid)
  bounded_interval <- pmin(pmax(interval, 1L), length(grid) - 1L)
  left <- grid[bounded_interval]
  weight <- (query - left) /
    (grid[bounded_interval + 1L] - left)
  interpolated <- values[bounded_interval] +
    weight * (values[bounded_interval + 1L] - values[bounded_interval])
  if (any(!inside)) {
    log_values <- log(values)
    interpolated[!inside] <- exp(
      log_values[bounded_interval[!inside]] +
        weight[!inside] *
        (log_values[bounded_interval[!inside] + 1L] -
           log_values[bounded_interval[!inside]])
    )
  }
  interpolated
}

make_interpolation_plan <- function(grid, query) {
  interval <- findInterval(query, grid)
  inside <- interval >= 1L & interval < length(grid)
  interval <- pmin(pmax(interval, 1L), length(grid) - 1L)
  weight <- (query - grid[interval]) /
    (grid[interval + 1L] - grid[interval])
  list(interval = interval, weight = weight, outside = !inside)
}

apply_interpolation_plan <- function(values, plan) {
  interpolated <- values[plan$interval] +
    plan$weight *
    (values[plan$interval + 1L] - values[plan$interval])
  if (any(plan$outside)) {
    log_values <- log(values)
    interpolated[plan$outside] <- exp(
      log_values[plan$interval[plan$outside]] +
        plan$weight[plan$outside] *
        (log_values[plan$interval[plan$outside] + 1L] -
           log_values[plan$interval[plan$outside]])
    )
  }
  interpolated
}

solve_pd <- function(lower, upper, grid_points, gh_nodes,
                     initial_value, tolerance = 1e-9,
                     maximum_iterations = 20000L) {
  grid <- seq(lower, upper, length.out = grid_points)
  quadrature <- joint_normal_rule(gh_nodes, shock_covariance)
  lambda_grid <- lambda(grid)
  next_state <- (1 - phi) * s_bar + phi * grid +
    outer(lambda_grid, quadrature$consumption)
  pricing_kernel <- exp(
    log(delta) + (1 - gamma) * g +
      gamma * (1 - phi) * (grid - s_bar) -
      outer(gamma * (1 + lambda_grid), quadrature$consumption) +
      matrix(quadrature$dividend, nrow = grid_points,
             ncol = length(quadrature$dividend), byrow = TRUE)
  )
  weighted_kernel <- sweep(pricing_kernel, 2, quadrature$weights, "*")
  outside <- next_state < lower | next_state > upper
  outside_weight <- rowSums(matrix(quadrature$weights,
                                   nrow = grid_points,
                                   ncol = length(quadrature$weights),
                                   byrow = TRUE) * outside)
  interpolation_plan <- make_interpolation_plan(grid, as.vector(next_state))

  pd <- rep(initial_value, grid_points)
  error <- Inf
  for (iteration in seq_len(maximum_iterations)) {
    interpolated <- matrix(
      apply_interpolation_plan(pd, interpolation_plan),
      nrow = grid_points, ncol = ncol(next_state)
    )
    updated <- rowSums(weighted_kernel * (1 + interpolated))
    error <- max(abs(updated - pd) / (1 + abs(pd)))
    pd <- updated
    if (!all(is.finite(pd)) || any(pd <= 0)) {
      stop("Function iteration produced a nonpositive or nonfinite PD value.")
    }
    if (error < tolerance) break
  }
  if (iteration == maximum_iterations && error >= tolerance) {
    stop("Function iteration failed to converge.")
  }
  list(grid = grid, pd = pd, iterations = iteration, error = error,
       lower = lower, upper = upper, grid_points = grid_points,
       gh_nodes = gh_nodes, quadrature_points = gh_nodes^2,
       outside_count = sum(outside),
       outside_weight = outside_weight,
       outside_weight_max = max(outside_weight),
       next_state_min = min(next_state),
       next_state_max = max(next_state))
}

base <- solve_pd(lower = -14, upper = s_max + 0.40,
                 grid_points = 1801, gh_nodes = 21,
                 initial_value = 20)
validation <- solve_pd(lower = -15, upper = s_max + 0.50,
                       grid_points = 2201, gh_nodes = 25,
                       initial_value = 60)
validation_on_base <- linear_interpolate(validation$grid, validation$pd,
                                         base$grid)
validation_absolute <- max(abs(validation_on_base - base$pd))
validation_relative <- max(abs(validation_on_base - base$pd) /
                             (1 + abs(base$pd)))
reported_region <- base$grid >= s_bar - 4
validation_absolute_reported <- max(
  abs(validation_on_base[reported_region] - base$pd[reported_region])
)
validation_relative_reported <- max(
  abs(validation_on_base[reported_region] - base$pd[reported_region]) /
    (1 + abs(base$pd[reported_region]))
)
outside_weight_reported <- max(base$outside_weight[reported_region])

output <- data.frame(s = base$grid, S = exp(base$grid),
                     PD = base$pd / 12)
write.csv(output, "figures/4a_PD.csv", row.names = FALSE)

png("figures/4a_PD.png", width = 7.2, height = 5.2,
    units = "in", res = 300)
plot(output$S, output$PD, type = "l", lwd = 2, col = "#1F5A7A",
     xlab = expression(S == e^s),
     ylab = "P/D (annual dividend denominator)",
     main = "Campbell-Cochrane Annualized Price-Dividend Ratio")
abline(v = S_bar, lty = 2, col = "gray45")
legend("topright", legend = c(expression(PD(S)), expression(bar(S))),
       col = c("#1F5A7A", "gray45"), lty = c(1, 2), lwd = c(2, 1),
       bty = "n")
dev.off()

report_run <- function(label, result) {
  cat(sprintf(
    paste0("%s: grid [%0.6f, %0.6f], points=%d, GH=%d per dimension ",
           "(%d joint), iterations=%d, error=%.3e, outside=%d, ",
           "max outside weight=%.3e, next states [%0.6f, %0.6f]\n"),
    label, result$lower, result$upper, result$grid_points, result$gh_nodes,
    result$quadrature_points, result$iterations, result$error,
    result$outside_count, result$outside_weight_max,
    result$next_state_min, result$next_state_max
  ))
}

report_run("Base", base)
report_run("Validation", validation)
cat(sprintf("Monthly-denominator PD range: [%0.8f, %0.8f]\n",
            min(base$pd), max(base$pd)))
cat(sprintf("Annual-denominator PD range: [%0.8f, %0.8f]\n",
            min(output$PD), max(output$PD)))
cat(sprintf("Validation max absolute difference: %.6e\n",
            validation_absolute))
cat(sprintf("Validation max relative difference: %.6e\n",
            validation_relative))
cat(sprintf("Reported region: s >= %.6f (S >= %.6e)\n",
            s_bar - 4, exp(s_bar - 4)))
cat(sprintf("Reported-region max outside weight: %.6e\n",
            outside_weight_reported))
cat(sprintf("Reported-region validation max absolute difference: %.6e\n",
            validation_absolute_reported))
cat(sprintf("Reported-region validation max relative difference: %.6e\n",
            validation_relative_reported))
for (distance in c(1, 2, 3)) {
  region <- base$grid >= s_bar - distance
  cat(sprintf(
    paste0("Region s >= s_bar-%d: max absolute difference %.6e, ",
           "max relative difference %.6e\n"),
    distance,
    max(abs(validation_on_base[region] - base$pd[region])),
    max(abs(validation_on_base[region] - base$pd[region]) /
          (1 + abs(base$pd[region])))
  ))
}
