source("validate.R")
d <- read.csv("data/day.csv")
validate(d)
stopifnot(sum(d$cnt) == 3292679)
for (field in c("dteday","cnt","temp","workingday","season","hum")) {
  bad <- d
  bad[[field]][1] <- switch(field, dteday=d$dteday[2], cnt=0, temp=2,
                            workingday=1, season=5, hum=NA_real_)
  stopifnot(inherits(try(validate(bad), silent=TRUE), "try-error"))
}
message("Source data passed. All six corrupted samples rejected.")
