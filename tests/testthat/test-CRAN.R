library(testthat)

test_that("train and predict give valid predictions on sonar",{
  set.seed(1)
  task <- mlr3::tsk("sonar")
  learner <- mlr3bagging::LearnerClassifBagging$new()
  learner$param_set$values$nbagg <- 10L
  train_rows <- seq(1, task$nrow, by = 2)
  test_rows <- seq(2, task$nrow, by = 2)
  learner$train(task, row_ids = train_rows)
  pred <- learner$predict(task, row_ids = test_rows)
  expect_s3_class(pred, "PredictionClassif")
  expect_identical(length(pred$response), length(test_rows))
  expect_gt(pred$score(mlr3::msr("classif.acc")), 0.6)
})

test_that("probabilities sum to one", {
  set.seed(1)
  task <- mlr3::tsk("sonar")
  learner <- mlr3bagging::LearnerClassifBagging$new()
  learner$param_set$values$nbagg <- 10L
  learner$predict_type <- "prob"
  train_rows <- seq(1, task$nrow, by = 2)
  test_rows <- seq(2, task$nrow, by = 2)
  learner$train(task, row_ids = train_rows)
  pred <- learner$predict(task, row_ids = test_rows)
  expect_equal(unname(rowSums(pred$prob)), rep(1, nrow(pred$prob)))
})