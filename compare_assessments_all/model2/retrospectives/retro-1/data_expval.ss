#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Wed May 21 17:07:03 2025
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
-999 1 1 29921.8 0.05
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
1992 10.5 2 17903.6 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 19540.4 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 22570.7 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 20453.4 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 22467.7 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 21524.5 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 19818.8 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 21471.9 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 18569 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 17393.3 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 13839.1 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 13308.1 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 15203.2 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 14816 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 14818.6 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 14850.5 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 14699.2 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 13938.7 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 14370 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 16327.5 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 21364.9 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 24022 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 22471.4 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 21498.7 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 23042.1 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 25624.9 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 2 22029.6 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 2 26166.5 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 2 30477 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 5.80256 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.09452 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.14554 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 6.98401 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.34888 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.64256 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.57994 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.86354 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.19659 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 6.07402 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.42785 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.48894 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.24658 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.2569 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.16101 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.15773 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.5739 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.35272 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.76043 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 7.96691 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.65537 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.14296 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.37256 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.37904 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.50926 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 8.05287 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 8.73146 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 8.53356 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 3 7.70594 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 3 6.9391 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 3 8.05338 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 3 9.39754 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 -3 8.80522 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 80685.7 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 92629.1 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 117633 0.4 #_orig_obs: 185490 DEPM
2022 2.5 4 125021 0.4 #_orig_obs: 75260 DEPM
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
1992  7 1  0 0 1 -1 -1 100  1.22746 33.341 29.4705 9.63646 4.67606 3.97449 3.10451 2.64224 2.27844 2.27268 2.41526 4.96085
1993  7 1  0 0 1 -1 -1 100  0.25536 21.2569 30.3117 20.2367 6.96012 3.48576 2.97745 2.3341 2.03711 2.1678 2.29115 5.68579
1994  7 1  0 0 1 -1 -1 100  2.89173 23.9212 24.7727 17.7378 12.4495 4.41748 2.20086 1.85821 1.47693 1.63348 1.90791 4.73216
1995  7 1  0 0 1 -1 -1 100  3.41557 23.2773 16.2954 17.6788 13.3182 9.68429 3.50843 1.77571 1.56112 1.66087 2.20479 5.61952
1996  7 1  0 0 1 -1 -1 100  31.3399 22.2679 10.615 7.61061 8.68729 6.76408 4.8905 1.70857 0.852454 0.932458 1.20738 3.12386
1997  7 1  0 0 1 -1 -1 100  2.58669 49.848 14.3653 7.41804 5.59431 6.47992 4.90613 3.41412 1.16259 0.736961 0.974171 2.5138
1998  7 1  0 0 1 -1 -1 100  4.1638 22.194 36.2552 11.0194 5.96165 4.50367 5.11182 3.7857 2.5879 1.03055 0.939235 2.44703
1999  7 1  0 0 1 -1 -1 100  17.7652 15.8688 14.2434 25.2283 7.99011 4.30649 3.20497 3.57786 2.62391 1.94602 0.953137 2.29176
2000  7 1  0 0 1 -1 -1 100  5.96218 26.4608 11.6311 11.3193 21.0279 6.75245 3.66077 2.73508 3.10902 2.67098 1.5567 3.11363
2001  7 1  0 0 1 -1 -1 100  29.2997 22.641 12.5619 5.98816 6.06988 11.2168 3.53627 1.87861 1.40973 1.82527 1.17086 2.40181
2002  7 1  0 0 1 -1 -1 100  7.30917 26.6249 18.553 11.1716 5.60322 5.86299 11.098 3.57719 1.99574 1.97544 1.97174 4.25693
2003  7 1  0 0 1 -1 -1 100  19.823 17.4569 15.8574 11.9568 7.57558 3.93168 4.17318 7.99545 2.64531 1.86519 1.94784 4.77168
2004  7 1  0 0 1 -1 -1 100  5.10147 33.5421 11.6308 11.4452 9.07959 5.9596 3.14438 3.35579 6.4943 2.59298 2.20283 5.45096
2005  7 1  0 0 1 -1 -1 100  7.09634 37.6177 17.6422 6.28682 6.50865 5.34937 3.60119 1.93794 2.16026 4.60831 2.14974 5.04152
2006  7 1  0 0 1 -1 -1 100  2.06793 24.8957 26.1509 13.28 4.97892 5.34016 4.50149 3.09628 1.83457 3.036 3.6995 7.11863
2007  7 1  0 0 1 -1 -1 100  1.04653 14.1876 19.1968 21.2966 11.3784 4.41969 4.86193 4.18359 2.99517 2.47984 3.94028 10.0135
2008  7 1  0 0 1 -1 -1 100  19.6061 22.4276 9.23772 10.0787 11.7615 6.51033 2.59364 2.91217 2.58923 2.32869 2.72328 7.23103
2009  7 1  0 0 1 -1 -1 100  10.8312 29.3529 14.562 6.50021 7.46142 9.02044 5.12095 2.0832 2.43525 2.73415 2.84306 7.0552
2010  7 1  0 0 1 -1 -1 100  25.5108 23.879 14.8119 7.95083 3.7342 4.44083 5.5064 3.19091 1.37087 2.04612 2.22563 5.33243
2011  7 1  0 0 1 -1 -1 100  38.5913 18.0275 12.3898 8.33993 4.71068 2.29227 2.79606 3.53849 2.12069 1.27102 1.7278 4.1945
2012  7 1  0 0 1 -1 -1 100  42.9779 28.5918 7.46154 5.56108 3.93835 2.30457 1.15016 1.43185 1.85871 1.27927 0.968205 2.47664
2013  7 1  0 0 1 -1 -1 100  10.6696 36.039 24.5792 6.96085 5.45802 4.00436 2.40317 1.22497 1.59123 2.35274 1.4717 3.24512
2014  7 1  0 0 1 -1 -1 100  9.29518 24.8151 24.498 18.0839 5.38841 4.37725 3.29376 2.01863 1.09862 1.79428 1.75001 3.58692
2015  7 1  0 0 1 -1 -1 100  17.1686 29.3067 13.3114 14.2452 11.0632 3.41508 2.84527 2.1845 1.35841 0.958065 1.23404 2.90955
2016  7 1  0 0 1 -1 -1 100  3.49667 29.5615 21.5479 10.6035 11.9378 9.60427 3.04054 2.57092 1.95617 1.38925 1.20719 3.08432
2017  7 1  0 0 1 -1 -1 100  6.56479 35.029 17.5321 12.6503 6.54986 7.64011 6.2414 1.93001 1.56479 1.31205 0.90222 2.08332
2018  7 1  0 0 1 -1 -1 100  15.1319 35.8549 17.6855 9.43672 7.15725 3.74047 4.20871 3.22024 0.947218 0.844571 0.562741 1.20972
2019  7 1  0 0 1 -1 -1 100  6.72094 30.3173 25.02 13.3649 7.47432 5.68359 2.92514 3.23326 2.44172 0.851667 0.621843 1.34535
2020  7 1  0 0 1 -1 -1 100  5.12011 30.5187 19.4025 17.3831 9.72178 5.45547 4.11162 2.09249 2.29966 1.8388 0.636588 1.4191
2021  7 1  0 0 1 -1 -1 100  8.77356 24.2148 20.0007 13.8035 12.9134 7.22269 4.00804 2.98028 1.5334 1.91687 0.966972 1.66579
2022  7 1  0 0 1 -1 -1 100  2.55401 29.9627 16.5396 14.8278 10.6634 9.97286 5.52293 3.02666 2.25495 1.43209 1.11315 2.12988
2023  7 1  0 0 1 -1 -1 100  9.40363 44.1785 16.4772 7.44387 6.82003 4.81364 4.37786 2.34968 1.25947 1.02053 0.571693 1.28395
2024  7 1  0 0 1 -1 -1 100  10.668 26.1091 29.3644 11.8295 5.47181 5.01943 3.5175 3.1644 1.69559 1.06213 0.682746 1.41542
1992  10.5 2  0 0 1 -1 -1 10  0 3.45616 3.95394 1.06012 0.436188 0.286067 0.0872899 0.0816875 0.0813924 0.103558 0.142057 0.311534
1993  10.5 2  0 0 1 -1 -1 10  0 2.92509 3.61372 1.97708 0.576576 0.220875 0.0727241 0.0618474 0.0612496 0.0814561 0.114466 0.294921
1994  10.5 2  0 0 1 -1 -1 10  0 1.96043 3.62457 2.12835 1.26652 0.343868 0.0660751 0.060539 0.0546928 0.076086 0.117159 0.301709
1995  10.5 2  0 0 1 -1 -1 10  0 2.10796 2.5762 2.29194 1.46386 0.810726 0.110192 0.0587873 0.0569418 0.0738251 0.124025 0.325548
1996  10.5 2  0 0 1 -1 -1 10  0 2.85738 2.51311 1.47747 1.42972 0.849966 0.235812 0.0889017 0.0500995 0.0688844 0.116909 0.311742
1997  10.5 2  0 0 1 -1 -1 10  0 4.63935 2.40359 1.01787 0.650898 0.587089 0.175284 0.13528 0.0533083 0.0445764 0.0797771 0.212981
1998  10.5 2  0 0 1 -1 -1 10  0 1.73868 5.24581 1.30797 0.602771 0.360208 0.163863 0.136837 0.109567 0.0572308 0.074959 0.202114
1999  10.5 2  0 0 1 -1 -1 10  0 1.51533 2.51192 3.64906 0.99039 0.426234 0.128263 0.162817 0.14117 0.133522 0.0967212 0.244571
2000  10.5 2  0 0 1 -1 -1 10  0 2.40844 1.95563 1.5609 2.467 0.624889 0.135333 0.113642 0.151489 0.164979 0.132397 0.2853
2001  10.5 2  0 0 1 -1 -1 10  0 2.73242 2.80248 1.09569 0.951973 1.40511 0.17917 0.10831 0.0971303 0.161753 0.145171 0.320804
2002  10.5 2  0 0 1 -1 -1 10  0 2.55544 3.28197 1.62079 0.689257 0.558108 0.414005 0.147129 0.0949585 0.119781 0.157484 0.361081
2003  10.5 2  0 0 1 -1 -1 10  0 1.93022 3.23504 2.00042 1.07454 0.425323 0.172636 0.355726 0.131899 0.115175 0.157706 0.401329
2004  10.5 2  0 0 1 -1 -1 10  0 3.42118 2.07833 1.67714 1.12803 0.563936 0.111746 0.125872 0.266716 0.127313 0.140392 0.359347
2005  10.5 2  0 0 1 -1 -1 10  0 3.68238 3.18506 0.930804 0.817004 0.511424 0.127901 0.070197 0.0830968 0.197593 0.115125 0.279418
2006  10.5 2  0 0 1 -1 -1 10  0 2.21664 4.1895 1.74474 0.554603 0.453057 0.141872 0.0982254 0.0595386 0.106973 0.145007 0.289844
2007  10.5 2  0 0 1 -1 -1 10  0 1.62621 3.03529 2.76089 1.25062 0.369985 0.151195 0.130926 0.0942099 0.0811943 0.139726 0.359749
2008  10.5 2  0 0 1 -1 -1 10  0 2.66643 2.02737 1.814 1.79471 0.756619 0.111974 0.126521 0.112967 0.104129 0.131871 0.353417
2009  10.5 2  0 0 1 -1 -1 10  0 3.16126 2.89051 1.05819 1.02986 0.94829 0.199989 0.0818731 0.0961031 0.109576 0.120935 0.303412
2010  10.5 2  0 0 1 -1 -1 10  0 2.98679 3.42401 1.50738 0.600238 0.543679 0.25043 0.146043 0.0630553 0.0959396 0.11152 0.270912
2011  10.5 2  0 0 1 -1 -1 10  0 2.65785 3.37366 1.8622 0.891712 0.330469 0.149738 0.19069 0.114766 0.0708444 0.103406 0.25466
2013  10.5 2  0 0 1 -1 -1 10  0 3.34807 4.20951 0.977665 0.64993 0.363169 0.080965 0.0415358 0.0542898 0.0836529 0.0586307 0.132576
2014  10.5 2  0 0 1 -1 -1 10  0 2.17501 3.96462 2.40003 0.606297 0.375117 0.104856 0.0646762 0.0356957 0.062195 0.067855 0.143647
2015  10.5 2  0 0 1 -1 -1 10  0 2.99665 2.51199 2.20469 1.45169 0.341308 0.105636 0.0816537 0.0524256 0.0414637 0.0620246 0.150474
2016  10.5 2  0 0 1 -1 -1 10  0 2.7235 3.35454 1.35392 1.29251 0.792071 0.0931586 0.0797593 0.0635926 0.0509055 0.0542232 0.141824
2017  10.5 2  0 0 1 -1 -1 10  0 3.25494 2.95924 1.75122 0.768794 0.683056 0.209582 0.0684203 0.0609413 0.0604103 0.0537789 0.129614
2018  10.5 2  0 0 1 -1 -1 10  0 3.53156 3.21328 1.40611 0.905148 0.370483 0.165321 0.141079 0.0483349 0.0544575 0.0499057 0.114318
2021  10.5 2  0 0 1 -1 -1 10  0 2.11951 3.23554 1.83131 1.46438 0.65159 0.145658 0.122722 0.0750704 0.118878 0.0814638 0.153877
2022  10.5 2  0 0 1 -1 -1 10  0 3.13087 2.42147 1.77984 1.09636 0.818078 0.183004 0.113933 0.100722 0.0838961 0.0883237 0.183511
2023  10.5 2  0 0 1 -1 -1 10  0 4.12292 2.8334 1.05152 0.841863 0.484155 0.181614 0.113033 0.0732587 0.0780086 0.0648128 0.155406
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

