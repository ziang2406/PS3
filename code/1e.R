# Run from the repository root with Rscript code/1e.R.
# Dependency: sandwich.
if (!requireNamespace("sandwich", quietly = TRUE)) {
  stop("Install the R package 'sandwich' before running Q1(e).")
}

read_monthly <- function(path, header_pattern, section = NULL) {
  lines <- readLines(path, warn = FALSE)
  if (!is.null(section)) {
    marker <- which(trimws(lines) == section)
    stopifnot(length(marker) == 1L)
    lines <- lines[seq.int(marker + 1L, length(lines))]
  }
  header <- grep(header_pattern, lines)
  stopifnot(length(header) > 0L)
  header <- header[1]
  following <- lines[seq.int(header + 1L, length(lines))]
  monthly <- grepl("^\\s*[0-9]{6},", following)
  end <- match(FALSE, monthly) - 1L
  if (is.na(end)) end <- length(monthly)
  stopifnot(end > 0L)
  data <- read.csv(text = paste(c(lines[header], following[seq_len(end)]),
                               collapse = "\n"), check.names = FALSE)
  names(data)[1] <- "month"
  stopifnot(!anyDuplicated(data$month))
  data
}

portfolios <- read_monthly("data/25_Portfolios.csv", "^,SMALL LoBM,",
                           "Average Value Weighted Returns -- Monthly")
factors <- read_monthly("data/FF3.csv", "^,Mkt-RF,SMB,HML,RF")
portfolio_names <- names(portfolios)[-1]
factor_names <- c("Mkt-RF", "SMB", "HML", "RF")
sample <- merge(portfolios, factors, by = "month", sort = TRUE)
returns <- sample[c(portfolio_names, factor_names)]
stopifnot(length(portfolio_names) == 25L, nrow(sample) > 25L,
          all(is.finite(as.matrix(returns))),
          !any(as.matrix(returns) %in% c(-99.99, -999)))
returns <- returns / 100
X <- as.matrix(returns[portfolio_names]) - returns$RF
pca_fit <- prcomp(X, center = TRUE, scale. = FALSE)
loadings <- pca_fit$rotation[, 1:3, drop = FALSE]
loadings <- sweep(loadings, 2, ifelse(colSums(loadings) < 0, -1, 1), "*")
scores <- X %*% loadings
eigenvalues <- pca_fit$sdev^2
market_sd <- sd(returns[["Mkt-RF"]])
normalized <- sweep(scores, 2, market_sd / apply(scores, 2, sd), "*")
stopifnot(all(colSums(loadings) >= 0),
          isTRUE(all.equal(unname(apply(normalized, 2, sd)),
                          rep(market_sd, 3))))

rows <- function(section, measure, value, pc = NA_character_,
                 key = NA_character_, model = NA_character_) {
  data.frame(section, model, pc, key, measure, value)
}

results <- list(rows("sample", c("start_month", "end_month", "T", "market_sd"),
                     c(min(sample$month), max(sample$month), nrow(sample), market_sd)))
models <- list(market = c("market"), FF3 = c("market", "SMB", "HML"))
headlines <- c(market = "PC Portfolio Returns on the Market Factor",
               FF3 = "PC Portfolio Returns on the Fama--French Three Factors")
term_labels <- c("(Intercept)" = "$\\alpha$", market = "Mkt--RF",
                 SMB = "SMB", HML = "HML")
table_line <- function(label, values) {
  paste0(paste(c(label, values), collapse = " & "), " \\\\")
}

for (k in seq_len(3)) {
  pc <- colnames(scores)[k]
  results <- c(results, list(
    rows("pca", c("eigenvalue", "variance_pct", "score_sd", "normalized_sd"),
         c(eigenvalues[k], 100 * eigenvalues[k] / sum(eigenvalues),
           sd(scores[, k]), sd(normalized[, k])), pc),
    rows("eigenvector", "loading", loadings[, k], pc, portfolio_names),
    rows("scores", "raw_score", scores[, k], pc, sample$month),
    rows("scores", "normalized_score", normalized[, k], pc, sample$month)
  ))
}

for (model in names(models)) {
  fits <- lapply(seq_len(3), function(k) {
    regression <- data.frame(pc_score = normalized[, k],
                             market = returns[["Mkt-RF"]],
                             SMB = returns$SMB, HML = returns$HML)
    fit <- lm(reformulate(models[[model]], response = "pc_score"), data = regression)
    lag <- floor(sandwich::bwNeweyWest(fit, kernel = "Bartlett", prewhite = FALSE))
    se <- sqrt(diag(sandwich::NeweyWest(fit, lag = lag, prewhite = FALSE)))
    list(beta = coef(fit), se = se, t = coef(fit) / se,
         adj_r2 = summary(fit)$adj.r.squared, lag = lag)
  })
  terms <- names(fits[[1]]$beta)
  table <- c("\\begin{tabular}{lrrr}", "\\toprule",
             table_line("Term", colnames(scores)), "\\midrule")
  for (term in terms) {
    beta <- vapply(fits, function(fit) fit$beta[[term]], numeric(1))
    t_stat <- vapply(fits, function(fit) fit$t[[term]], numeric(1))
    table <- c(table, table_line(term_labels[[term]], sprintf("%.6f", beta)),
               table_line("", sprintf("(%.3f)", t_stat)))
  }
  adj_r2 <- vapply(fits, function(fit) fit$adj_r2, numeric(1))
  table <- c(table, table_line("Adjusted $R^2$", sprintf("%.4f", adj_r2)),
             "\\bottomrule", "\\end{tabular}")
  lags <- vapply(fits, function(fit) fit$lag, numeric(1))
  note <- sprintf(paste0(
    "Sample: %06d--%06d ($T=%d$). Returns are in decimals. ",
    "PC portfolio returns use non-demeaned excess returns and are scaled to market volatility. ",
    "Parentheses contain Bartlett Newey--West $t$-statistics with automatic lag selection ",
    "and no prewhitening. Lags for PC1--PC3: %s."),
    min(sample$month), max(sample$month), nrow(sample), paste(lags, collapse = ", "))
  table <- c("\\begin{minipage}{\\linewidth}", "\\centering",
             paste0("\\textbf{", headlines[[model]], "}\\par\\medskip"),
             table, "\\par\\smallskip",
             paste0("{\\footnotesize\\raggedright\\textit{Notes.} ", note, "\\par}"),
             "\\end{minipage}")
  writeLines(table, file.path("figures", paste0("1e_", model, ".tex")))
  for (k in seq_along(fits)) {
    fit <- fits[[k]]
    pc <- colnames(scores)[k]
    results <- c(results, list(
      rows("regression", "coefficient", fit$beta, pc, terms, model),
      rows("regression", "nw_se", fit$se, pc, terms, model),
      rows("regression", "nw_t", fit$t, pc, terms, model),
      rows("regression", c("adjusted_r2", "nw_lag"),
           c(fit$adj_r2, fit$lag), pc, model = model)
    ))
  }
}

write.csv(do.call(rbind, results), "figures/1e.csv", row.names = FALSE, na = "")
cat(sprintf("Matched sample: %d to %d (T = %d)\n",
            min(sample$month), max(sample$month), nrow(sample)))
