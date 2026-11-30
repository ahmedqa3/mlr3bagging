# mlr3bagging

`mlr3` classification learner for bagging of trees, using `ipred::bagging()`
Learner id: `classif.bagging`

## Installation

```r
remotes::install_github("ahmedqa3/mlr3bagging")
```

## Usage

```r
task <- mlr3::tsk("sonar")
learner <- mlr3bagging::LearnerClassifBagging$new()
learner$param_set$values$nbagg <- 10L
learner$predict_type <- "prob"
train_rows <- seq(1, task$nrow, by = 2)
test_rows <- seq(2, task$nrow, by = 2)
learner$train(task, row_ids = train_rows)
prediction <- learner$predict(task, row_ids = test_rows)
prediction$score(mlr3::msr("classif.ce"))
```

## Related work

* [Course projects wiki](https://github.com/tdhock/2026-01-aa-grande-echelle/wiki/projets)
* [ipred](https://CRAN.R-project.org/package=ipred), the package used for train and predict.
* [mlr3extralearners](https://github.com/mlr-org/mlr3extralearners), where this learner could be proposed