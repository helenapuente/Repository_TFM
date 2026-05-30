#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Mon Apr 13 14:14:42 2026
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
-999 1 1 30666.4 0.05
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
1992 10.5 2 19672.5 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 21124.7 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 24081.8 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 21474.6 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 23131.5 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 22070.5 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 20297 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 21824.7 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 18698.2 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 17159.5 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 13702.3 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 13148.9 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 14917.6 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 14531.9 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 14619.6 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 14671.8 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 14458 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 13646 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 14144.5 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 16169.4 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 21305.4 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 24002 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 22470.5 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 21334.6 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 22744.5 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 25099.2 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 2 20766 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 2 24835 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 2 28478.4 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 6.33528 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.45117 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.2689 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 6.95821 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.17045 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.62441 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.55931 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.80091 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.15725 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 5.94894 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.35884 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.43321 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.19279 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.2181 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.19954 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.2517 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.65841 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.47397 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.84874 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 8.01732 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.65363 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.14364 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.37283 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.37158 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.52013 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 8.01226 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 8.58924 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 8.34155 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 3 7.44597 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 3 6.67662 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 3 7.79568 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 3 8.81001 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 3 8.30356 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 81513.8 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 93457.6 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 117766 0.4 #_orig_obs: 185490 DEPM
2022 2.5 4 122515 0.4 #_orig_obs: 75260 DEPM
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
1992  7 1  0 0 1 -1 -1 100  1.30748 33.1741 28.5658 9.47353 4.67534 3.97565 3.11374 2.60646 2.15111 2.10888 2.58724 6.2606
1993  7 1  0 0 1 -1 -1 100  0.269576 21.1883 29.6708 20.0692 6.99309 3.49206 2.96292 2.31176 1.96842 2.0573 2.52051 6.49603
1994  7 1  0 0 1 -1 -1 100  3.027 23.6326 24.3805 17.9122 12.6705 4.41398 2.16571 1.80231 1.41184 1.53175 1.97497 5.07656
1995  7 1  0 0 1 -1 -1 100  3.40893 23.0284 16.2198 17.6902 13.6717 9.86267 3.46578 1.71174 1.46736 1.54202 2.19687 5.7344
1996  7 1  0 0 1 -1 -1 100  31.3336 22.2863 10.646 7.70059 8.77851 6.75784 4.74688 1.6196 0.794571 0.869411 1.22649 3.24016
1997  7 1  0 0 1 -1 -1 100  2.63 49.8337 14.311 7.40537 5.56866 6.32123 4.79436 3.30724 1.12239 0.733199 1.08975 2.88303
1998  7 1  0 0 1 -1 -1 100  4.21696 21.9628 36.3335 11.0483 5.89647 4.40804 4.93935 3.68922 2.51599 1.02628 1.07907 2.88405
1999  7 1  0 0 1 -1 -1 100  17.7356 15.655 14.208 25.4412 7.92204 4.20968 3.11341 3.44378 2.55552 1.91628 1.08594 2.7135
2000  7 1  0 0 1 -1 -1 100  5.99647 26.1994 11.4845 11.3012 21.0393 6.66465 3.57712 2.66593 3.01434 2.65386 1.73093 3.67225
2001  7 1  0 0 1 -1 -1 100  29.3276 22.556 12.5652 5.97121 6.03027 11.116 3.461 1.82173 1.36505 1.77832 1.27072 2.73697
2002  7 1  0 0 1 -1 -1 100  7.3211 26.533 18.4313 11.1431 5.56314 5.80269 10.971 3.49572 1.93407 1.93704 2.11193 4.75595
2003  7 1  0 0 1 -1 -1 100  19.7755 17.2963 15.8096 11.8837 7.55954 3.88459 4.11543 7.88422 2.58127 1.83417 2.09924 5.27648
2004  7 1  0 0 1 -1 -1 100  5.10726 33.5006 11.4858 11.373 8.99419 5.92352 3.07617 3.282 6.35988 2.54466 2.36291 5.99
2005  7 1  0 0 1 -1 -1 100  7.07868 37.594 17.5702 6.19476 6.45329 5.28733 3.56777 1.88797 2.10324 4.51003 2.27397 5.4787
2006  7 1  0 0 1 -1 -1 100  2.04644 24.7151 26.0645 13.1898 4.89264 5.28032 4.43717 3.06349 1.79045 2.99485 3.84864 7.67656
2007  7 1  0 0 1 -1 -1 100  1.079 14.0108 18.9264 21.1136 11.2411 4.32003 4.78189 4.10192 2.95053 2.46863 4.18898 10.817
2008  7 1  0 0 1 -1 -1 100  19.5659 22.1305 9.04081 10.0051 11.7407 6.47602 2.55258 2.88391 2.55671 2.31945 2.90632 7.822
2009  7 1  0 0 1 -1 -1 100  10.7987 29.0635 14.3829 6.36789 7.41417 9.01331 5.09895 2.05224 2.41444 2.72371 3.02446 7.64575
2010  7 1  0 0 1 -1 -1 100  25.4271 23.7119 14.7342 7.88934 3.67508 4.43305 5.52738 3.1918 1.35667 2.03881 2.32836 5.6863
2011  7 1  0 0 1 -1 -1 100  38.5955 17.868 12.3334 8.31656 4.68568 2.26148 2.79796 3.56058 2.12582 1.26043 1.78813 4.40649
2012  7 1  0 0 1 -1 -1 100  42.9741 28.6575 7.4025 5.54094 3.93096 2.29447 1.13576 1.43412 1.86376 1.25783 0.978361 2.52977
2013  7 1  0 0 1 -1 -1 100  10.67 35.9969 24.6659 6.91424 5.44491 4.00173 2.39555 1.21108 1.58613 2.32389 1.48028 3.30934
2014  7 1  0 0 1 -1 -1 100  9.29856 24.6407 24.5444 18.2039 5.36888 4.38023 3.30177 2.01836 1.0799 1.76837 1.75444 3.64044
2015  7 1  0 0 1 -1 -1 100  17.1724 29.2759 13.2402 14.2953 11.1545 3.40819 2.85178 2.18459 1.33803 0.930736 1.22847 2.91985
2016  7 1  0 0 1 -1 -1 100  3.51363 29.4578 21.5589 10.5636 11.9989 9.69909 3.0392 2.5628 1.93416 1.36007 1.20631 3.10548
2017  7 1  0 0 1 -1 -1 100  6.54057 34.555 17.5829 12.8296 6.61434 7.78408 6.3343 1.92014 1.54937 1.29136 0.900873 2.09747
2018  7 1  0 0 1 -1 -1 100  15.1732 35.1347 17.703 9.63526 7.37174 3.80864 4.29235 3.27859 0.948234 0.844939 0.571224 1.23815
2019  7 1  0 0 1 -1 -1 100  6.72379 29.7506 24.7519 13.5075 7.68039 5.87237 2.99314 3.31924 2.50581 0.862144 0.63944 1.39367
2020  7 1  0 0 1 -1 -1 100  5.11869 29.5769 19.3357 17.4605 9.9418 5.66035 4.29267 2.16492 2.38803 1.90887 0.663215 1.48837
2021  7 1  0 0 1 -1 -1 100  8.79902 24.1315 19.4003 13.7679 12.9372 7.35948 4.14916 3.10844 1.58707 1.99439 1.0127 1.75287
2022  7 1  0 0 1 -1 -1 100  2.12653 31.4645 16.2084 14.1485 10.4372 9.81117 5.53764 3.08947 2.32369 1.47058 1.15719 2.22507
2023  7 1  0 0 1 -1 -1 100  9.43796 40.599 18.5961 7.7739 6.9192 5.01142 4.58608 2.51143 1.37206 1.12376 0.635175 1.4339
2024  7 1  0 0 1 -1 -1 100  8.68146 29.2069 26.4089 13.0634 5.58812 4.98521 3.58892 3.25243 1.78092 1.14112 0.746935 1.55563
1992  10.5 2  0 0 1 -1 -1 10  0 3.40018 3.915 1.06203 0.446271 0.26548 0.0826459 0.0776032 0.0754274 0.0980338 0.163306 0.414012
1993  10.5 2  0 0 1 -1 -1 10  0 2.85221 3.5907 1.98561 0.588293 0.204627 0.0687203 0.0598937 0.0597144 0.0821327 0.138473 0.369627
1994  10.5 2  0 0 1 -1 -1 10  0 1.9247 3.55752 2.13829 1.29179 0.31688 0.062195 0.0584217 0.0542578 0.0789406 0.140997 0.376014
1995  10.5 2  0 0 1 -1 -1 10  0 2.08029 2.55104 2.2761 1.49405 0.746469 0.103206 0.05659 0.056505 0.0785007 0.150802 0.406441
1996  10.5 2  0 0 1 -1 -1 10  0 2.84684 2.49561 1.47666 1.43925 0.781506 0.219904 0.0847711 0.0493817 0.0732019 0.142978 0.389894
1997  10.5 2  0 0 1 -1 -1 10  0 4.65031 2.39738 1.01492 0.656375 0.53002 0.162445 0.127715 0.0516454 0.0469353 0.0970503 0.265196
1998  10.5 2  0 0 1 -1 -1 10  0 1.72875 5.25176 1.30698 0.60567 0.325537 0.149041 0.128315 0.104845 0.0584902 0.0906326 0.249974
1999  10.5 2  0 0 1 -1 -1 10  0 1.49992 2.50061 3.66884 0.999154 0.384285 0.116848 0.149864 0.134174 0.132239 0.114489 0.29958
2000  10.5 2  0 0 1 -1 -1 10  0 2.40721 1.93953 1.56155 2.50471 0.56564 0.122958 0.104726 0.141365 0.161888 0.149644 0.340786
2001  10.5 2  0 0 1 -1 -1 10  0 2.76146 2.82844 1.10062 0.969567 1.29024 0.164737 0.100335 0.0915372 0.157477 0.161651 0.373932
2002  10.5 2  0 0 1 -1 -1 10  0 2.58537 3.2923 1.62852 0.692186 0.504951 0.379348 0.135522 0.0883605 0.116101 0.170503 0.406835
2003  10.5 2  0 0 1 -1 -1 10  0 1.94341 3.25983 2.00463 1.08288 0.380315 0.156216 0.327299 0.12224 0.110799 0.169762 0.442618
2004  10.5 2  0 0 1 -1 -1 10  0 3.47914 2.07982 1.68473 1.13141 0.504716 0.0996645 0.114078 0.246104 0.120863 0.149057 0.390422
2005  10.5 2  0 0 1 -1 -1 10  0 3.74186 3.20783 0.925275 0.818513 0.453917 0.113656 0.0624349 0.0753108 0.184002 0.119397 0.2978
2006  10.5 2  0 0 1 -1 -1 10  0 2.24124 4.23655 1.7539 0.552479 0.403581 0.125608 0.087343 0.0532807 0.0993886 0.145063 0.301567
2007  10.5 2  0 0 1 -1 -1 10  0 1.62803 3.06443 2.79617 1.26417 0.328835 0.134811 0.116377 0.0842148 0.075024 0.14035 0.367592
2008  10.5 2  0 0 1 -1 -1 10  0 2.70867 2.03169 1.83943 1.83293 0.684307 0.0998974 0.113579 0.101179 0.0956065 0.132493 0.360219
2009  10.5 2  0 0 1 -1 -1 10  0 3.22923 2.92942 1.06111 1.04915 0.8633 0.180883 0.0732658 0.0865938 0.100025 0.119993 0.30703
2010  10.5 2  0 0 1 -1 -1 10  0 3.03757 3.46959 1.51993 0.601252 0.4909 0.226697 0.131738 0.0563306 0.0873744 0.108782 0.269827
2011  10.5 2  0 0 1 -1 -1 10  0 2.68953 3.41023 1.88114 0.899951 0.293976 0.134703 0.172498 0.103481 0.0643428 0.0999117 0.250234
2013  10.5 2  0 0 1 -1 -1 10  0 3.38314 4.25075 0.974823 0.651881 0.324278 0.071897 0.0365834 0.0485377 0.0756106 0.0553091 0.127185
2014  10.5 2  0 0 1 -1 -1 10  0 2.18743 4.00119 2.42774 0.608014 0.335751 0.0937345 0.0576719 0.031642 0.0563299 0.0636509 0.136843
2015  10.5 2  0 0 1 -1 -1 10  0 3.03104 2.51636 2.22283 1.47289 0.304609 0.0944014 0.0731182 0.0468872 0.0373262 0.0581283 0.14241
2016  10.5 2  0 0 1 -1 -1 10  0 2.74849 3.40427 1.36482 1.31662 0.720421 0.0836164 0.0719485 0.0575389 0.046287 0.051139 0.134849
2017  10.5 2  0 0 1 -1 -1 10  0 3.25501 3.00215 1.79226 0.7847 0.625099 0.192263 0.0621668 0.0556947 0.0556144 0.0510001 0.124052
2018  10.5 2  0 0 1 -1 -1 10  0 3.50205 3.23787 1.44177 0.940198 0.340681 0.15297 0.131301 0.0445838 0.050711 0.0476792 0.110186
2021  10.5 2  0 0 1 -1 -1 10  0 2.1636 3.1987 1.85723 1.49967 0.60625 0.137982 0.117731 0.0718655 0.115106 0.0799476 0.151918
2022  10.5 2  0 0 1 -1 -1 10  0 3.36808 2.39968 1.71329 1.08714 0.726988 0.165798 0.105431 0.0944228 0.0787824 0.0843052 0.176087
2023  10.5 2  0 0 1 -1 -1 10  0 3.7863 3.17946 1.09015 0.851333 0.447594 0.168856 0.107493 0.0711971 0.0768926 0.0647425 0.155981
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

