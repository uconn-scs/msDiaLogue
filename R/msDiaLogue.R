####################
#### msDiaLogue ####
####################
#'
#' Construct an msDiaLogue object
#'
#' @description
#' Create an object of class \code{msDiaLogue} containing protein abundance data,
#' protein information, removed data, and processing history.
#'
#' @param dataSet A data frame containing the data signals.
#'
#' @param proteinInformation A data frame containing protein information.
#'
#' @param removedData A list containing data removed during filtering.
#'
#' @param source A character string specifying the source of the data.
#'
#' @param history A list specifying the processing steps and their corresponding
#' parameters.
#'
#' @return
#' An object of class \code{msDiaLogue}.
#'
#' @noRd

msDiaLogue <- function(dataSet,
                       proteinInformation,
                       removedData = list(),
                       source,
                       history = list()) {
  result <- structure(list(dataSet = dataSet,
                           proteinInformation = proteinInformation,
                           removedData = removedData,
                           source = source,
                           history = history),
                      class = "msDiaLogue")
  validate_msDiaLogue(result)
  return(result)
}

##------------------------------------------------------------------------------
#'
#' Validate an msDiaLogue object
#'
#' @description
#' Check the structure and consistency of an object of class \code{msDiaLogue},
#' including the abundance data, protein information, removed data, data source,
#' and processing history.
#'
#' @param x An object of class \code{msDiaLogue}.
#'
#' @return
#' The original object returned invisibly if all validation checks pass.
#' Otherwise, an error is raised.
#'
#' @noRd

validate_msDiaLogue <- function(x) {

  ## check object class
  if (!inherits(x, "msDiaLogue") || !is.list(x)) {
    stop("`x` must be an object of class `msDiaLogue`.", call. = FALSE)
  }

  ## check required components
  required <- c("dataSet", "proteinInformation", "removedData",
                "source", "history")

  missingComponents <- setdiff(required, names(x))

  if (length(missingComponents) > 0) {
    stop("Missing required components: ",
         paste(missingComponents, collapse = ", "), ".", call. = FALSE)
  }

  ## check abundance data
  if (!is.data.frame(x$dataSet)) {
    stop("`dataSet` must be a data frame.", call. = FALSE)
  }

  sampleCols <- c("R.Condition", "R.Replicate")

  if (!all(sampleCols %in% names(x$dataSet))) {
    stop("`dataSet` must contain `R.Condition` and `R.Replicate`.",
         call. = FALSE)
  }

  for (col in sampleCols) {
    values <- x$dataSet[[col]]
    if (anyNA(values) || any(!nzchar(trimws(as.character(values))))) {
      stop("`", col, "` cannot contain missing or empty values.", call. = FALSE)
    }
  }

  if (anyDuplicated(x$dataSet[sampleCols])) {
    stop("Each combination of `R.Condition` and `R.Replicate` must be unique.",
         call. = FALSE)
  }

  if (anyDuplicated(names(x$dataSet))) {
    stop("`dataSet` must have unique column names.", call. = FALSE)
  }

  proteinCols <- setdiff(names(x$dataSet), sampleCols)

  if (!all(vapply(x$dataSet[proteinCols], function(x) {
    is.numeric(x) && is.null(dim(x))
  }, logical(1)))) {
    stop("All protein abundance columns must be numeric vectors.", call. = FALSE)
  }

  ## check protein information
  if (!is.data.frame(x$proteinInformation)) {
    stop("`proteinInformation` must be a data frame.", call. = FALSE)
  }

  if (!"ProteinID" %in% names(x$proteinInformation)) {
    stop("`proteinInformation` must contain `ProteinID`.", call. = FALSE)
  }

  proteinID <- x$proteinInformation$ProteinID

  if (!is.character(proteinID) || anyNA(proteinID) ||
      any(!nzchar(trimws(proteinID)))) {
    stop("`ProteinID` must contain non-missing, non-empty character strings.",
         call. = FALSE)
  }

  if (anyDuplicated(proteinID)) {
    stop("`ProteinID` must contain unique identifiers.", call. = FALSE)
  }

  ## check consistency between abundance data and protein information
  missingID <- setdiff(proteinCols, proteinID)

  if (length(missingID) > 0) {
    stop("The following proteins are missing from `proteinInformation`: ",
         paste(missingID, collapse = ", "), ".", call. = FALSE)
  }

  ## check removed data
  if (!is.list(x$removedData) || is.data.frame(x$removedData)) {
    stop("`removedData` must be a list.", call. = FALSE)
  }

  if (!all(vapply(x$removedData, is.data.frame, logical(1)))) {
    stop("Each entry in `removedData` must be a data frame.", call. = FALSE)
  }

  ## check data source
  if (!is.character(x$source) || length(x$source) != 1L ||
      is.na(x$source) || !nzchar(trimws(x$source))) {
    stop("`source` must be a non-empty character string.", call. = FALSE)
  }

  ## check processing history
  if (!is.list(x$history) || is.data.frame(x$history)) {
    stop("`history` must be a list.", call. = FALSE)
  }

  if (length(x$history) > 0) {
    for (entry in x$history) {
      if (!is.list(entry) || is.data.frame(entry) || !"step" %in% names(entry) ||
          !is.character(entry$step) || length(entry$step) != 1L ||
          is.na(entry$step) || !nzchar(trimws(entry$step))) {
        stop("Each entry in `history` must contain a valid processing step.",
             call. = FALSE)
      }
    }
  }

  invisible(x)
}

##------------------------------------------------------------------------------
#'
#' Extract the protein abundance data
#'
#' @description
#' Extract the protein abundance data from an object of class \code{msDiaLogue}.
#' If a data frame is provided, return it unchanged.
#'
#' @param x An object of class \code{msDiaLogue} or a data frame containing
#' the data signals.
#'
#' @return
#' A data frame containing the data signals.
#'
#' @noRd

get_dataSet <- function(x) {
  if (inherits(x, "msDiaLogue")) {
    validate_msDiaLogue(x)
    return(x$dataSet)
  }
  if (is.data.frame(x)) {
    return(x)
  }
  stop("`x` must be an object of class `msDiaLogue` or a data frame.",
       call. = FALSE)
}

##------------------------------------------------------------------------------
#'
#' Extract protein information
#'
#' @description
#' Extract protein information from an object of class \code{msDiaLogue}.
#'
#' @param x An object of class \code{msDiaLogue}.
#'
#' @param current A logical value (default = TRUE) specifying whether to
#' return protein information only for proteins present in the current data set.
#'
#' @return
#' A data frame containing protein information.
#'
#' @noRd

get_proteinInfo <- function(x, current = TRUE) {
  validate_msDiaLogue(x)
  if (!is.logical(current) || length(current) != 1L || is.na(current)) {
    stop("`current` must be either TRUE or FALSE.", call. = FALSE)
  }
  information <- x$proteinInformation
  if (current) {
    proteinCols <- setdiff(names(x$dataSet), c("R.Condition", "R.Replicate"))
    idx <- match(proteinCols, information$ProteinID)
    information <- information[idx, , drop = FALSE]
  }
  return(information)
}

##------------------------------------------------------------------------------
#'
#' Update an msDiaLogue object
#'
#' @description
#' Update the protein abundance data in an object of class \code{msDiaLogue}
#' while preserving protein information and the data source.
#' Append the processing step and its parameters to the processing history,
#' along with any removed data.
#' If the original input is a data frame, return the updated data frame.
#'
#' @param x An object of class \code{msDiaLogue} or a data frame containing
#' the original data signals.
#'
#' @param dataSet A data frame containing the updated data signals.
#'
#' @param step A character string specifying the processing step.
#'
#' @param parameters A list specifying the parameters used in the processing
#' step.
#'
#' @param removedData An optional data frame (default = NULL) containing
#' data removed during the processing step.
#'
#' @return
#' An updated object of class \code{msDiaLogue} or a data frame, depending on
#' the class of \code{x}.
#'
#' @noRd

update_msDiaLogue <- function(x,
                              dataSet,
                              step,
                              parameters = list(),
                              removedData = NULL) {

  ## check updated data
  if (!is.data.frame(dataSet)) {
    stop("`dataSet` must be a data frame.", call. = FALSE)
  }

  ## return updated data for ordinary data frame inputs
  if (is.data.frame(x)) {
    return(dataSet)
  }

  ## validate the original object
  validate_msDiaLogue(x)

  ## check processing step
  if (!is.character(step) || length(step) != 1L ||
      is.na(step) || !nzchar(trimws(step))) {
    stop("`step` must be a non-empty character string.", call. = FALSE)
  }

  ## check processing parameters
  if (!is.list(parameters) || is.data.frame(parameters)) {
    stop("`parameters` must be a list.", call. = FALSE)
  }

  ## check removed data
  if (!is.null(removedData) && !is.data.frame(removedData)) {
    stop("`removedData` must be a data frame or NULL.", call. = FALSE)
  }

  ## update abundance data
  x$dataSet <- dataSet

  ## append removed data
  if (!is.null(removedData)) {
    x$removedData <- append(x$removedData,
                            setNames(list(removedData), step))
  }

  ## append processing history
  x$history <- append(x$history,
                      list(list(step = step,
                                parameters = parameters,
                                nSamples = nrow(dataSet),
                                nProteins = ncol(dataSet) - 2L)))

  ## validate the updated object
  validate_msDiaLogue(x)

  return(x)
}

##------------------------------------------------------------------------------
#'
#' Print an msDiaLogue object
#'
#' @description
#' Print a summary of an \code{msDiaLogue} object, including the data source,
#' the number of samples and proteins, condition and replicate levels,
#' the number of missing values, and the processing history.
#'
#' @param x An object of class \code{msDiaLogue}.
#'
#' @param ... Additional arguments passed to the print method. Currently unused.
#'
#' @return
#' The original object returned invisibly.
#'
#' @export
#'
#' @noRd

print.msDiaLogue <- function(x, ...) {

  ## validate the object
  validate_msDiaLogue(x)

  ## extract abundance data
  dataSet <- x$dataSet
  proteinCols <- setdiff(names(dataSet), c("R.Condition", "R.Replicate"))

  ## calculate summary statistics
  nSamples <- nrow(dataSet)
  nProteins <- length(proteinCols)
  nMissing <- sum(is.na(dataSet[proteinCols]))
  nTotal <- nSamples * nProteins

  ## extract condition and replicate levels
  conditions <- unique(as.character(dataSet$R.Condition))
  replicates <- unique(as.character(dataSet$R.Replicate))

  ## print data summary
  cat("msDiaLogue object\n")
  cat("------------------------------\n")
  cat("Data source:    ", x$source, "\n", sep = "")
  cat("Samples:        ", nSamples, "\n", sep = "")
  cat("Proteins:       ", nProteins, "\n", sep = "")
  cat("Conditions:     ", length(conditions), "\n", sep = "")

  if (nTotal > 0) {
    cat(sprintf("Missing values: %d (%.2f%%)\n", nMissing, 100 * nMissing / nTotal))
  } else {
    cat("Missing values: 0 (N/A)\n")
  }

  cat("\n")

  ## print condition and replicate levels
  cat("Condition levels:", paste(conditions, collapse = ", "), "\n")
  cat("Replicate levels:", paste(replicates, collapse = ", "), "\n")

  ## print processing history
  if (length(x$history) > 0) {
    cat("\nProcessing history:\n")
    for (i in seq_along(x$history)) {
      cat(sprintf("  %d. %s\n", i, x$history[[i]]$step))
    }
  }

  invisible(x)
}
