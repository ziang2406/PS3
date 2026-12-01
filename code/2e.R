# Run from the repository root with Rscript code/2e.R.
if (!requireNamespace("sandwich", quietly = TRUE)) {
  stop("Install the R package 'sandwich' before running Q2(e).")
}

data <- read.csv("data/ICAPMfactors_2024.csv")
data <- data[order(data$YEAR, data$MONTH), ]
month <- as.Date(sprintf("%04d-%02d-01", data$YEAR, data$MONTH))
F <- as.matrix(data[c("rM", "rE", "rV")])
n <- nrow(F)
stopifnot(n > 4L, !anyNA(month),
          all(month == seq(min(month), max(month), by = "month")),
          all(is.finite(F)))

# M = design %*% theta, and the moments are (M - 1, M * F).
instruments <- cbind(1, F)
design <- cbind(1, -F)
target <- c(1, 0, 0, 0)
jacobian <- crossprod(instruments, design) / n
theta <- drop(solve(jacobian, target))
moments <- instruments * drop(design %*% theta)
moments[, 1] <- moments[, 1] - 1
stopifnot(max(abs(colMeans(moments))) < 1e-10)

# Automatic Newey-West bandwidth on the four moment series with no prewhitening.
bandwidth <- sandwich::bwNeweyWest(moments, kernel = "Bartlett", prewhite = FALSE)
lag <- floor(bandwidth)
stopifnot(is.finite(lag), lag >= 0, lag < n)
omega <- crossprod(moments) / n
for (j in seq_len(lag)) {
  gamma_j <- crossprod(moments[(j + 1L):n, , drop = FALSE],
                       moments[seq_len(n - j), , drop = FALSE]) / n
  omega <- omega + (1 - j / (lag + 1)) * (gamma_j + t(gamma_j))
}
inverse_jacobian <- solve(jacobian)
vcov <- inverse_jacobian %*% omega %*% t(inverse_jacobian) / n
nw_se <- sqrt(diag(vcov))
monthly_sd <- apply(F, 2, sd)
estimates <- data.frame(
  parameter = c("a", "b_M", "b_E", "b_V"),
  estimate = theta,
  monthly_sd = c(NA_real_, unname(monthly_sd)),
  standardized = c(NA_real_, theta[-1] * unname(monthly_sd)),
  nw_se = nw_se,
  nw_t = theta / nw_se
)
stopifnot(all(is.finite(estimates$nw_t)), all(nw_se > 0))

results <- list(start_month = format(min(month), "%Y-%m"),
                end_month = format(max(month), "%Y-%m"), T = n,
                bandwidth = bandwidth, lag = lag,
                mean_moments = colMeans(moments),
                identity_objective = sum(colMeans(moments)^2),
                estimates = estimates)
writeLines(trimws(capture.output(dput(results, control = "all")), which = "right"),
           "figures/2e.R")

format_cell <- function(x, digits) {
  ifelse(is.na(x), "--", formatC(x, digits = digits, format = "f"))
}
labels <- c("$a$", "$b_M$", "$b_E$", "$b_V$")
table_rows <- paste(labels, format_cell(theta, 6),
                    format_cell(estimates$monthly_sd, 6),
                    format_cell(estimates$standardized, 6),
                    format_cell(nw_se, 6), format_cell(estimates$nw_t, 3),
                    sep = " & ")
note <- sprintf(paste0(
  "Sample: %s through %s ($T=%d$). Monthly factor returns are in decimals. ",
  "Standardized loadings are $\\widehat b$ times the factor's sample SD. ",
  "The model uses identity-weighted GMM with $E[M_t]=1$. ",
  "Newey--West standard errors and $t$-statistics use the Bartlett kernel ",
  "with automatic lag selection (lag %d) and no prewhitening."),
  results$start_month, results$end_month, n, lag)
writeLines(c("\\begin{minipage}{\\linewidth}", "\\centering",
             "\\textbf{ICAPM Factor Loadings from Linear SDF GMM}\\par\\medskip",
             "\\begin{tabular}{lrrrrr}", "\\toprule",
             "Parameter & Raw estimate & Monthly SD & Standardized & NW SE & NW $t$ \\\\",
             "\\midrule", paste0(table_rows, " \\\\"), "\\bottomrule",
             "\\end{tabular}\\par\\smallskip",
             paste0("{\\footnotesize\\raggedright\\textit{Notes.} ", note, "\\par}"),
             "\\end{minipage}"), "figures/2e.tex")

cat(sprintf("Sample: %s through %s (T = %d); Newey-West lag: %d\n",
            results$start_month, results$end_month, n, lag))
print(estimates, row.names = FALSE)
