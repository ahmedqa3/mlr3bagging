# mlr3bagging

`mlr3` classification learner for bagging of trees, using `ipred::bagging()`
Learner id: `classif.bagging`

## Installation

```r
remotes::install_github("ahmedqa3/mlr3bagging")
```

## Usage

```r
task <- mlr3::tsk("iris")
learner <- mlr3bagging::LearnerClassifBagging$new()
learner$param_set$values$nbagg <- 25L
learner$predict_type <- "prob"
train.rows <- c(1:40, 51:90, 101:140)
learner$train(task, row_ids = train.rows)
pred <- learner$predict(task, row_ids = setdiff(1:150, train.rows))
pred$score(mlr3::msr("classif.ce"))
```

## Related work

* [Course projects wiki](https://github.com/tdhock/2026-01-aa-grande-echelle/wiki/projets)
* [ipred](https://CRAN.R-project.org/package=ipred), the package used for train and predict.
* [mlr3extralearners](https://github.com/mlr-org/mlr3extralearners), where this learner could be proposed