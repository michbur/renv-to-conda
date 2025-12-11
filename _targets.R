library(targets)

tar_option_set(packages = "ranger")
 
tar_source(files = "funs.R")

list(
  tar_target(dat, process_data()),
  tar_target(model, train_model(dat)),
  tar_target(predictions, predict_model(dat, model))
)
