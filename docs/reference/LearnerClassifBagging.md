# Classification Bagging Learner

bootstrap aggregating (bagging) of classification trees, using
[`ipred::bagging()`](https://rdrr.io/pkg/ipred/man/bagging.html) for
training and [`predict()`](https://rdrr.io/r/stats/predict.html) for
prediction. An R6 class which inherits from
[`mlr3::LearnerClassif`](https://mlr3.mlr-org.com/reference/LearnerClassif.html).
It is created with `LearnerClassifBagging$new()`

## Details

Hyper-parameters (see
[`?ipred::bagging`](https://rdrr.io/pkg/ipred/man/bagging.html)):

- `nbagg`: number of bootstrap replications (default 25)

- `coob`: compute the out-of-bag error estimate (default False)

- `minsplit`, `cp`, `maxdepth`: passed to
  [`rpart::rpart.control()`](https://rdrr.io/pkg/rpart/man/rpart.control.html),
  if at least one of them is set, the other ones take the defaults of
  `rpart.control`

Predict types: `response` and `prob`

## Author

Ahmed Qais

## See also

[`ipred::bagging`](https://rdrr.io/pkg/ipred/man/bagging.html)

## Examples

``` r
task <- mlr3::tsk("sonar")
learner <- mlr3bagging::LearnerClassifBagging$new()
learner$param_set$values$nbagg <- 10L
learner$predict_type <- "prob"
train_rows <- seq(1, task$nrow, by = 2)
test_rows <- seq(2, task$nrow, by = 2)
learner$train(task, row_ids = train_rows)
prediction <- learner$predict(task, row_ids = test_rows)
prediction$score(mlr3::msr("classif.ce"))
#> classif.ce 
#>  0.2211538 
```
