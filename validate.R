validate <- function(d) {
  fields <- strsplit(paste("instant dteday season yr mnth holiday weekday workingday",
                           "weathersit temp atemp hum windspeed casual registered cnt"), " ")[[1]]
  stopifnot(identical(names(d), fields), !anyNA(d))
  dates <- seq(as.Date("2011-01-01"), as.Date("2012-12-31"), by = "day")
  stopifnot(identical(as.Date(d$dteday), dates), all(d$instant == seq_along(dates)))
  levels <- list(season=1:4, yr=0:1, mnth=1:12, holiday=0:1, weekday=0:6,
                 workingday=0:1, weathersit=1:4)
  for (v in names(levels)) stopifnot(all(d[[v]] %in% levels[[v]]))
  for (v in c("temp","atemp","hum","windspeed")) stopifnot(all(d[[v]] >= 0 & d[[v]] <= 1))
  for (v in c("casual","registered","cnt")) {
    x <- d[[v]]
    stopifnot(all(is.finite(x) & x >= 0 & x == floor(x)))
  }
  stopifnot(all(d$cnt == d$casual + d$registered),
            all(d$yr + 2011 == as.integer(format(dates,"%Y"))),
            all(d$mnth == as.integer(format(dates,"%m"))),
            all(d$weekday == as.integer(format(dates,"%w"))),
            all(d$workingday == (d$weekday %in% 1:5 & d$holiday == 0)))
  invisible(TRUE)
}
