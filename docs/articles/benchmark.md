# Benchmarking the Bagging Learner

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`data.table`](https://r-datatable.com)`)`

    ## Warning: package 'data.table' was built under R version 4.4.3

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`

    ## Warning: package 'ggplot2' was built under R version 4.4.3

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`mlr3`](https://mlr3.mlr-org.com)`)`

    ## Warning: package 'mlr3' was built under R version 4.4.3

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`mlr3learners`](https://mlr3learners.mlr-org.com)`)`

    ## Warning: package 'mlr3learners' was built under R version 4.4.3

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`mlr3tuning`](https://mlr3tuning.mlr-org.com)`)`

    ## Warning: package 'mlr3tuning' was built under R version 4.4.3

    ## Loading required package: paradox

    ## Warning: package 'paradox' was built under R version 4.4.3

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`mlr3bagging`](https://github.com/ahmedqa3/mlr3bagging)`)`

## Introduction

This vignette compares the performance of our custom `classif.bagging`
learner against featureless, cvgmnet and knn (auto-tuned) on two
datasets (`sonar` and `spam`). I use 5-fold cross-validation to estimate
classification error rates

## Benchmark Setup

We define the tasks, learners, and resampling strategy. The KNN learner
uses an auto-tuner to find the best number of neighbors between 1 and 30

\
`nb_blocs`` ``<-``5`\
`k_max`` ``<-`` ``30`\
\
`task_liste`` ``<-`` ``mlr3``::`[`tsks`](https://mlr3.mlr-org.com/reference/mlr_sugar.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"sonar"``, ``"spam"``)``)`\
\
`learner_knn`` ``<-`` ``mlr3learners``::`[`LearnerClassifKKNN`](https://mlr3learners.mlr-org.com/reference/mlr_learners_classif.kknn.html)`$``new``(``)`\
`learner_knn``$``param_set``$``values``$``k`` ``<-`` ``paradox``::`[`to_tune`](https://paradox.mlr-org.com/reference/to_tune.html)`(``1``, ``k_max``)`\
`knn_auto`` ``<-`` ``mlr3tuning``::`[`auto_tuner`](https://mlr3tuning.mlr-org.com/reference/auto_tuner.html)`(`\
`  learner ``=`` ``learner_knn``,`\
`  tuner ``=`` ``mlr3tuning``::`[`tnr`](https://mlr3tuning.mlr-org.com/reference/tnr.html)`(``"grid_search"``, resolution``=``k_max``)``,`\
`  resampling ``=`` ``mlr3``::`[`rsmp`](https://mlr3.mlr-org.com/reference/mlr_sugar.html)`(``"cv"``, folds``=``3``)``,`\
`  measure ``=`` ``mlr3``::`[`msr`](https://mlr3.mlr-org.com/reference/mlr_sugar.html)`(``"classif.ce"``)``,`\
`  id ``=`` ``"knn"``)`\
\
`learner_liste`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  ``mlr3bagging``::`[`LearnerClassifBagging`](https://mlr3bagging.netlify.app/reference/LearnerClassifBagging.md)`$``new``(``)``$``configure``(``id ``=`` ``"bagging"``)``,`\
`  ``mlr3``::`[`LearnerClassifFeatureless`](https://mlr3.mlr-org.com/reference/mlr_learners_classif.featureless.html)`$``new``(``)``$``configure``(``id ``=`` ``"featureless"``)``,`\
`  ``mlr3learners``::`[`LearnerClassifCVGlmnet`](https://mlr3learners.mlr-org.com/reference/mlr_learners_classif.cv_glmnet.html)`$``new``(``)``$``configure``(``id ``=`` ``"cv_glmnet"``)``,`\
`  ``knn_auto``)`

## Execution

Run the outer benchmark using 5-fold cross-validation. This may take a
few minutes.

\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``1``)`\
`kfoldcv`` ``<-`` ``mlr3``::`[`rsmp`](https://mlr3.mlr-org.com/reference/mlr_sugar.html)`(``"cv"``, folds ``=`` ``nb_blocs``)`\
`ma_grille`` ``<-`` ``mlr3``::`[`benchmark_grid`](https://mlr3.mlr-org.com/reference/benchmark_grid.html)`(``task_liste``, ``learner_liste``, ``kfoldcv``)`\
`bench_result`` ``<-`` ``mlr3``::`[`benchmark`](https://mlr3.mlr-org.com/reference/benchmark.html)`(``ma_grille``)`

    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3
    ## Warning: package 'kknn' was built under R version 4.4.3

## Results

extract the classification error rates and calculate summary statistics

\
`score_dt`` ``<-`` ``bench_result``$``score``(``mlr3``::`[`msr`](https://mlr3.mlr-org.com/reference/mlr_sugar.html)`(``"classif.ce"``)``)`\
`resultats_dt`` ``<-`` ``data.table``::`[`data.table`](https://rdrr.io/pkg/data.table/man/data.table.html)`(`\
`  dataset ``=`` ``score_dt``$``task_id``,`\
`  algorithme ``=`` ``score_dt``$``learner_id``,`\
`  bloc ``=`` ``score_dt``$``iteration``,`\
`  erreur_pct ``=`` ``100``*``score_dt``$``classif.ce``)`

## Paired t-tests

We test whether the difference in error rates between Bagging and each
competitor is statistically significant across the 5 folds. Results
should be interpreted cautiously because cross-validation folds are not
fully independent.

\
`large_dt`` ``<-`` ``data.table``::`[`dcast`](https://rdrr.io/pkg/data.table/man/dcast.data.table.html)`(`\
`  ``resultats_dt``, ``dataset`` ``+`` ``bloc`` ``~`` ``algorithme``, value.var ``=`` ``"erreur_pct"``)`\
`autres_algos`` ``<-`` `[`setdiff`](https://rdrr.io/r/base/sets.html)`(`[`unique`](https://rdrr.io/r/base/unique.html)`(``resultats_dt``$``algorithme``)``, ``"bagging"``)`\
`p_liste`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(``)`\
`for``(``autre_algo`` ``in`` ``autres_algos``)``{`\
`  ``p_liste``[[``autre_algo``]``]`` ``<-`` ``large_dt``[``, ``.``(`\
`    autre_algo ``=`` ``autre_algo``,`\
`    difference_moyenne ``=`` `[`mean`](https://rdrr.io/r/base/mean.html)`(``bagging`` ``-`` ``.SD``[[``autre_algo``]``]``)``,`\
`    valeur_p ``=`` `[`t.test`](https://rdrr.io/r/stats/t.test.html)`(``bagging``, ``.SD``[[``autre_algo``]``]``, paired ``=`` ``TRUE``)``$``p.value`\
`  ``)``, by ``=`` ``dataset``]`\
`}`\
`p_dt`` ``<-`` ``data.table``::`[`rbindlist`](https://rdrr.io/pkg/data.table/man/rbindlist.html)`(``p_liste``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``p_dt``[`[`order`](https://rdrr.io/r/base/order.html)`(``dataset``, ``autre_algo``)``]``)`

    ##    dataset  autre_algo difference_moyenne     valeur_p
    ##     <char>      <char>              <num>        <num>
    ## 1:   sonar   cv_glmnet          -1.904762 4.050233e-01
    ## 2:   sonar featureless         -21.660859 6.558892e-03
    ## 3:   sonar         knn           9.628339 9.143474e-02
    ## 4:    spam   cv_glmnet          -2.368881 1.356656e-03
    ## 5:    spam featureless         -33.905467 2.301830e-06
    ## 6:    spam         knn          -2.564509 1.194177e-03

## Visualization

The plot below shows the distribution of classification errors for each
algorithm and dataset. Each point represents one fold of the
cross-validation.

\
`gg`` ``<-`` `[`ggplot`](https://ggplot2.tidyverse.org/reference/ggplot.html)`(``)``+`\
`  `[`facet_grid`](https://ggplot2.tidyverse.org/reference/facet_grid.html)`(``dataset`` ``~`` ``.``)``+`\
`  `[`geom_point`](https://ggplot2.tidyverse.org/reference/geom_point.html)`(`[`aes`](https://ggplot2.tidyverse.org/reference/aes.html)`(`\
`    x ``=`` ``erreur_pct``, y ``=`` ``algorithme``)``,`\
`    data ``=`` ``resultats_dt``)`\
`gg`

![](benchmark_files/figure-html/unnamed-chunk-6-1.png)

## Conclusion

- On Spam: The Bagging learner significantly outperforms both GLMNET and
  KNN, demonstrating its effectiveness in capturing non-linear
  interactions in high-dimensional data.
- On Sonar: Bagging performs comparably to GLMNET but slightly worse
  than the auto-tuned KNN. However, the difference is not always
  statistically significant due to variance in small datasets.
