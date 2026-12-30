####################
#### msDiaLogue ####
####################
#'
#' Construct an msDiaLogue object
#'
#' @description
#' Create an object of class \code{msDiaLogue} containing protein abundance data,
#' protein information, biological annotations, removed data, data source, and
#' processing history.
#'
#' @param dataSet A data frame containing protein abundance data, with samples
#' as rows and proteins as columns.
#' Sample conditions and replicates are specified by \code{R.Condition} and
#' \code{R.Replicate}, respectively.
#' Each combination of condition and replicate must be unique.
#'
#' @param proteinInformation A data frame containing protein information.
#' The \code{ProteinID} column must contain unique, non-missing, non-empty
#' character strings corresponding to protein identifiers.
#'
#' @param annotation A named list of data frames (default = list()) containing
#' biological annotations.
#' Each data frame must contain a \code{ProteinID} column corresponding to
#' identifiers in \code{proteinInformation}.
#'
#' @param removedData A named list of data frames (default = list()) containing
#' data removed during processing.
#' Each entry must have a unique, non-empty name.
#'
#' @param source A non-empty character string specifying the source of the data.
#'
#' @param history A list (default = list()) containing the processing history.
#' Each entry must be a list containing a non-empty character string named
#' \code{step}.
#'
#' @return
#' An object of class \code{msDiaLogue}.
#'
#' @noRd

msDiaLogue <- function(dataSet,
                       proteinInformation,
                       annotation = list(),
                       removedData = list(),
                       source,
                       history = list()) {
  result <- structure(list(dataSet = dataSet,
                           proteinInformation = proteinInformation,
                           annotation = annotation,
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
#' including protein abundance data, protein information, biological annotations,
#' removed data, data source, and processing history.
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
  required <- c("dataSet", "proteinInformation", "annotation",
                "removedData", "source", "history")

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
    if (!is.atomic(values) || !is.null(dim(values)) || anyNA(values) ||
        any(!nzchar(trimws(as.character(values), whitespace = "[\\h\\v]")))) {
      stop("`", col, "` must be a vector containing non-missing, ",
           "non-empty values.", call. = FALSE)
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

  validate_character(proteinID, "ProteinID", shape = "vector")

  if (anyDuplicated(proteinID)) {
    stop("`ProteinID` must contain unique identifiers.", call. = FALSE)
  }

  ## check consistency between abundance data and protein information
  missingID <- setdiff(proteinCols, proteinID)

  if (length(missingID) > 0) {
    stop("The following proteins are missing from `proteinInformation`: ",
         paste(missingID, collapse = ", "), ".", call. = FALSE)
  }

  ## check annotation
  if (!is.list(x$annotation) || is.data.frame(x$annotation)) {
    stop("`annotation` must be a list.", call. = FALSE)
  }

  if (length(x$annotation) > 0L) {
    annotationNames <- names(x$annotation)
    validate_character(annotationNames, "annotation names", shape = "vector")
    if (anyDuplicated(annotationNames)) {
      stop("Each entry in `annotation` must have a unique name.", call. = FALSE)
    }
    for (name in annotationNames) {
      dat <- x$annotation[[name]]
      if (!is.data.frame(dat)) {
        stop("`annotation$", name, "` must be a data frame.", call. = FALSE)
      }
      if (!"ProteinID" %in% names(dat)) {
        stop("`annotation$", name, "` must contain `ProteinID`.", call. = FALSE)
      }
      validate_character(dat$ProteinID, paste0("annotation$", name, "$ProteinID"),
                         shape = "vector")
      missingID <- setdiff(dat$ProteinID, proteinID)
      if (length(missingID) > 0L) {
        stop("The following proteins in `annotation$", name,
             "` are missing from `proteinInformation`: ",
             paste(missingID, collapse = ", "), ".", call. = FALSE)
      }
    }
  }

  ## check removed data
  if (!is.list(x$removedData) || is.data.frame(x$removedData)) {
    stop("`removedData` must be a list.", call. = FALSE)
  }

  if (length(x$removedData) > 0L) {
    removedNames <- names(x$removedData)
    validate_character(removedNames, "removedData names", shape = "vector")
    if (anyDuplicated(removedNames)) {
      stop("Each entry in `removedData` must have a unique name.", call. = FALSE)
    }
    if (!all(vapply(x$removedData, is.data.frame, logical(1)))) {
      stop("Each entry in `removedData` must be a data frame.", call. = FALSE)
    }
  }

  ## check data source
  validate_character(x$source, "source")

  ## check processing history
  if (!is.list(x$history) || is.data.frame(x$history)) {
    stop("`history` must be a list.", call. = FALSE)
  }

  for (entry in x$history) {
    if (!is.list(entry) || is.data.frame(entry) || !"step" %in% names(entry)) {
      stop("Each entry in `history` must contain a processing step.",
           call. = FALSE)
    }
    validate_character(entry$step, "history$step")
  }

  invisible(x)
}

##------------------------------------------------------------------------------
#'
#' Extract the protein abundance data
#'
#' @description
#' Extract protein abundance data from an object of class \code{msDiaLogue}.
#' If a data frame is provided, return it unchanged.
#'
#' @param x An object of class \code{msDiaLogue} or a data frame containing
#' protein abundance data.
#'
#' @return
#' A data frame containing protein abundance data.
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
  validate_logical(current, "current")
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
#' Extract biological annotations
#'
#' @description
#' Extract biological annotations from an object of class \code{msDiaLogue}.
#'
#' @param x An object of class \code{msDiaLogue}.
#'
#' @param type A character string (default = NULL) specifying the type of
#' biological annotation to extract.
#' If \code{NULL}, all available annotation types are returned.
#'
#' @param current A logical value (default = TRUE) specifying whether to
#' return annotations only for proteins present in the current data set.
#'
#' @return
#' A named list of data frames containing biological annotations if \code{type}
#' is \code{NULL}, or a data frame containing the specified annotation otherwise.
#'
#' @noRd

get_annotation <- function(x, type = NULL, current = TRUE) {
  validate_msDiaLogue(x)
  validate_logical(current, "current")
  annotation <- x$annotation
  if (!is.null(type)) {
    validate_character(type, "type")
    if (!type %in% names(annotation)) {
      stop("Annotation `", type, "` is not available.", call. = FALSE)
    }
    annotation <- annotation[type]
  }
  if (current) {
    proteinCols <- setdiff(names(x$dataSet), c("R.Condition", "R.Replicate"))
    annotation <- lapply(annotation, function(dat) {
      dat[dat$ProteinID %in% proteinCols, , drop = FALSE]
    })
  }
  if (!is.null(type)) {
    return(annotation[[type]])
  }
  return(annotation)
}

##------------------------------------------------------------------------------
#'
#' Update an msDiaLogue object
#'
#' @description
#' Update protein abundance data in an object of class \code{msDiaLogue}
#' while preserving protein information, biological annotations, and
#' the data source.
#' Append the processing step and its parameters to the processing history and
#' store any removed data in \code{removedData}.
#' If the original input is a data frame, return the updated data frame.
#'
#' @param x An object of class \code{msDiaLogue} or a data frame containing
#' the original protein abundance data.
#'
#' @param dataSet A data frame containing the updated protein abundance data.
#'
#' @param step A non-empty character string specifying the processing step.
#'
#' @param parameters A list (default = list()) specifying the parameters used
#' in the processing step.
#'
#' @param removedData A data frame (default = NULL) containing data removed
#' during the processing step.
#' If \code{NULL}, no removed data are appended.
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
  validate_character(step, "step")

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
    names(x$removedData) <- make.unique(names(x$removedData))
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
#' Print a summary of an object of class \code{msDiaLogue}, including the data
#' source, the number of samples and proteins, available biological annotations,
#' condition and replicate levels, the number of missing values, and
#' the processing history.
#'
#' @param x An object of class \code{msDiaLogue}.
#'
#' @param ... Additional arguments. Currently unused.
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

  if (length(x$annotation) > 0L) {
    cat("Annotations:    ", paste(names(x$annotation), collapse = ", "), "\n",
        sep = "")
  }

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
