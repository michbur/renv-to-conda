process_data <- function() {
  x <- iris
  x[["Michal.Length"]] <- x[["Sepal.Length"]]*5
  x[["Kasia.Length"]] <- rnorm(nrow(x))
  
  x
}

train_model <- function(dat) {
  ranger(Species ~ ., data = dat)
}

predict_model <- function(new_data, model) {
  predict(model, new_data)
}
  