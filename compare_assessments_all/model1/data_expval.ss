#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Mon Apr 13 14:14:50 2026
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
-999 1 1 29910 0.05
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
1992 10.5 2 17889.8 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 19534.3 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 22569.5 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 20475.6 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 22508.6 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 21562.1 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 19846.1 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 21508.4 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 18607.4 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 17432.2 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 13869.5 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 13338.9 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 15248.8 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 14858.9 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 14854.2 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 14898.4 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 14755.9 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 13993.3 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 14431 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 16403 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 21487.9 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 24170.4 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 22633.1 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 21668.7 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 23173.6 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 25534.6 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 2 21352.4 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 2 25792 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 2 29665.4 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 5.78784 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.08702 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.13686 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 6.98043 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.35483 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.64868 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.59128 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.87235 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.20647 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 6.08033 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.43495 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.49354 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.25367 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.26401 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.1652 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.15853 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.58215 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.36195 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.77196 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 7.98694 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.67895 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.17243 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.4038 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.41075 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.52798 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 8.05702 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 8.65707 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 8.40679 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 3 7.5117 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 3 6.7432 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 3 7.86608 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 3 9.01996 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 3 8.53084 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 81054.8 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 93247.1 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 117881 0.4 #_orig_obs: 185490 DEPM
2022 2.5 4 123366 0.4 #_orig_obs: 75260 DEPM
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
1992  7 1  0 0 1 -1 -1 100  1.27479 33.0378 29.582 9.67217 4.69304 3.98964 3.11692 2.65373 2.29023 2.28729 2.42927 4.9731
1993  7 1  0 0 1 -1 -1 100  0.277945 21.1416 30.4311 20.2236 6.95494 3.48372 2.97633 2.33354 2.03729 2.16894 2.28996 5.681
1994  7 1  0 0 1 -1 -1 100  2.83207 23.7553 24.8575 17.8303 12.4567 4.42142 2.20447 1.86224 1.48089 1.63905 1.91402 4.74607
1995  7 1  0 0 1 -1 -1 100  3.44424 23.1647 16.3606 17.6955 13.3544 9.6659 3.50303 1.77393 1.5601 1.66025 2.20315 5.61427
1996  7 1  0 0 1 -1 -1 100  31.3123 22.2676 10.6578 7.62678 8.67918 6.7715 4.87668 1.70464 0.850924 0.930987 1.20483 3.11674
1997  7 1  0 0 1 -1 -1 100  2.67805 49.7354 14.3629 7.44628 5.6052 6.47636 4.91488 3.40628 1.16037 0.735705 0.971705 2.50688
1998  7 1  0 0 1 -1 -1 100  4.17334 22.1755 36.2794 11.0034 5.97826 4.51021 5.10633 3.79042 2.58062 1.02799 0.936145 2.43842
1999  7 1  0 0 1 -1 -1 100  17.7402 15.8755 14.2306 25.2593 7.98524 4.32243 3.21173 3.57549 2.62757 1.94038 0.949419 2.28201
2000  7 1  0 0 1 -1 -1 100  6.01664 26.4445 11.6251 11.298 21.0367 6.74356 3.67176 2.73898 3.10485 2.67104 1.55006 3.09881
2001  7 1  0 0 1 -1 -1 100  29.2467 22.6575 12.5861 5.99201 6.06628 11.2358 3.53518 1.88567 1.41239 1.82346 1.16776 2.39128
2002  7 1  0 0 1 -1 -1 100  7.32004 26.6546 18.5413 11.1779 5.59921 5.85208 11.1035 3.5721 2.00089 1.97537 1.96458 4.23831
2003  7 1  0 0 1 -1 -1 100  19.8102 17.4688 15.8805 11.9543 7.58306 3.9307 4.16694 8.00138 2.64199 1.86843 1.94177 4.75192
2004  7 1  0 0 1 -1 -1 100  5.24907 33.4168 11.6343 11.4567 9.07365 5.9628 3.14246 3.34965 6.49718 2.58948 2.19725 5.43063
2005  7 1  0 0 1 -1 -1 100  7.09396 37.6151 17.689 6.28545 6.51177 5.34305 3.60123 1.9357 2.15507 4.60606 2.14212 5.02146
2006  7 1  0 0 1 -1 -1 100  2.1426 24.8412 26.1387 13.3172 4.97855 5.34349 4.49682 3.09675 1.83256 3.02978 3.6903 7.09211
2007  7 1  0 0 1 -1 -1 100  1.07304 14.0211 19.2699 21.3173 11.4267 4.4257 4.87193 4.18524 2.9997 2.47911 3.93396 9.99637
2008  7 1  0 0 1 -1 -1 100  19.5774 22.455 9.28 10.0938 11.7456 6.52276 2.59114 2.91138 2.58421 2.32545 2.71259 7.2007
2009  7 1  0 0 1 -1 -1 100  10.8322 29.4064 14.5647 6.52279 7.46437 8.99835 5.1251 2.07891 2.43185 2.72556 2.83033 7.0195
2010  7 1  0 0 1 -1 -1 100  25.4842 23.9255 14.835 7.9518 3.74694 4.4423 5.49256 3.19329 1.36787 2.04149 2.21475 5.30435
2011  7 1  0 0 1 -1 -1 100  38.5904 18.065 12.4024 8.34509 4.70684 2.29794 2.79438 3.5263 2.12015 1.26621 1.7178 4.16742
2012  7 1  0 0 1 -1 -1 100  42.9321 28.6566 7.47554 5.56544 3.93986 2.30216 1.15273 1.43065 1.85184 1.27614 0.960684 2.45629
2013  7 1  0 0 1 -1 -1 100  10.6744 36.086 24.6002 6.96409 5.4546 4.00024 2.39726 1.22597 1.58721 2.33713 1.45942 3.21348
2014  7 1  0 0 1 -1 -1 100  9.29983 24.8347 24.5315 18.1 5.39109 4.37465 3.29049 2.01372 1.09815 1.78348 1.73266 3.54973
2015  7 1  0 0 1 -1 -1 100  17.1393 29.3991 13.3074 14.2584 11.0681 3.41527 2.84232 2.18049 1.35081 0.951685 1.21807 2.86894
2016  7 1  0 0 1 -1 -1 100  3.51998 29.3926 21.6684 10.6254 11.9771 9.63126 3.04788 2.57046 1.95011 1.37909 1.19308 3.0447
2017  7 1  0 0 1 -1 -1 100  6.65887 34.6065 17.6862 12.7696 6.58843 7.69444 6.266 1.93043 1.55832 1.30096 0.889118 2.05117
2018  7 1  0 0 1 -1 -1 100  15.1521 35.2171 17.7599 9.6552 7.32111 3.80095 4.2688 3.25551 0.954439 0.847233 0.561684 1.20598
2019  7 1  0 0 1 -1 -1 100  6.75323 29.9343 24.719 13.4999 7.68062 5.82743 2.9807 3.28989 2.47715 0.860782 0.625366 1.35158
2020  7 1  0 0 1 -1 -1 100  5.21207 29.7495 19.3752 17.3691 9.91326 5.65085 4.24997 2.14989 2.35947 1.88061 0.647679 1.44232
2021  7 1  0 0 1 -1 -1 100  8.75593 24.4181 19.4539 13.7496 12.8488 7.33113 4.13727 3.07354 1.57362 1.96606 0.989285 1.70272
2022  7 1  0 0 1 -1 -1 100  2.0787 31.3343 16.4412 14.2168 10.4607 9.77929 5.53345 3.0889 2.30287 1.4583 1.13462 2.1709
2023  7 1  0 0 1 -1 -1 100  9.42535 40.9707 18.8645 7.70227 6.80074 4.91238 4.46868 2.45222 1.33982 1.08691 0.608636 1.36789
2024  7 1  0 0 1 -1 -1 100  8.63579 29.8641 26.4106 13.1431 5.49101 4.85452 3.48194 3.13362 1.71752 1.09689 0.706282 1.46456
1992  10.5 2  0 0 1 -1 -1 10  0 3.46835 3.94029 1.05995 0.436211 0.286858 0.0875436 0.081908 0.0816374 0.103917 0.142275 0.311055
1993  10.5 2  0 0 1 -1 -1 10  0 2.92739 3.61384 1.97473 0.575999 0.221295 0.0728763 0.0619521 0.0613391 0.0815465 0.114395 0.294635
1994  10.5 2  0 0 1 -1 -1 10  0 1.96621 3.61534 2.13394 1.26436 0.344267 0.0661764 0.0606093 0.0547326 0.0761014 0.117022 0.301249
1995  10.5 2  0 0 1 -1 -1 10  0 2.11438 2.5727 2.2896 1.46538 0.810256 0.110167 0.0587624 0.056893 0.073703 0.123659 0.324503
1996  10.5 2  0 0 1 -1 -1 10  0 2.85434 2.51367 1.48002 1.42823 0.853132 0.235716 0.088848 0.0500561 0.0687658 0.116539 0.310684
1997  10.5 2  0 0 1 -1 -1 10  0 4.64328 2.3943 1.02142 0.652118 0.588133 0.175992 0.135195 0.0532625 0.0445049 0.079527 0.21226
1998  10.5 2  0 0 1 -1 -1 10  0 1.73802 5.24085 1.3084 0.605518 0.362225 0.164348 0.137476 0.109564 0.0571971 0.0747909 0.201609
1999  10.5 2  0 0 1 -1 -1 10  0 1.51565 2.50232 3.65523 0.990225 0.429114 0.12894 0.16316 0.141698 0.133382 0.0964603 0.243825
2000  10.5 2  0 0 1 -1 -1 10  0 2.41056 1.94968 1.55931 2.4704 0.626267 0.136229 0.114165 0.151694 0.165305 0.132033 0.284362
2001  10.5 2  0 0 1 -1 -1 10  0 2.73135 2.79723 1.09595 0.951167 1.41109 0.179635 0.109013 0.0975574 0.161957 0.145034 0.320002
2002  10.5 2  0 0 1 -1 -1 10  0 2.55872 3.27197 1.62328 0.68963 0.559306 0.415977 0.147507 0.0955507 0.120145 0.157367 0.360554
2003  10.5 2  0 0 1 -1 -1 10  0 1.93066 3.22939 2.0004 1.07611 0.426679 0.173033 0.35729 0.132194 0.115715 0.157665 0.400864
2004  10.5 2  0 0 1 -1 -1 10  0 3.427 2.07059 1.67775 1.12689 0.565729 0.112016 0.125998 0.26754 0.127442 0.140305 0.35874
2005  10.5 2  0 0 1 -1 -1 10  0 3.67926 3.18421 0.931044 0.818016 0.512743 0.128451 0.070407 0.0832273 0.198234 0.115118 0.279285
2006  10.5 2  0 0 1 -1 -1 10  0 2.22116 4.17528 1.75044 0.554974 0.455039 0.14233 0.0986601 0.0597261 0.107203 0.145235 0.289955
2007  10.5 2  0 0 1 -1 -1 10  0 1.63191 3.02923 2.75689 1.25325 0.370807 0.151716 0.131159 0.0944828 0.0812769 0.139685 0.359604
2008  10.5 2  0 0 1 -1 -1 10  0 2.66531 2.02776 1.81493 1.79104 0.759813 0.112183 0.126845 0.113067 0.104282 0.131753 0.353015
2009  10.5 2  0 0 1 -1 -1 10  0 3.16417 2.8813 1.06189 1.03059 0.9491 0.200919 0.0820177 0.0963371 0.109656 0.120887 0.303131
2010  10.5 2  0 0 1 -1 -1 10  0 2.98964 3.41675 1.50714 0.602287 0.545495 0.250683 0.146668 0.0631407 0.0960816 0.111453 0.27067
2011  10.5 2  0 0 1 -1 -1 10  0 2.66183 3.36602 1.86356 0.891337 0.332412 0.150235 0.190779 0.115188 0.0708927 0.103351 0.254392
2013  10.5 2  0 0 1 -1 -1 10  0 3.35264 4.20199 0.978854 0.650194 0.364261 0.0811345 0.0417595 0.0544156 0.0836456 0.0586398 0.132466
2014  10.5 2  0 0 1 -1 -1 10  0 2.17491 3.95865 2.40342 0.607086 0.376322 0.105205 0.0647987 0.0358709 0.0622863 0.0678369 0.143615
2015  10.5 2  0 0 1 -1 -1 10  0 3.00322 2.50196 2.20605 1.4523 0.342343 0.105896 0.081824 0.0524688 0.041585 0.0620047 0.150355
2016  10.5 2  0 0 1 -1 -1 10  0 2.72545 3.35092 1.3523 1.29291 0.794313 0.0934342 0.0799207 0.0637151 0.0509624 0.0542585 0.141822
2017  10.5 2  0 0 1 -1 -1 10  0 3.21532 2.97057 1.76503 0.772357 0.689124 0.211502 0.0690391 0.0614507 0.0609088 0.0541671 0.130536
2018  10.5 2  0 0 1 -1 -1 10  0 3.46095 3.21101 1.43651 0.925626 0.378755 0.169345 0.144516 0.0495175 0.0557598 0.0510688 0.116948
2021  10.5 2  0 0 1 -1 -1 10  0 2.14603 3.15131 1.83284 1.46713 0.669753 0.152753 0.128932 0.0787098 0.124957 0.0856966 0.161882
2022  10.5 2  0 0 1 -1 -1 10  0 3.37045 2.35181 1.67295 1.05573 0.790863 0.1811 0.115004 0.101882 0.0847778 0.0894748 0.185968
2023  10.5 2  0 0 1 -1 -1 10  0 3.74919 3.1753 1.06895 0.825756 0.487927 0.183342 0.116781 0.0772274 0.0824263 0.0685644 0.164529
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

