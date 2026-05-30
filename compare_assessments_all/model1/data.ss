#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Mon Apr 13 14:14:50 2026
#_echo_input_data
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
#_Catch data: yr, seas, fleet, catch, catch_se
#_catch_se:  standard error of log(catch)
#_NOTE:  catch data is ignored for survey fleets
-999 1 1 30000 0.05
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
#_CPUE_and_surveyabundance_and_index_observations
#_Units: 0=numbers; 1=biomass; 2=F; 30=spawnbio; 31=exp(recdev); 36=recdev; 32=spawnbio*recdev; 33=recruitment; 34=depletion(&see Qsetup); 35=parm_dev(&see Qsetup)
#_Errtype:  -1=normal; 0=lognormal; >0=T
#_SD_Report: 0=no sdreport; 1=enable sdreport
#_note that link functions are specified in Q_setup section of control file
#_Fleet Units Errtype SD_Report
1 1 0 0 # commercial
2 1 0 0 # IBTS
3 1 0 0 # CPUE_trawl
4 30 0 0 # DEPM
#_yr month fleet obs stderr
1992 10.5 2 28669.5 0.3 #_ IBTS
1993 10.5 2 33317 0.3 #_ IBTS
1994 10.5 2 12803.8 0.3 #_ IBTS
1995 10.5 2 17009.4 0.3 #_ IBTS
1996 10.5 2 5800 0.3 #_ IBTS
1997 10.5 2 29106.9 0.3 #_ IBTS
1998 10.5 2 9636 0.3 #_ IBTS
1999 10.5 2 7628.8 0.3 #_ IBTS
2000 10.5 2 7216.4 0.3 #_ IBTS
2001 10.5 2 10897.2 0.3 #_ IBTS
2002 10.5 2 6301 0.3 #_ IBTS
2003 10.5 2 3575.1 0.3 #_ IBTS
2004 10.5 2 14519.6 0.3 #_ IBTS
2005 10.5 2 63066.2 0.3 #_ IBTS
2006 10.5 2 19304.9 0.3 #_ IBTS
2007 10.5 2 9147.8 0.3 #_ IBTS
2008 10.5 2 13423.7 0.3 #_ IBTS
2009 10.5 2 25337.6 0.3 #_ IBTS
2010 10.5 2 20398.7 0.3 #_ IBTS
2011 10.5 2 6922.89 0.3 #_ IBTS
2013 10.5 2 72600.6 0.3 #_ IBTS
2014 10.5 2 21475.7 0.3 #_ IBTS
2015 10.5 2 23917.6 0.3 #_ IBTS
2016 10.5 2 25257.5 0.3 #_ IBTS
2017 10.5 2 144121 0.3 #_ IBTS
2018 10.5 2 40119.8 0.3 #_ IBTS
2021 10.5 2 46790.4 0.3 #_ IBTS
2022 10.5 2 28823.7 0.3 #_ IBTS
2023 10.5 2 46441.8 0.3 #_ IBTS
1992 6 3 6.74 0.14 #_ CPUE_trawl
1993 6 3 7.61 0.14 #_ CPUE_trawl
1994 6 3 7.45 0.14 #_ CPUE_trawl
1995 6 3 6.91 0.14 #_ CPUE_trawl
1996 6 3 6.99 0.14 #_ CPUE_trawl
1997 6 3 7.04 0.14 #_ CPUE_trawl
1998 6 3 6.53 0.14 #_ CPUE_trawl
1999 6 3 6.41 0.14 #_ CPUE_trawl
2000 6 3 5.74 0.14 #_ CPUE_trawl
2001 6 3 6.01 0.14 #_ CPUE_trawl
2002 6 3 6.44 0.14 #_ CPUE_trawl
2003 6 3 6.59 0.14 #_ CPUE_trawl
2004 6 3 7.05 0.14 #_ CPUE_trawl
2005 6 3 7.53 0.14 #_ CPUE_trawl
2006 6 3 7.64 0.14 #_ CPUE_trawl
2007 6 3 6.81 0.14 #_ CPUE_trawl
2008 6 3 6.96 0.14 #_ CPUE_trawl
2009 6 3 6.51 0.14 #_ CPUE_trawl
2010 6 3 6.46 0.14 #_ CPUE_trawl
2011 6 3 6.06 0.14 #_ CPUE_trawl
2012 6 3 7.31 0.14 #_ CPUE_trawl
2013 6 3 8.63 0.14 #_ CPUE_trawl
2014 6 3 8.23 0.14 #_ CPUE_trawl
2015 6 3 8.19 0.14 #_ CPUE_trawl
2016 6 3 8.16 0.14 #_ CPUE_trawl
2017 6 3 7.73 0.14 #_ CPUE_trawl
2018 6 3 7.43 0.14 #_ CPUE_trawl
2019 6 3 7.42 0.14 #_ CPUE_trawl
2020 6 3 8 0.14 #_ CPUE_trawl
2021 6 3 7.49 0.14 #_ CPUE_trawl
2022 6 3 6.28 0.14 #_ CPUE_trawl
2023 6 3 7.9 0.14 #_ CPUE_trawl
2024 6 3 7.63 0.14 #_ CPUE_trawl
2013 2.5 4 52910 0.4 #_ DEPM
2016 2.5 4 148810 0.4 #_ DEPM
2019 2.5 4 185490 0.4 #_ DEPM
2022 2.5 4 75260 0.4 #_ DEPM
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
0 # use length composition data (0/1/2) where 2 invokes new comp_control format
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
#_ParmSelect:  consecutive index for dirichlet or MV_Tweedie
#_minsamplesize: minimum sample size; set to 1 to match 3.24, minimum value is 0.001
#
#_mintailcomp addtocomp combM+F CompressBins CompError ParmSelect minsamplesize
0 1e-07 1 0 0 0 0.01 #_fleet:1_commercial
0 1e-07 1 0 0 0 0.01 #_fleet:2_IBTS
0 1e-07 1 0 0 0 0.01 #_fleet:3_CPUE_trawl
0 1e-07 1 0 0 0 0.01 #_fleet:4_DEPM
1 #_Lbin_method_for_Age_Data: 1=poplenbins; 2=datalenbins; 3=lengths
# sex codes:  0=combined; 1=use female only; 2=use male only; 3=use both as joint sexxlength distribution
# partition codes:  (0=combined; 1=discard; 2=retained
#_yr month fleet sex part ageerr Lbin_lo Lbin_hi Nsamp datavector(female-male)
 1992 7 1 0 0 1 -1 -1 100 11684 95186 145732 40736 12171 9102 5018 6864 5155 4761 13973 14354
 1993 7 1 0 0 1 -1 -1 100 6480 66211 137089 100515 35418 13367 12938 10495 6597 5552 4497 14442
 1994 7 1 0 0 1 -1 -1 100 12713 63230 86718 96253 28761 7628 4398 3433 5209 4834 6047 12264
 1995 7 1 0 0 1 -1 -1 100 7230 55380 31265 52030 28199 11010 4003 3139 2720 3352 2530 31343
 1996 7 1 0 0 1 -1 -1 100 69651 13798 14021 28125 33937 9861 6611 4501 4164 5504 3306 14243
 1997 7 1 0 0 1 -1 -1 100 5056 295329 112210 26236 17168 12886 7780 7169 3938 3867 2425 8847
 1998 7 1 0 0 1 -1 -1 100 22917 95950 320721 68438 18770 11317 9712 20627 12760 6686 6212 11323
 1999 7 1 0 0 1 -1 -1 100 51659 29795 26231 66704 42960 15700 13840 7555 4175 4790 2475 7417
 2000 7 1 0 0 1 -1 -1 100 12246 72936 23547 41618 35968 18643 17254 12118 7915 5227 3124 3557
 2001 7 1 0 0 1 -1 -1 100 105759 77364 31261 24104 23721 16794 15391 14964 9795 3310 2023 3989
 2002 7 1 0 0 1 -1 -1 100 18444 94402 84379 26482 13161 11396 10263 12501 10156 7525 3607 4433
 2003 7 1 0 0 1 -1 -1 100 40033 6830 36754 28559 21931 12790 14751 13582 10631 6492 3531 2333
 2004 7 1 0 0 1 -1 -1 100 7101 126797 58054 18243 8328 13586 11836 14878 10542 3876 5258 5318
 2005 7 1 0 0 1 -1 -1 100 21015 108070 49197 24289 17877 11334 11179 7927 9124 7445 5502 11420
 2006 7 1 0 0 1 -1 -1 100 3329 92563 92896 22665 6738 13176 11892 6029 7303 8070 8947 15322
 2007 7 1 0 0 1 -1 -1 100 2885 16419 27667 44357 20534 8187 4459 3563 5975 4748 4943 30001
 2008 7 1 0 0 1 -1 -1 100 48380 54167 31951 28058 16616 7194 4782 3660 4579 3975 4537 24990
 2009 7 1 0 0 1 -1 -1 100 22618 85415 32416 8482 9774 7162 3289 2860 2791 3579 4236 39096
 2010 7 1 0 0 1 -1 -1 100 81048 102016 33906 17496 11979 7569 3847 3942 2452 2671 2977 32284
 2011 7 1 0 0 1 -1 -1 100 85973 23285 20987 19082 15047 7199 4272 3511 2885 5250 4639 22097
 2012 7 1 0 0 1 -1 -1 100 201691 119136 30060 13964 14547 7693 5322 4373 2731 3218 4373 14562
 2013 7 1 0 0 1 -1 -1 100 35849 123495 109557 30511 17468 9670 4085 3600 3123 2763 2488 17864
 2014 7 1 0 0 1 -1 -1 100 22723 51727 89258 37772 18645 5573 2493 2899 1886 2137 2533 17588
 2015 7 1 0 0 1 -1 -1 100 66497 92922 49067 50211 45753 16675 10529 5163 4253 4730 5149 13182
 2016 7 1 0 0 1 -1 -1 100 15223 116079 122297 49145 28523 31170 14561 15087 11210 5823 7138 20703
 2017 7 1 0 0 1 -1 -1 100 25212 192125 75227 48553 31124 12862 7701 9156 10323 4694 4846 19138
 2018 7 1 0 0 1 -1 -1 100 71977 182113 69396 52508 26314 12485 11555 6753 6050 3463 2517 4554
 2019 7 1 0 0 1 -1 -1 100 27706 146270 116225 48796 20638 25280 11293 9325 7943 4022 5208 4361
 2020 7 1 0 0 1 -1 -1 100 18471 143836 57686 58352 24715 18078 8181 8553 5985 7025 3035 9365
 2021 7 1 0 0 1 -1 -1 100 26901 60128 48825 46934 39919 17747 9263 6191 5077 10801 7100 8451
 2022 7 1 0 0 1 -1 -1 100 7119 68831 44548 37500 28994 24289 13128 9842 6773 3021 1683 1958
 2023 7 1 0 0 1 -1 -1 100 32391 147569 65498 26707 12271 5978 8691 6844 4267 6628 4338 4025
 2024 7 1 0 0 1 -1 -1 100 20637 73106 53852 42973 14036 5710 5817 3259 3601 4543 5580 4831
 1992 10.5 2 0 0 1 -1 -1 10 0 488.16 145.83 26.84 13.21 5.89 4.05 4.39 2.44 2.29 4.02 3.42
 1993 10.5 2 0 0 1 -1 -1 10 0 184.25 213.34 148.82 32.63 1.99 2.14 3.2 3.07 4.3 2.63 7.27
 1994 10.5 2 0 0 1 -1 -1 10 0 8.01 63.04 36.14 15.2 4.17 2.02 1.72 0.9 0.78 0.93 8.7
 1995 10.5 2 0 0 1 -1 -1 10 0 61.24 89.7 49.7 23.86 6.51 1.42 1.24 0.62 0.27 0.41 6.23
 1996 10.5 2 0 0 1 -1 -1 10 0 6.29 8.73 13.47 14.03 3.65 1.73 0.65 0.4 0.77 0.19 2.8
 1997 10.5 2 0 0 1 -1 -1 10 0 97.43 68.96 20.4 45.02 55.43 15 11.2 4.82 5.77 2.05 1.71
 1998 10.5 2 0 0 1 -1 -1 10 0 33.22 161.72 17.36 2.21 1.44 0.98 1.19 0.28 0.09 0.05 0.14
 1999 10.5 2 0 0 1 -1 -1 10 0 20.18 31.79 34.79 2.85 0.96 0.58 0.23 0.22 0.69 0.87 3.03
 2000 10.5 2 0 0 1 -1 -1 10 0 13.69 17.11 19.77 11.92 6.57 4.07 2.09 1.7 1.02 0.3 0.85
 2001 10.5 2 0 0 1 -1 -1 10 0 1.84 8.76 3.87 6.89 13.8 12.33 11.86 7.81 3.67 2.09 1.58
 2002 10.5 2 0 0 1 -1 -1 10 0 1.51 11.4 10 5.5 2.76 1.15 1.1 2.58 2.31 3.1 6.57
 2003 10.5 2 0 0 1 -1 -1 10 0 9.09 8.23 10.16 8.8 3.26 2.35 1.26 0.71 0.6 0.36 0.48
 2004 10.5 2 0 0 1 -1 -1 10 0 37.42 112.43 42.35 8.13 4.24 1.86 3.83 5.15 0.97 0.4 0.18
 2005 10.5 2 0 0 1 -1 -1 10 0 1188.57 162.24 45.2 21.82 10.5 13.79 14.49 11.79 6.72 4.1 11.26
 2006 10.5 2 0 0 1 -1 -1 10 0 84.6 181.81 46.63 3.4 10.36 7.39 6.65 2.71 1.41 0.49 0.3
 2007 10.5 2 0 0 1 -1 -1 10 0 1.98 22.59 31.52 25.08 9.22 2.74 1.57 0.57 0.65 1.42 2.88
 2008 10.5 2 0 0 1 -1 -1 10 0 28.24 39.69 20.64 26.75 17.34 2.22 0.81 1.3 1.9 1.42 4.98
 2009 10.5 2 0 0 1 -1 -1 10 0 79.5 147.03 52.39 44.7 11.61 2.82 1.69 1.38 0.91 0.72 4.63
 2010 10.5 2 0 0 1 -1 -1 10 0 36.81 32.82 25.64 38.27 14.12 5.23 6.97 4.68 4.58 1.76 11.58
 2011 10.5 2 0 0 1 -1 -1 10 0 33.09 24.54 16.23 4.71 1.2 0.42 0.55 0.36 0.68 0.81 1.59
 2013 10.5 2 0 0 1 -1 -1 10 0 363.78 820.02 105.41 18.92 3.02 2.47 2.73 2.17 2.23 1.45 2.87
 2014 10.5 2 0 0 1 -1 -1 10 0 40.83 25.38 77.7 33.62 7.83 2.07 1.73 1.15 1.44 2.36 10.48
 2015 10.5 2 0 0 1 -1 -1 10 0 160.33 112.58 48.47 40.85 5.51 2.37 1.18 0.89 0.95 0.85 2.59
 2016 10.5 2 0 0 1 -1 -1 10 0 19.93 43.09 79.99 57.59 18.56 8.82 8.14 2.99 1.57 1.65 8.56
 2017 10.5 2 0 0 1 -1 -1 10 0 467.09 755.92 347.1 225.72 41.3 21.14 13.87 19.93 2.48 2.45 3.66
 2018 10.5 2 0 0 1 -1 -1 10 0 192.65 177.33 96.65 12.54 14.17 19.87 9.43 10.03 3.46 0.34 0.14
 2021 10.5 2 0 0 1 -1 -1 10 0 276.6 92.48 120.18 79 59.01 30.43 5.37 4.43 4.29 5.18 1.63
 2022 10.5 2 0 0 1 -1 -1 10 0 102.09 70.56 42.53 56.44 34.8 12.93 2.27 0.4 1.15 0.72 2.35
 2023 10.5 2 0 0 1 -1 -1 10 0 364.85 224.77 68.24 27.53 8.06 14.68 6.45 2.1 1.13 0.42 0.34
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
0 # do tags (0/1/2); where 2 allows entry of TG_min_recap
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

