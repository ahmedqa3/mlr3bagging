LearnerClassifBagging <- R6::R6Class(
  "LearnerClassifBagging",
  inherit = mlr3::LearnerClassif,
  
  public = list(
    initialize = function() {
      param_set <- paradox::ps(
        nbagg = paradox::p_int(lower =1L, default = 25L, tags="train"),
        coob = paradox::p_lgl(default= FALSE,tags="train"),
        minsplit = paradox::p_int(lower=1L, tags="train"),
        cp = paradox::p_dbl(lower= 0, upper= 1, tags="train"),
        maxdepth = paradox::p_int(lower= 1L, upper = 30L, tags="train")
      )
      
      super$initialize(
        id = "classif.bagging",
        param_set = param_set,
        predict_types = c("response", "prob"),
        feature_types = c("logical", "integer", "numeric", "factor", "ordered"),
        properties = c("twoclass", "multiclass"),
        packages = c("mlr3", "ipred", "rpart"),
        label = "Bagging",
        man = "mlr3bagging::LearnerClassifBagging"
      )
    }
  ),
  
  private = list(
    .train = function(task) {
      all_params <- self$param_set$get_values(tags = "train")
      
      is_control_param <- names(all_params) %in% c("minsplit", "cp", "maxdepth")
      control_vals <- all_params[is_control_param]
      bagging_vals <- all_params[!is_control_param]
      
      if (length(control_vals) > 0) {
        control_vals$xval <- 0L
        bagging_vals$control <- do.call(rpart::rpart.control, control_vals)
      }
      
      do.call(
        ipred::bagging,
        c(list(formula = task$formula(), data = task$data()), bagging_vals)
      )
    },
    
    .predict = function(task) {
      new_data <- task$data(cols = task$feature_names)
      pred_type <- if (self$predict_type == "response") "class" else "prob"
      prediction <- stats::predict(self$model, newdata = new_data, type = pred_type)
      
      result_list <- list()
      result_list[[self$predict_type]] <- prediction
      return(result_list)
    }
  )
)