install.packages("metafor")
library(metafor)

p <- c(0.002, 0.005, 0.006, 0.008, 0.009, 0.017,
       0.025, 0.105, 0.54)

m <- length(p)
alpha <- 0.05
which(p < alpha/m)

p_bh=p.adjust(p,method='BH')
which(p_bh<alpha)

beta = c(0.05, 0.12, 0.18, 0.40, 0.52, 0.60)
se = c(0.04, 0.05, 0.04, 0.05, 0.04, 0.05)

res_fe <- rma(yi=beta, sei=se, method='FE')
summary(res_fe)
