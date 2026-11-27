## ---------------------------
##
## Script name: Validating ACORN AX3 collections
##
## Purpose of script:
##
## Author: Dr. Cory Holdom
##
## Date Created: 2026-07-07
##
## Copyright (c) Cory Holdom, 2026
## Email: cory.holdom@ndcn.ox.ac.uk
##
## ---------------------------
##
## Notes:
##   
##
## ---------------------------

require(GGIR)

check_dir_and_run = function(in_path){
  
  file_list = list.files(in_path)
  
  if(length(file_list) != 1){
    
    stop("ERROR: There is more than one file in the validation directory.")
    
  }
  
  if(tools::file_ext(file_list) != "cwa"){
    
    stop("ERROR: The file found is not a cwa file.")
    
  }
  
  print(paste("Initial checks passed. Running GGIR on", file_list))
  
  GGIR::GGIR(datadir = input_path,
             outputdir = "GGIR_Out",
             configfile = "config_file",
             visualReport = T)
  
}

## Location of GGIR config file
config_file = "config.csv"

## Default location of ax3 file(s)
default_ax3_path = "~/AX3 data temporary/Analysing"

## Location of AX3 file(s) for validation
## ONLY USE ONE FILE FOR ACORN VALIDATION

input_path = rstudioapi::selectDirectory(path = default_ax3_path,
                                         caption = "Where is the AX3 recording located?")


check_dir_and_run(input_path)



