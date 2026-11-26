# MA1580 | Independent pre-exam practice
# Regression
set.seed(42)
i <- sample(seq_len(nrow(mtcars)), size=floor(0.7*nrow(mtcars)))
train <- mtcars[i, ]; test <- mtcars[-i, ]
model <- lm(mpg ~ wt + hp, data=train)
summary(model)
pred <- predict(model, newdata=test)
mean(abs(test$mpg - pred)) # MAE
sqrt(mean((test$mpg - pred)^2)) # RMSE
# Classification on built-in iris data
set.seed(42)
i <- unlist(lapply(split(seq_len(nrow(iris)), iris$Species), function(z) sample(z, 35)))
train <- iris[i, ]; test <- iris[-i, ]
mu <- sapply(train[,1:4], mean); sigma <- sapply(train[,1:4], sd)
xtrain <- scale(train[,1:4], center=mu, scale=sigma)
xtest <- scale(test[,1:4], center=mu, scale=sigma)
pred <- class::knn(xtrain, xtest, cl=train$Species, k=5)
table(Actual=test$Species, Predicted=pred)
mean(pred == test$Species)
# Distance and clustering
p <- c(1,2); q <- c(4,6)
sqrt(sum((p-q)^2)); sum(abs(p-q))
set.seed(42)
fit <- kmeans(scale(iris[,1:4]), centers=3, nstart=20)
fit$centers; fit$size
plot(iris$Sepal.Length, iris$Petal.Length, col=fit$cluster, pch=19)
