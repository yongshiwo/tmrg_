#!/bin/tcsh

# Set the following evnironment variable and path for Liberate
setenv ALTOSHOME "/eda/cadence/2021-22/RHELx86/LIBERATE_21.11.316"
setenv PATH $ALTOSHOME/bin:$PATH

# Wait till license becomes available
setenv ALTOS_QUEUE 1

# Enable 64bit mode
setenv CDS_AUTO_64BIT ALL

#Set that path as AMSRAK_ROOT
setenv AMSRAK_ROOT `pwd`

# Do not try to checkout Liberate_LX_Server license
setenv LIBERATE_LORDER PRODUCT

# Set the following to include integrated Spectre in your executable path
setenv PATH $ALTOSHOME/tools.lnx86/spectre/bin:$PATH
