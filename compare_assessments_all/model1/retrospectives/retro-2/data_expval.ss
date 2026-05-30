#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Wed May 21 17:07:15 2025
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
-999 1 1 29742.9 0.05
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
1992 10.5 2 17333 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 18989.4 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 21977.6 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 19984.1 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 21967.9 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 21052.1 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 19384.9 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 21059.9 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 18285.7 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 17149.3 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 13657.7 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 13139.1 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 15023.8 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 14619.6 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 14599.3 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 14632.3 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 14513.2 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 13785.2 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 14186.5 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 16080.1 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 20947 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 23539.1 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 22048.3 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 21150 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 22750.9 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 25547.4 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 2 22916.7 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 2 25901.7 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 -2 25493.6 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 5.74483 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.05564 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.13524 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 6.97527 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.35007 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.63419 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.56767 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.85804 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.18934 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 6.07626 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.42569 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.4891 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.24585 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.25621 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.16355 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.17324 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.5847 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.36861 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.77949 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 7.98199 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.65857 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.13976 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.36684 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.37165 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.52869 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 8.09624 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 8.87602 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 8.79392 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 3 8.0751 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 3 7.30944 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 3 8.33439 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 -3 8.3605 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 -3 7.92069 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 80001.2 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 91756.5 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 117588 0.4 #_orig_obs: 185490 DEPM
2022 2.5 4 127338 0.4 #_orig_obs: 75260 DEPM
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
1992  7 1  0 0 1 -1 -1 100  1.17153 33.7454 29.4198 9.6038 4.64724 3.9484 3.08086 2.62878 2.28478 2.30442 2.43095 4.73412
1993  7 1  0 0 1 -1 -1 100  0.22959 21.4186 30.2093 20.2837 6.96482 3.48416 2.97995 2.33615 2.04601 2.18201 2.26507 5.60068
1994  7 1  0 0 1 -1 -1 100  2.98266 24.0992 24.6905 17.6152 12.4348 4.41423 2.20342 1.86355 1.4821 1.64298 1.89486 4.67661
1995  7 1  0 0 1 -1 -1 100  3.39528 23.3989 16.2332 17.6694 13.2631 9.70001 3.52101 1.78646 1.57421 1.67376 2.19906 5.58567
1996  7 1  0 0 1 -1 -1 100  31.3698 22.2109 10.555 7.59585 8.69908 6.75988 4.94267 1.73253 0.865632 0.94548 1.20784 3.11538
1997  7 1  0 0 1 -1 -1 100  2.47568 49.8706 14.3619 7.39398 5.59761 6.52505 4.93696 3.46473 1.18031 0.744222 0.966056 2.48292
1998  7 1  0 0 1 -1 -1 100  4.13774 22.1865 36.1706 11.0387 5.95926 4.52704 5.16327 3.81552 2.62638 1.04138 0.927518 2.40622
1999  7 1  0 0 1 -1 -1 100  17.7909 15.8412 14.2456 25.1641 8.01086 4.31031 3.22324 3.61283 2.64174 1.968 0.941721 2.24957
2000  7 1  0 0 1 -1 -1 100  5.89991 26.4289 11.6397 11.3498 21.0351 6.78732 3.67044 2.75322 3.13962 2.68585 1.54657 3.06356
2001  7 1  0 0 1 -1 -1 100  29.339 22.5878 12.531 5.99022 6.08763 11.2279 3.5562 1.88406 1.41902 1.83965 1.16385 2.37358
2002  7 1  0 0 1 -1 -1 100  7.29259 26.5596 18.559 11.174 5.62012 5.89412 11.1294 3.60187 2.00305 1.98641 1.96371 4.21609
2003  7 1  0 0 1 -1 -1 100  19.8319 17.4119 15.8322 11.9705 7.58343 3.9471 4.1983 8.02144 2.66367 1.86955 1.93745 4.73256
2004  7 1  0 0 1 -1 -1 100  4.92476 33.6077 11.6285 11.4555 9.11259 5.98061 3.16431 3.38292 6.5261 2.60959 2.19276 5.41476
2005  7 1  0 0 1 -1 -1 100  7.09797 37.5554 17.5711 6.30028 6.52973 5.38136 3.62233 1.95445 2.18172 4.6369 2.14781 5.02098
2006  7 1  0 0 1 -1 -1 100  1.97858 24.9355 26.1327 13.2323 4.99176 5.35979 4.53038 3.11581 1.85055 3.06034 3.70497 7.10736
2007  7 1  0 0 1 -1 -1 100  1.01936 14.3885 19.0966 21.2449 11.3179 4.42339 4.87131 4.20313 3.00892 2.49364 3.93913 9.99326
2008  7 1  0 0 1 -1 -1 100  19.6311 22.3562 9.1835 10.0673 11.7814 6.50241 2.60652 2.92983 2.61203 2.34688 2.73319 7.24968
2009  7 1  0 0 1 -1 -1 100  10.8232 29.2431 14.5445 6.47539 7.46834 9.05433 5.12527 2.09787 2.45513 2.76161 2.86014 7.09114
2010  7 1  0 0 1 -1 -1 100  25.5235 23.792 14.7766 7.95084 3.72443 4.45029 5.53372 3.19745 1.38225 2.06424 2.24093 5.36365
2011  7 1  0 0 1 -1 -1 100  38.5541 17.9505 12.3779 8.3425 4.72337 2.29243 2.80956 3.56561 2.13093 1.28347 1.7421 4.22757
2012  7 1  0 0 1 -1 -1 100  42.9978 28.4626 7.45415 5.57424 3.95268 2.31848 1.15406 1.44355 1.87913 1.28766 0.977004 2.49866
2013  7 1  0 0 1 -1 -1 100  10.6499 35.9471 24.5206 6.96888 5.48267 4.02754 2.42285 1.23176 1.60704 2.37701 1.48533 3.27926
2014  7 1  0 0 1 -1 -1 100  9.27118 24.715 24.4701 18.0676 5.4026 4.40351 3.31773 2.03816 1.10567 1.81158 1.7693 3.6276
2015  7 1  0 0 1 -1 -1 100  17.1962 29.1534 13.2903 14.2528 11.0716 3.42979 2.86711 2.20363 1.37191 0.965493 1.24944 2.94828
2016  7 1  0 0 1 -1 -1 100  3.44803 29.8626 21.3496 10.5451 11.8971 9.57376 3.04162 2.5799 1.96472 1.39844 1.21944 3.1198
2017  7 1  0 0 1 -1 -1 100  6.44313 35.4261 17.4592 12.5088 6.50076 7.59887 6.21311 1.92966 1.57116 1.32117 0.914215 2.11387
2018  7 1  0 0 1 -1 -1 100  15.1335 36.4543 17.5876 9.26921 6.98381 3.67116 4.14805 3.18081 0.940843 0.843992 0.566416 1.22032
2019  7 1  0 0 1 -1 -1 100  6.68785 31.2205 25.0713 13.0981 7.24463 5.48648 2.84201 3.15637 2.39044 0.840146 0.619268 1.34281
2020  7 1  0 0 1 -1 -1 100  5.0787 31.2601 19.7354 17.2033 9.43037 5.25054 3.94547 2.02308 2.23649 1.79677 0.630474 1.40941
2021  7 1  0 0 1 -1 -1 100  8.76848 23.4058 20.7192 14.1931 12.9553 7.119 3.91738 2.90238 1.50394 1.8911 0.961326 1.66297
2022  7 1  0 0 1 -1 -1 100  3.12062 27.4693 16.5452 15.8462 11.3117 10.2903 5.56862 3.00952 2.22181 1.41294 1.09917 2.10465
2023  7 1  0 0 1 -1 -1 100  4.76513 26.1852 18.4156 11.6935 11.6694 8.34452 7.53529 4.03483 2.17894 1.79398 1.03852 2.34517
2024  7 1  0 0 1 -1 -1 100  4.37532 35.4356 15.5678 11.543 7.63697 7.63284 5.41582 4.83662 2.5868 1.63832 1.07868 2.2523
1992  10.5 2  0 0 1 -1 -1 10  0 3.43946 3.95406 1.06612 0.440781 0.292628 0.0890819 0.0833437 0.083543 0.107026 0.143688 0.300268
1993  10.5 2  0 0 1 -1 -1 10  0 2.9202 3.59203 1.99096 0.584104 0.226435 0.0744391 0.063029 0.0623394 0.0824932 0.113257 0.290718
1994  10.5 2  0 0 1 -1 -1 10  0 1.94836 3.61132 2.12834 1.28357 0.353072 0.0677193 0.0618224 0.0555703 0.0768466 0.116037 0.297329
1995  10.5 2  0 0 1 -1 -1 10  0 2.08613 2.55715 2.29914 1.47437 0.833544 0.11323 0.0601712 0.0580171 0.0744363 0.122779 0.321043
1996  10.5 2  0 0 1 -1 -1 10  0 2.83838 2.48758 1.47862 1.44655 0.869628 0.242974 0.0913772 0.0512448 0.0697064 0.115904 0.308034
1997  10.5 2  0 0 1 -1 -1 10  0 4.60903 2.39616 1.01905 0.659085 0.605212 0.180262 0.139844 0.0549352 0.045398 0.0795171 0.211504
1998  10.5 2  0 0 1 -1 -1 10  0 1.73382 5.21434 1.31495 0.60872 0.370476 0.169251 0.140728 0.11321 0.0586128 0.0748425 0.201055
1999  10.5 2  0 0 1 -1 -1 10  0 1.5039 2.49651 3.6432 1.00034 0.435515 0.131679 0.167561 0.144613 0.136994 0.0966553 0.243026
2000  10.5 2  0 0 1 -1 -1 10  0 2.38219 1.93868 1.56168 2.48031 0.64012 0.138365 0.116535 0.155676 0.168536 0.133259 0.284642
2001  10.5 2  0 0 1 -1 -1 10  0 2.70608 2.77371 1.0954 0.960817 1.43525 0.183974 0.110804 0.099623 0.165801 0.146502 0.322035
2002  10.5 2  0 0 1 -1 -1 10  0 2.53111 3.2579 1.62046 0.696333 0.573312 0.424671 0.15145 0.0973768 0.122889 0.159839 0.36466
2003  10.5 2  0 0 1 -1 -1 10  0 1.91101 3.20465 2.00153 1.08325 0.436401 0.177719 0.365065 0.135803 0.117929 0.160144 0.406505
2004  10.5 2  0 0 1 -1 -1 10  0 3.37796 2.06339 1.67906 1.14108 0.578929 0.115215 0.129998 0.274565 0.131172 0.143075 0.365551
2005  10.5 2  0 0 1 -1 -1 10  0 3.6591 3.15411 0.934228 0.827187 0.526982 0.131983 0.0726378 0.0861176 0.204025 0.118015 0.285621
2006  10.5 2  0 0 1 -1 -1 10  0 2.1988 4.16493 1.74208 0.56145 0.466022 0.146559 0.101459 0.0616554 0.110707 0.149121 0.297218
2007  10.5 2  0 0 1 -1 -1 10  0 1.60536 3.00787 2.76368 1.25781 0.380015 0.155707 0.135202 0.0972808 0.0839505 0.143707 0.36942
2008  10.5 2  0 0 1 -1 -1 10  0 2.63825 1.99963 1.8108 1.81036 0.772387 0.115195 0.130303 0.116662 0.107476 0.13567 0.363264
2009  10.5 2  0 0 1 -1 -1 10  0 3.12844 2.86583 1.05404 1.03859 0.973375 0.205003 0.0844454 0.0992352 0.113392 0.124793 0.312865
2010  10.5 2  0 0 1 -1 -1 10  0 2.96121 3.39721 1.51007 0.604325 0.558215 0.258255 0.15017 0.0652463 0.0994017 0.115506 0.280391
2011  10.5 2  0 0 1 -1 -1 10  0 2.63127 3.34939 1.86465 0.901861 0.338342 0.154276 0.197024 0.11825 0.0734628 0.107284 0.264191
2013  10.5 2  0 0 1 -1 -1 10  0 3.32865 4.18386 0.982256 0.660188 0.374895 0.0839094 0.0429336 0.0563867 0.0871315 0.0611934 0.138602
2014  10.5 2  0 0 1 -1 -1 10  0 2.15812 3.94011 2.40313 0.613893 0.386794 0.108426 0.067038 0.0369218 0.0646891 0.0708259 0.150055
2015  10.5 2  0 0 1 -1 -1 10  0 2.96574 2.49403 2.20954 1.46635 0.351153 0.109218 0.0845308 0.0544095 0.043027 0.0647543 0.157251
2016  10.5 2  0 0 1 -1 -1 10  0 2.71362 3.31599 1.35314 1.3044 0.811504 0.0959317 0.08241 0.0657897 0.0528119 0.0564834 0.147918
2017  10.5 2  0 0 1 -1 -1 10  0 3.26698 2.93194 1.73537 0.770528 0.696305 0.214014 0.0701039 0.0626437 0.0622118 0.0556504 0.134257
2018  10.5 2  0 0 1 -1 -1 10  0 3.58151 3.18542 1.38682 0.893184 0.372364 0.166729 0.142259 0.0488943 0.0552764 0.0508653 0.116677
2021  10.5 2  0 0 1 -1 -1 10  0 2.02801 3.3063 1.87096 1.4664 0.647229 0.142938 0.119362 0.0731243 0.115781 0.0794674 0.150423
2022  10.5 2  0 0 1 -1 -1 10  0 2.38319 2.5768 2.03849 1.25583 0.924966 0.202466 0.124279 0.108845 0.090758 0.0956101 0.198764
2023  10.5 2  0 0 1 -1 -1 10  0 2.34992 2.96675 1.55601 1.3401 0.775846 0.28338 0.172305 0.110123 0.116309 0.0968786 0.232373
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

