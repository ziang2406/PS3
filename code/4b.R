# Run from the repository root with Rscript code/4b.R.

# Reuse the calibration, numerical methods, and converged monthly-dividend
# price-dividend ratio from Question 4(a). The base$pd object is not annualized.
source("code/4a.R")

quadrature <- joint_normal_rule(base$gh_nodes, shock_covariance)
lambda_grid <- lambda(base$grid)
next_state <- (1 - phi) * s_bar + phi * base$grid +
  outer(lambda_grid, quadrature$consumption)

next_pd <- matrix(
  linear_interpolate(base$grid, base$pd, as.vector(next_state)),
  nrow = length(base$grid),
  ncol = length(quadrature$weights)
)

monthly_log_equity_return_by_node <-
  matrix(g + quadrature$dividend,
         nrow = length(base$grid),
         ncol = length(quadrature$weights), byrow = TRUE) +
  log1p(next_pd) - log(base$pd)

expected_monthly_log_equity_return <-
  as.vector(monthly_log_equity_return_by_node %*% quadrature$weights)
monthly_log_risk_free_rate <-
  -log(delta) + gamma * g - gamma / 2 * (1 - phi)

annual_log_equity_return <- 12 * expected_monthly_log_equity_return
annual_log_risk_free_rate <- 12 * monthly_log_risk_free_rate

output <- data.frame(
  s = base$grid,
  S = exp(base$grid),
  expected_log_equity_return_monthly = expected_monthly_log_equity_return,
  log_risk_free_rate_monthly = monthly_log_risk_free_rate,
  expected_log_equity_return_annual = annual_log_equity_return,
  log_risk_free_rate_annual = annual_log_risk_free_rate,
  expected_log_equity_return_annual_pct = 100 * annual_log_equity_return,
  log_risk_free_rate_annual_pct = 100 * annual_log_risk_free_rate
)
write.csv(output, "figures/4b_returns.csv", row.names = FALSE)

pdf("figures/4b_returns.pdf", width = 7.2, height = 5.2)
plot(output$S, output$expected_log_equity_return_annual_pct,
     type = "l", lwd = 2, col = "#1F5A7A",
     xlab = expression(S == e^s), ylab = "Annualized log return (%)",
     main = "Campbell-Cochrane Expected Equity and Risk-Free Returns")
abline(h = 100 * annual_log_risk_free_rate,
       lty = 2, lwd = 1.5, col = "#A33B20")
legend("topright",
       legend = c(expression(E[r[e]]), expression(r[f])),
       col = c("#1F5A7A", "#A33B20"), lty = c(1, 2),
       lwd = c(2, 1.5), bty = "n")
dev.off()

cat(sprintf("State grid: [%0.6f, %0.6f], points=%d\n",
            min(base$grid), max(base$grid), length(base$grid)))
cat(sprintf("Monthly expected log equity return range: [%0.8f, %0.8f]\n",
            min(expected_monthly_log_equity_return),
            max(expected_monthly_log_equity_return)))
cat(sprintf("Monthly log risk-free rate: %0.8f\n",
            monthly_log_risk_free_rate))
cat(sprintf("Annualized expected log equity return range: [%0.4f%%, %0.4f%%]\n",
            100 * min(annual_log_equity_return),
            100 * max(annual_log_equity_return)))
cat(sprintf("Annualized log risk-free rate: %0.4f%%\n",
            100 * annual_log_risk_free_rate))
cat(sprintf("Finite return values: %s\n",
            if (all(is.finite(as.matrix(output)))) "yes" else "no"))
