#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Mon Apr 13 18:06:58 2026
#_expected_values
#C should work with SS version:
#C file created using an r4ss function
#C file write time: 2025-05-21  16:54:14
#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
1992 #_StartYr
2024 #_EndYr
1 #_Nseas
 12 #_months/season
2 #_Nsubseasons (even number, minimum is 2)
1 #_spawn_month
1 #_Nsexes: 1, 2, -1  (use -1 for 1 sex setup with SSB multiplied by female_frac parameter)
11 #_Nages=accumulator age, first age is always age 0
1 #_Nareas
4 #_Nfleets (including surveys)
#_fleet_type: 1=catch fleet; 2=bycatch only fleet; 3=survey; 4=predator(M2) 
#_sample_timing: -1 for fishing fleet to use season-long catch-at-age for observations, or 1 to use observation month;  (always 1 for surveys)
#_fleet_area:  area the fleet/survey operates in 
#_units of catch:  1=bio; 2=num (ignored for surveys; their units read later)
#_catch_mult: 0=no; 1=yes
#_rows are fleets
#_fleet_type fishery_timing area catch_units need_catch_mult fleetname
 1 -1 1 1 0 commercial  # 1
 3 1 1 1 0 IBTS  # 2
 3 1 1 1 0 CPUE_trawl  # 3
 3 1 1 1 0 DEPM  # 4
#Bycatch_fleet_input_goes_next
#a:  fleet index
#b:  1=include dead bycatch in total dead catch for F0.1 and MSY optimizations and forecast ABC; 2=omit from total catch for these purposes (but still include the mortality)
#c:  1=Fmult scales with other fleets; 2=bycatch F constant at input value; 3=bycatch F from range of years
#d:  F or first year of range
#e:  last year of range
#f:  not used
# a   b   c   d   e   f 
#_catch:_columns_are_year,season,fleet,catch,catch_se
#_Catch data: yr, seas, fleet, catch, catch_se
-999 1 1 29774.7 0.05
1992 1 1 27858 0.05
1993 1 1 31521 0.05
1994 1 1 28441 0.05
1995 1 1 25147 0.05
1996 1 1 20400 0.05
1997 1 1 29491 0.05
1998 1 1 41564 0.05
1999 1 1 27733 0.05
2000 1 1 26160 0.05
2001 1 1 24910 0.05
2002 1 1 22506 0.05
2003 1 1 18887 0.05
2004 1 1 23252 0.05
2005 1 1 22695 0.05
2006 1 1 23902 0.05
2007 1 1 22790 0.05
2008 1 1 22993 0.05
2009 1 1 25737 0.05
2010 1 1 26556 0.05
2011 1 1 21875 0.05
2012 1 1 24868 0.05
2013 1 1 28993 0.05
2014 1 1 29017 0.05
2015 1 1 32723 0.05
2016 1 1 40730 0.05
2017 1 1 36946 0.05
2018 1 1 31661 0.05
2019 1 1 35520 0.05
2020 1 1 30177 0.05
2021 1 1 26320 0.05
2022 1 1 24997 0.05
2023 1 1 24766 0.05
2024 1 1 19628 0.05
-9999 0 0 0 0
#
#
 #_CPUE_and_surveyabundance_observations
#_Units:  0=numbers; 1=biomass; 2=F; 30=spawnbio; 31=recdev; 32=spawnbio*recdev; 33=recruitment; 34=depletion(&see Qsetup); 35=parm_dev(&see Qsetup)
#_Errtype:  -1=normal; 0=lognormal; >0=T
#_SD_Report: 0=no sdreport; 1=enable sdreport
#_Fleet Units Errtype SD_Report
1 1 0 0 # commercial
2 1 0 0 # IBTS
3 1 0 0 # CPUE_trawl
4 30 0 0 # DEPM
#_year month index obs err
1992 10.5 2 17750.6 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 19147.5 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 21949.2 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 20023.8 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 22180.3 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 21128.5 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 19447.9 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 21250.3 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 18509.2 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 17469.6 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 14019.3 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 13562.7 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 15555.8 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 15103.1 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 15062.9 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 15310.2 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 15289.1 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 14555.4 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 15003.5 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 17015.1 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 21567.1 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 24110.8 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 22550.3 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 21517.4 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 22947.3 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 25191.6 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 2 21034.2 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 2 25265 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 2 28550.7 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 5.78421 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.10369 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.13236 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 6.96503 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.37342 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.60881 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.56416 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.86512 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.19778 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 6.1267 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.47544 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.54959 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.32166 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.32079 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.209 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.22154 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.70897 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.49046 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.92762 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 8.18313 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.7842 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.23797 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.44343 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.40812 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.51623 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 7.98408 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 8.53655 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 8.28948 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 3 7.41307 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 3 6.65893 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 3 7.74155 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 3 8.6937 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 3 8.15427 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 82781 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 93679.6 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 117115 0.4 #_orig_obs: 185490 DEPM
2022 2.5 4 121022 0.4 #_orig_obs: 75260 DEPM
-9999 1 1 1 1 # terminator for survey observations 
#
0 #_N_fleets_with_discard
#_discard_units (1=same_as_catchunits(bio/num); 2=fraction; 3=numbers)
#_discard_errtype:  >0 for DF of T-dist(read CV below); 0 for normal with CV; -1 for normal with se; -2 for lognormal; -3 for trunc normal with CV
# note: only enter units and errtype for fleets with discard 
# note: discard data is the total for an entire season, so input of month here must be to a month in that season
#_Fleet units errtype
# -9999 0 0 0.0 0.0 # terminator for discard data 
#
0 #_use meanbodysize_data (0/1)
#_COND_0 #_DF_for_meanbodysize_T-distribution_like
# note:  type=1 for mean length; type=2 for mean body weight 
#_yr month fleet part type obs stderr
#  -9999 0 0 0 0 0 0 # terminator for mean body size data 
#
# set up population length bin structure (note - irrelevant if not using size data and using empirical wtatage
2 # length bin method: 1=use databins; 2=generate from binwidth,min,max below; 3=read vector
1 # binwidth for population size comp 
10 # minimum size in the population (lower edge of first bin and size at age 0.00) 
40 # maximum size in the population (lower edge of last bin) 
0 # use length composition data (0/1/2) where 2 invokes new comp_comtrol format
# see manual for format of length composition data 
#
12 #_N_age_bins
 0 1 2 3 4 5 6 7 8 9 10 11
1 #_N_ageerror_definitions
 0.5 1.5 2.5 3.5 4.5 5.5 6.5 7.5 8.5 9.5 10.5 11.5
 0 7.16e-57 9.72e-45 4.15e-34 5.61e-25 2.42e-17 3.38e-11 1.57e-06 0.00257853 0.173014 0.824406 0.824406
#_mintailcomp: upper and lower distribution for females and males separately are accumulated until exceeding this level.
#_addtocomp:  after accumulation of tails; this value added to all bins
#_combM+F: males and females treated as combined sex below this bin number 
#_compressbins: accumulate upper tail by this number of bins; acts simultaneous with mintailcomp; set=0 for no forced accumulation
#_Comp_Error:  0=multinomial, 1=dirichlet using Theta*n, 2=dirichlet using beta, 3=MV_Tweedie
#_ParmSelect:  parm number for dirichlet or MV_Tweedie
#_minsamplesize: minimum sample size; set to 1 to match 3.24, minimum value is 0.001
#
#_mintailcomp addtocomp combM+F CompressBins CompError ParmSelect minsamplesize
0 1e-07 1 0 0 0 0.01 #_fleet:1_commercial
0 1e-07 1 0 0 0 0.01 #_fleet:2_IBTS
0 1e-07 1 0 0 0 0.01 #_fleet:3_CPUE_trawl
0 1e-07 1 0 0 0 0.01 #_fleet:4_DEPM
1 #_Lbin_method_for_Age_Data: 1=poplenbins; 2=datalenbins; 3=lengths
# sex codes:  0=combined; 1=use female only; 2=use male only; 3=use both as joint sex*length distribution
# partition codes:  (0=combined; 1=discard; 2=retained
#_yr month fleet sex part ageerr Lbin_lo Lbin_hi Nsamp datavector(female-male)
1992  7 1  0 0 1 -1 -1 100  1.40567 33.2862 28.3711 10.0593 5.58862 4.63441 3.63152 2.98001 2.43194 2.17641 1.72756 3.70723
1993  7 1  0 0 1 -1 -1 100  0.28872 21.0418 29.5937 19.8577 7.40603 4.2563 3.56252 2.81283 2.37285 2.35252 1.95972 4.49536
1994  7 1  0 0 1 -1 -1 100  2.84547 23.9248 24.1253 17.4747 12.3276 4.76035 2.74252 2.27726 1.82478 1.88496 1.74949 4.0627
1995  7 1  0 0 1 -1 -1 100  3.41354 23.4798 16.3842 17.1394 13.0615 9.54644 3.77511 2.21292 1.91327 1.96903 2.087 5.01774
1996  7 1  0 0 1 -1 -1 100  31.1933 22.0988 10.7964 7.67788 8.45062 6.67236 4.91028 1.88216 1.08453 1.12581 1.1905 2.91725
1997  7 1  0 0 1 -1 -1 100  2.695 48.9231 14.4536 7.64971 5.72269 6.44489 4.97895 3.5111 1.30755 0.913352 0.983646 2.41632
1998  7 1  0 0 1 -1 -1 100  4.22938 22.5917 35.3798 10.9926 6.11265 4.61493 5.08566 3.83664 2.65697 1.1515 0.960114 2.38813
1999  7 1  0 0 1 -1 -1 100  17.807 16.7016 14.3024 24.3073 7.90308 4.39196 3.25951 3.52581 2.63092 1.97745 0.956037 2.23688
2000  7 1  0 0 1 -1 -1 100  5.97829 26.827 12.195 11.3223 20.2212 6.67244 3.72481 2.77176 3.05083 2.66176 1.53553 3.03908
2001  7 1  0 0 1 -1 -1 100  29.3185 22.7909 12.6727 6.24048 6.05725 10.7972 3.49565 1.91112 1.42699 1.79216 1.15092 2.34619
2002  7 1  0 0 1 -1 -1 100  7.36971 26.8628 18.6312 11.243 5.82521 5.83926 10.6555 3.52521 2.02099 1.97432 1.91811 4.13473
2003  7 1  0 0 1 -1 -1 100  19.7584 18.2924 15.853 11.8982 7.55484 4.05419 4.1203 7.59926 2.57771 1.85563 1.87662 4.55938
2004  7 1  0 0 1 -1 -1 100  5.15051 33.2377 12.2685 11.5182 9.09525 5.98287 3.26988 3.33868 6.21679 2.54364 2.13691 5.24115
2005  7 1  0 0 1 -1 -1 100  7.10395 37.2476 17.6731 6.69029 6.60817 5.40605 3.64727 2.03275 2.16537 4.45121 2.09128 4.88298
2006  7 1  0 0 1 -1 -1 100  2.18669 25.1273 25.8055 13.2642 5.28287 5.40586 4.53579 3.12641 1.90451 2.98309 3.54773 6.83008
2007  7 1  0 0 1 -1 -1 100  0.90358 14.6101 19.5143 20.9689 11.3397 4.6791 4.91082 4.2061 3.01617 2.52213 3.78308 9.54593
2008  7 1  0 0 1 -1 -1 100  19.4979 22.7694 10.0108 10.085 11.3984 6.38617 2.7027 2.89525 2.56279 2.30003 2.59129 6.80019
2009  7 1  0 0 1 -1 -1 100  10.8184 29.2518 14.836 7.06882 7.49214 8.77251 5.04083 2.17828 2.42879 2.70112 2.72097 6.69034
2010  7 1  0 0 1 -1 -1 100  25.5075 23.8222 14.797 8.121 4.07116 4.47042 5.36863 3.14896 1.43377 2.03214 2.14162 5.08558
2011  7 1  0 0 1 -1 -1 100  38.2774 18.1175 12.4378 8.38366 4.84159 2.51474 2.83228 3.47153 2.106 1.30943 1.67538 4.03266
2012  7 1  0 0 1 -1 -1 100  42.5973 27.9611 7.73888 5.76181 4.08604 2.44462 1.30226 1.49695 1.88213 1.30484 0.972027 2.45204
2013  7 1  0 0 1 -1 -1 100  10.6798 35.498 24.0809 7.23279 5.66536 4.16211 2.55385 1.38933 1.66254 2.36764 1.47321 3.23441
2014  7 1  0 0 1 -1 -1 100  9.28087 24.8957 24.086 17.6842 5.58844 4.53502 3.4171 2.14104 1.23132 1.83571 1.7402 3.56442
2015  7 1  0 0 1 -1 -1 100  17.1508 29.1227 13.4075 14.0649 10.8644 3.55682 2.96027 2.2718 1.4331 1.03945 1.23602 2.89227
2016  7 1  0 0 1 -1 -1 100  3.52543 29.3557 21.4648 10.706 11.8153 9.45455 3.17438 2.67081 2.02425 1.46254 1.23811 3.10813
2017  7 1  0 0 1 -1 -1 100  6.59675 34.3665 17.6412 12.7624 6.69763 7.65821 6.19387 2.02018 1.62825 1.36212 0.932985 2.13988
2018  7 1  0 0 1 -1 -1 100  15.1838 34.9156 17.6768 9.68394 7.35715 3.88465 4.27094 3.24162 1.00854 0.896328 0.597062 1.28362
2019  7 1  0 0 1 -1 -1 100  6.7526 30.0016 24.4476 13.4042 7.68925 5.85194 3.04807 3.29784 2.47591 0.914585 0.668502 1.44785
2020  7 1  0 0 1 -1 -1 100  5.23047 29.886 19.333 17.1028 9.81295 5.64951 4.26725 2.20102 2.37218 1.8977 0.695173 1.55203
2021  7 1  0 0 1 -1 -1 100  8.78305 24.7675 19.4084 13.6265 12.5882 7.22856 4.12072 3.0751 1.60509 1.97396 1.02166 1.80129
2022  7 1  0 0 1 -1 -1 100  2.181 31.229 16.6926 14.2037 10.3912 9.59656 5.4566 3.07236 2.29781 1.47862 1.15695 2.24357
2023  7 1  0 0 1 -1 -1 100  9.48369 39.7575 18.7025 8.13536 7.08047 5.08891 4.57536 2.52443 1.39247 1.13745 0.652086 1.46985
2024  7 1  0 0 1 -1 -1 100  8.65071 29.3701 25.8052 13.1202 5.84394 5.09067 3.63195 3.22978 1.77989 1.14933 0.753513 1.57481
1992  10.5 2  0 0 1 -1 -1 10  0 3.37205 3.86037 1.13715 0.537289 0.344386 0.107789 0.0970443 0.0907914 0.101536 0.107246 0.244352
1993  10.5 2  0 0 1 -1 -1 10  0 2.86801 3.56972 1.98887 0.630838 0.277528 0.0911348 0.0775556 0.0736372 0.0892944 0.0978945 0.235513
1994  10.5 2  0 0 1 -1 -1 10  0 1.99491 3.54355 2.13263 1.27939 0.377807 0.0850607 0.0758071 0.0681304 0.0860375 0.104007 0.252668
1995  10.5 2  0 0 1 -1 -1 10  0 2.14313 2.58831 2.2496 1.45783 0.814191 0.122832 0.0748689 0.0702183 0.0852861 0.112826 0.280905
1996  10.5 2  0 0 1 -1 -1 10  0 2.8306 2.54195 1.50184 1.40551 0.847947 0.2421 0.0988367 0.0633541 0.0801115 0.109492 0.278249
1997  10.5 2  0 0 1 -1 -1 10  0 4.56147 2.40681 1.0584 0.673333 0.587177 0.181552 0.140685 0.0600583 0.0536552 0.077783 0.199072
1998  10.5 2  0 0 1 -1 -1 10  0 1.781 5.1363 1.32641 0.628162 0.37323 0.167466 0.141286 0.113709 0.0635647 0.0748269 0.194043
1999  10.5 2  0 0 1 -1 -1 10  0 1.59732 2.51648 3.55387 0.98865 0.437135 0.133467 0.163055 0.142895 0.135817 0.0955041 0.2358
2000  10.5 2  0 0 1 -1 -1 10  0 2.42894 2.02973 1.56588 2.38141 0.618139 0.140368 0.116696 0.14972 0.1643 0.129273 0.275551
2001  10.5 2  0 0 1 -1 -1 10  0 2.73847 2.80412 1.14744 0.953652 1.3542 0.180598 0.111695 0.0990115 0.158892 0.141465 0.310464
2002  10.5 2  0 0 1 -1 -1 10  0 2.55885 3.25877 1.63407 0.719994 0.557601 0.40612 0.147276 0.0970151 0.119639 0.152331 0.348336
2003  10.5 2  0 0 1 -1 -1 10  0 2.00321 3.19101 1.98995 1.07444 0.440741 0.17464 0.344764 0.130417 0.115261 0.151938 0.383626
2004  10.5 2  0 0 1 -1 -1 10  0 3.35258 2.15542 1.68131 1.12898 0.567488 0.118968 0.127652 0.259139 0.125975 0.136367 0.346132
2005  10.5 2  0 0 1 -1 -1 10  0 3.61862 3.156 0.992687 0.833781 0.52122 0.133825 0.0758257 0.0853945 0.194851 0.113535 0.274257
2006  10.5 2  0 0 1 -1 -1 10  0 2.24665 4.09768 1.75003 0.592713 0.463464 0.14799 0.102672 0.0637651 0.107936 0.142469 0.28463
2007  10.5 2  0 0 1 -1 -1 10  0 1.74706 3.00187 2.67938 1.23216 0.388506 0.155172 0.133747 0.0963805 0.0835711 0.135562 0.346591
2008  10.5 2  0 0 1 -1 -1 10  0 2.65574 2.14715 1.79727 1.72734 0.739506 0.119102 0.128394 0.114128 0.104862 0.127797 0.338702
2009  10.5 2  0 0 1 -1 -1 10  0 3.10193 2.88888 1.14373 1.03086 0.922352 0.201698 0.0877133 0.0982025 0.110896 0.118649 0.295096
2010  10.5 2  0 0 1 -1 -1 10  0 2.94624 3.3693 1.53653 0.655031 0.549628 0.251193 0.148272 0.0678468 0.0981213 0.110814 0.267026
2011  10.5 2  0 0 1 -1 -1 10  0 2.63411 3.32741 1.86339 0.915022 0.363148 0.155644 0.191974 0.116965 0.0750699 0.103714 0.253541
2013  10.5 2  0 0 1 -1 -1 10  0 3.30218 4.11386 1.02666 0.683834 0.383888 0.0896416 0.0490798 0.0592069 0.0886043 0.0623665 0.140685
2014  10.5 2  0 0 1 -1 -1 10  0 2.18534 3.89002 2.37306 0.637694 0.395428 0.113388 0.0715035 0.0418699 0.0672072 0.071955 0.152533
2015  10.5 2  0 0 1 -1 -1 10  0 2.96729 2.5116 2.18931 1.4381 0.359769 0.113952 0.0882129 0.0579139 0.0474407 0.0663385 0.160078
2016  10.5 2  0 0 1 -1 -1 10  0 2.69825 3.31963 1.37592 1.29143 0.789741 0.100917 0.0863503 0.0690627 0.056681 0.0592665 0.152761
2017  10.5 2  0 0 1 -1 -1 10  0 3.17073 2.94844 1.77247 0.791053 0.691222 0.216191 0.0748896 0.0667267 0.0664789 0.0593737 0.142421
2018  10.5 2  0 0 1 -1 -1 10  0 3.41929 3.1813 1.44815 0.937525 0.390327 0.17496 0.148625 0.0540551 0.0609715 0.0561233 0.128673
2021  10.5 2  0 0 1 -1 -1 10  0 2.1697 3.13179 1.82705 1.44695 0.663156 0.15601 0.131921 0.081852 0.127687 0.0900828 0.173801
2022  10.5 2  0 0 1 -1 -1 10  0 3.24229 2.40535 1.70019 1.06865 0.790071 0.185919 0.118941 0.105574 0.0891332 0.0947226 0.199166
2023  10.5 2  0 0 1 -1 -1 10  0 3.62393 3.13106 1.13331 0.863845 0.507187 0.192547 0.123114 0.0820733 0.0881362 0.074836 0.179958
-9999  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
#
0 #_Use_MeanSize-at-Age_obs (0/1)
#
0 #_N_environ_variables
# -2 in yr will subtract mean for that env_var; -1 will subtract mean and divide by stddev (e.g. Z-score)
#Yr Variable Value
#
# Sizefreq data. Defined by method because a fleet can use multiple methods
0 # N sizefreq methods to read (or -1 for expanded options)
#
0 # do tags (0/1)
#
0 #    morphcomp data(0/1) 
#  Nobs, Nmorphs, mincomp
#  yr, seas, type, partition, Nsamp, datavector_by_Nmorphs
#
0  #  Do dataread for selectivity priors(0/1)
# Yr, Seas, Fleet,  Age/Size,  Bin,  selex_prior,  prior_sd
# feature not yet implemented
#
999

