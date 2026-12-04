# Run from the repository root with Rscript code/4c.R.

# Reuse the Q4(a) calibration, interpolation method, and converged
# monthly-dividend price-dividend ratio. The base$pd object is not annualized.
source("code/4a.R")

seed <- 8200L
months <- 500000L
set.seed(seed)

independent_normals <- matrix(rnorm(2L * months), ncol = 2L)
consumption_shock <- sigma_c * independent_normals[, 1L]
dividend_shock <- sigma_d * (
  rho_cd * independent_normals[, 1L] +
    sqrt(1 - rho_cd^2) * independent_normals[, 2L]
)

# s[t] is the state after observing the shocks dated t.
state <- numeric(months)
previous_state <- s_bar
for (month in seq_len(months)) {
  state[month] <- (1 - phi) * s_bar + phi * previous_state +
    lambda(previous_state) * consumption_shock[month]
  previous_state <- state[month]
}
lagged_state <- c(s_bar, state[-months])

pd_current <- linear_interpolate(base$grid, base$pd, state)
pd_lagged <- linear_interpolate(base$grid, base$pd, lagged_state)
monthly_log_equity_return <- g + dividend_shock +
  log1p(pd_current) - log(pd_lagged)
monthly_log_risk_free_rate <-
  -log(delta) + gamma * g - gamma / 2 * (1 - phi)

years <- months %/% 12L
used_months <- 12L * years
annual_log_equity_return <- colSums(matrix(
  monthly_log_equity_return[seq_len(used_months)], nrow = 12L
))
annual_log_risk_free_rate <- 12 * monthly_log_risk_free_rate
annual_excess_log_return <- annual_log_equity_return -
  annual_log_risk_free_rate

mean_excess_return <- mean(annual_excess_log_return)
volatility_excess_return <- sd(annual_excess_log_return)
sharpe_ratio <- mean_excess_return / volatility_excess_return

summary_output <- data.frame(
  simulation_months = months,
  complete_years = years,
  seed = seed,
  annual_mean_excess_return = mean_excess_return,
  annual_mean_excess_return_pct = 100 * mean_excess_return,
  annual_excess_return_volatility = volatility_excess_return,
  annual_excess_return_volatility_pct = 100 * volatility_excess_return,
  sharpe_ratio = sharpe_ratio
)
write.csv(summary_output, "figures/4c_simulation_summary.csv",
          row.names = FALSE)

# Small infix helper used only to keep the LaTeX note readable.
`%+%` <- paste0
latex_table <- c(
  "\\begin{table}[htbp]",
  "\\centering",
  "\\caption{Simulated Annual Excess Log Return Moments}",
  "\\label{tab:q4c-simulation}",
  "\\begin{tabular}{l r}",
  "\\hline",
  "Moment & Estimate \\\\",
  "\\hline",
  sprintf("Mean annual excess return (\\%%) & %.4f \\\\",
          100 * mean_excess_return),
  sprintf("Annual excess return volatility (\\%%) & %.4f \\\\",
          100 * volatility_excess_return),
  sprintf("Sharpe ratio & %.4f \\\\", sharpe_ratio),
  "\\hline",
  "\\end{tabular}",
  sprintf("\\begin{minipage}{0.78\\textwidth}\\footnotesize\\textit{Notes:} " %+%
            "Simulation uses %s months, forming %s complete non-overlapping " %+%
            "12-month blocks. Monthly log returns are summed within each year.\\end{minipage}",
          format(months, big.mark = ","), format(years, big.mark = ",")),
  "\\end{table}"
)
writeLines(latex_table, "figures/4c_simulation_summary.tex")

cat(sprintf("Seed: %d; simulated months: %d; complete years: %d\n",
            seed, months, years))
cat(sprintf(
  paste0("Consumption shock: mean=% .3e, sd=%.8f (target %.8f); ",
         "dividend shock: mean=% .3e, sd=%.8f (target %.8f)\n"),
  mean(consumption_shock), sd(consumption_shock), sigma_c,
  mean(dividend_shock), sd(dividend_shock), sigma_d
))
cat(sprintf("Shock correlation: %.6f (target %.6f)\n",
            cor(consumption_shock, dividend_shock), rho_cd))
cat(sprintf("Simulated state range: [%.6f, %.6f]\n",
            min(state), max(state)))
cat(sprintf("Q4(a) PD grid: [%.6f, %.6f]; states outside grid: %d\n",
            min(base$grid), max(base$grid),
            sum(state < min(base$grid) | state > max(base$grid))))
cat(sprintf("Annual mean excess log return: %.4f%%\n",
            100 * mean_excess_return))
cat(sprintf("Annual excess log return volatility: %.4f%%\n",
            100 * volatility_excess_return))
cat(sprintf("Sharpe ratio: %.4f\n", sharpe_ratio))
