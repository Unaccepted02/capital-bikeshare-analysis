source("validate.R")
d <- read.csv("data/day.csv")
validate(d)
dir.create("results", showWarnings=FALSE)
d$year <- d$yr + 2011
d$period <- ifelse(d$workingday == 1, "Working day", "Weekend / holiday")
d$month <- substr(d$dteday, 1, 7)
d$days <- 1
summarise_days <- function(keys, file) {
  totals <- aggregate(d[c("days","casual","registered","cnt")], d[keys], sum)
  for (field in c("casual","registered","cnt"))
    totals[[paste0(field,"_per_day")]] <- round(totals[[field]] / totals$days, 2)
  write.csv(totals, file.path("results",file), row.names=FALSE)
  totals
}
annual <- summarise_days("year","annual.csv")
monthly <- summarise_days("month","monthly.csv")
segments <- summarise_days(c("period","year"),"segments.csv")
weather <- summarise_days("weathersit","weather.csv")
print(segments)
print(weather)

draw <- function() {
  png("results/demand.png", width=1600, height=980, res=160, bg="#F8FAFC")
  on.exit(dev.off())
  ink <- "#142F48"
  teal <- "#00776F"
  gold <- "#CA581E"
  par(mar=c(2.5,1,1,1), family="sans", fg=ink, col=ink)
  plot.new()
  plot.window(c(0,6200), c(0,10), xaxs="i", yaxs="i")
  label <- function(x,y,s,size=1,weight=1,colour=ink)
    text(x,y,s,adj=c(0,0.5),cex=size,font=weight,col=colour)
  label(0,9.6,"CAPITAL BIKESHARE    /    WASHINGTON, DC    /    2011-12",0.8,2,teal)
  label(0,8.65,"Working days shift demand towards members",1.55,2)
  label(0,7.85,"Mean daily rentals by day type",0.92)
  label(3650,7.85,"Registered",0.9,2,teal)
  label(4850,7.85,"Casual",0.9,2,gold)
  for (i in 1:4) {
    row <- segments[i,]
    y <- 6.45 - (i-1)*1.68 - ifelse(i>2,0.48,0)
    a <- row$registered_per_day
    b <- row$cnt_per_day
    label(0,y+0.65,paste(row$year,"  /  ",row$period),0.85,2)
    rect(0,y-0.37,a,y+0.37,col=teal,border=NA)
    rect(a,y-0.37,b,y+0.37,col=gold,border=NA)
    text(c(a/2,(a+b)/2),y,round(c(a,row$casual_per_day)),col="white",font=2,cex=0.83)
    label(b+55,y,round(b),0.82,2)
  }
  mtext("Source: UCI Bike Sharing, H. Fanaee-T   |   731 days   |   Components rounded separately", side=1, line=1, adj=0, cex=0.75)
}
draw()
