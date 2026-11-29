\name{LearnerClassifBagging}
\alias{LearnerClassifBagging}
\title{Classification Bagging Learner}
\description{
  bootstrap aggregating (bagging) of classification trees, using \code{ipred::bagging()} 
  for training and \code{predict()} for prediction. 
  An R6 class which inherits from \code{mlr3::LearnerClassif}.
  It is created with \code{LearnerClassifBagging$new()}
}
\details{
  Hyper-parameters (see \code{?ipred::bagging}):
  \itemize{
    \item \code{nbagg}: number of bootstrap replications (default 25)
    \item \code{coob}: compute the out-of-bag error estimate (default False)
    \item \code{minsplit}, \code{cp}, \code{maxdepth}: passed to \code{rpart::rpart.control()},
      if at least one of them is set, the other ones take the defaults of \code{rpart.control}
  }
  Predict types: \code{response} and \code{prob}
}
\author{Ahmed Qais}
\seealso{\code{ipred::bagging}}
\examples{
task <- mlr3::tsk("sonar")
learner <- mlr3bagging::LearnerClassifBagging$new()
learner$param_set$values$nbagg <- 10L
learner$predict_type <- "prob"
train_rows <- seq(1, task$nrow, by = 2)
test_rows <- seq(2, task$nrow, by = 2)
learner$train(task, row_ids = train_rows)
prediction <- learner$predict(task, row_ids = test_rows)
prediction$score(mlr3::msr("classif.ce"))
}