x <- read.csv("data/audits/gajwani-tests.csv")
# The same ten goods recur in both tables. Treat the specifications separately.
result <- do.call(rbind, lapply(c("basic", "adjusted"), function(model) {
  estimate <- x[[model]]
  se <- x[[paste0("se_", model)]]
  p <- 2 * pnorm(-abs(estimate / se))
  data.frame(
    outcome = x$outcome, model, estimate, se, lower = estimate - qnorm(.975) * se,
    upper = estimate + qnorm(.975) * se, p, holm = p.adjust(p, method = "holm")
  )
}))
write.csv(result, "output/replication/gajwani-tests.csv", row.names = FALSE)
