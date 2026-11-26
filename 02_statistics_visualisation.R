# MA1580 | Independent pre-exam practice
x <- c(2,4,6,8,10)
mean(x); median(x); var(x); sd(x)
range(x); diff(range(x)); quantile(x); IQR(x)
(x - min(x)) / (max(x) - min(x))
scale(x)
# Built-in dataset
head(mtcars)
hist(mtcars$mpg, main='MPG distribution', xlab='MPG')
boxplot(mpg ~ factor(cyl), data=mtcars, xlab='Cylinders', ylab='MPG')
plot(mtcars$wt, mtcars$mpg, xlab='Weight', ylab='MPG')
barplot(table(mtcars$cyl), xlab='Cylinders', ylab='Count')
cor(mtcars$wt, mtcars$mpg)
