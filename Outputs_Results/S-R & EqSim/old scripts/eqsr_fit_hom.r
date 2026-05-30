eqsr_fit_hom <- function(stk, nsamp = 5000, models = c("Ricker","Segreg","Bevholt"),
                       method = "Buckland",
                       id.sr = NULL, remove.years = NULL, delta = 1.3, nburn = 10000)
{
  
  if(any(models %in% c("ricker","segreg","bevholt"))) {
    return(cat("Please note that the msy stock-recruitment functions have been renamed:
               ricker -> Ricker
               bevholt -> Bevholt
               segreg ->  Segreg
               smooth_hockey -> Smooth_hockey
               This was done to resolve conflicts with same named functions in the FLCore-package.
               ERGO: use a capital in the first letter if you want to call these functions"))
  }
  
  dms <- FLCore::dims(stk)
  rage <- dms $ min
  if (rage == 0)
  { x = FLCore::stock.n(stk)[1,drop=TRUE]
  } else {
    x = c(FLCore::stock.n(stk)[1,-seq(rage),drop=TRUE],rep(NA,rage))
  }
  
  rby <- data.frame(year = with(dms, minyear:maxyear),
                    rec = x,
                    ssb = ssb_user ,
                    fbar = FLCore::fbar(stk)[drop=TRUE],
                    landings=FLCore::landings(stk)[drop=TRUE],
                    catch=FLCore::catch(stk)[drop=TRUE])
  
  row.names(rby) <- NULL
  rby <- rby[!is.na(rby$rec),]
  # This is for stuff later down the pipes
  
  data <- rby[,1:3]
  
  # EINAR: strange that here only the ssb is set to as NA
  #        question how this affect what happens further down the line
  if (!is.null(remove.years)) {
    data $ ssb[data $ year %in% remove.years] <- NA
  }
  #--------------------------------------------------------
  # tidy data - remove nas
  #--------------------------------------------------------
  data <- data[complete.cases(data),]
  
  if (is.null(id.sr)) id.sr <- FLCore::name(stk)
  
  method <- match.arg(method, c("Buckland","Simmonds","King","Cadigan"))
  if (!is.character(models)) stop("models arg should be character vector giving names of stock recruit models")
  
  if (method == "Buckland") {
    return(c(eqsr_Buckland(data, nsamp, models), list(stk = stk,rby=rby, id.sr=id.sr)))
  } else
  {
    cat("The", method, "is not ready yet!  Working on it!\n")
  }
  }

