library(rpart)
rice_data = read.csv("rice_price_data.csv", header = T)
model = rpart(price ~ ., data = rice_data, method = "anova")
plot(model,uniform = T,branch = 0.6, margin = 0.1)
print(model)
text(model, use.n = TRUE)
summary(model)

