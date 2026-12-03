# 3D Plots in R
#install.packages("plot3D")
#install.packages("plotly")
#install.packages("rgl")
library(plot3D)
library(plotly)
library(rgl)

# We will use the air data
airquality -> data 

#Basic
#basic plot
x11()
scatter3D(x=data$Month, y=data$Ozone, z=data$Solar.R, 
          bty = "g",   pch = 20, cex = 3, ticktype = "detailed")

#put label
x11()
scatter3D(x=data$Month, y=data$Ozone, z=data$Solar.R, 
          bty = "g",   pch = 20, cex = 2, ticktype = "detailed", 
          clab="Solar rad.", xlab="Month",ylab= "Ozone", zlab="solar rad")

#change theme
x11()
scatter3D(x=data$Month, y=data$Ozone, z=data$Solar.R, 
          bty = "b2",   pch = 20, cex = 2, ticktype = "detailed", 
          clab="Solar rad.", xlab="Month",ylab= "Ozone", zlab="solar rad")
#change theme
x11()
scatter3D(x=data$Month, y=data$Ozone, z=data$Solar.R, 
          bty = "f",   pch = 20, cex = 2, ticktype = "detailed", 
          clab="Solar rad.", xlab="Month",ylab= "Ozone", zlab="solar rad")

#change perspective (grado de inclinación 0 30 90 180 etc grados)
x11()
scatter3D(x=data$Month, y=data$Ozone, z=data$Solar.R, 
          bty = "b2",   pch = 20, cex = 2, ticktype = "detailed", 
          clab="Solar rad.", xlab="Month",ylab= "Ozone", zlab="solar rad", 
          phi = 0)

#using other variables
x11()
scatter3D(x=data$Temp, y=data$Ozone, z=data$Month, 
          bty = "b2",  pch = 20, cex = 2, ticktype = "detailed", 
          clab="Month", xlab="Month",ylab= "Ozone", zlab="solar rad", 
          phi = 0, theta=30)


#create custom color for the legend and customise it, (personalize la barre de calor)
x11()
scatter3D(x=data$Temp, y=data$Ozone, z=data$Month, 
          bty = "b2",   pch = 20, cex = 2, ticktype = "detailed", 
          clab="Month", xlab="Month",ylab= "Ozone", zlab="solar rad", 
          phi = 0, theta=30,  
          col.var = data$Month,  col = c("blue", "green", "yellow", "orange", "red"))

x11()
scatter3D(x=data$Temp, y=data$Ozone, z=data$Month, 
          bty = "b2",   pch = 20, cex = 2, ticktype = "detailed", 
          clab="Month", xlab="Month",ylab= "Ozone", zlab="solar rad", 
          phi = 0, theta=30,  
          col.var = data$Month,  col = c("blue", "green", "yellow", "orange", "red"), 
          colvar = data$Month, colkey = list(at=c(5,6,7,8,9), labels=c("May", "jun", "jul", "Aug", "Sep"), side=1))


#Another example used rgl
x11()
x= data$Temp
y=data$Ozone
z=data$Solar.R
rgl_init() #liat function di internet
rgl.spheres(x, y, z, r = 5, color = "yellow", size=20)  # Scatter plot
rgl.bbox(color = "#333377") # Add bounding box decoration

#an example using dem data
setwd("D:/github_cesar/3Dplot in R")
read.csv("xyz_mrp.csv") -> r
x <- r$x
y <- r$y
z <- r$mrpUTM1_Resample1

#using rgl
plot3d(x = x, y = y, z = z)

#create custom color for rgl plot
myColorRamp <- function(colors, values) {
  v <- (values - min(values))/diff(range(values))
  x <- colorRamp(colors)(v)
  rgb(x[,1], x[,2], x[,3], maxColorValue = 255)
}

# z as the fourth variable 
x11()
col <- myColorRamp(c("blue", "green","yellow", "orange", "red"), z)
plot3d(x = x, y = y, z = z, col=col)

#another example using plotly
#install.packages("raster")
library(raster)

as.matrix(rasterFromXYZ(r)) -> dem
dim(dem)
fig <- plot_ly(z = ~dem)
fig <- fig %>% add_surface()
fig
