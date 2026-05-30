#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Wed May 21 17:07:40 2025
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
-999 1 1 29816.4 0.05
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
1992 10.5 2 16989 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 18614.8 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 21534.2 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 19489 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 21306 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 20381 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 18961.4 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 20535.5 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 17647.7 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 16574.9 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 13230.6 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 12742.9 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 14467.8 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 14054 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 14153.1 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 14150.8 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 13912.2 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 13243.5 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 13655.8 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 15469.3 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 20060.8 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 22687.8 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 21199 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 20428.3 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 22213.3 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 25189.4 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 -2 24693 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 -2 28822.1 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 -2 30130.7 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 5.82943 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.12108 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.1878 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 7.02193 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.38839 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.67065 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.59626 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.88611 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.21569 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 6.08621 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.43498 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.49976 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.25867 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.26923 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.1866 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.2053 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.6174 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.40054 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.80258 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 8.00121 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.66294 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.13726 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.37379 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.40817 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.5789 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 8.22441 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 9.09821 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 9.0537 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 3 8.76133 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 -3 8.07151 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 -3 9.90382 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 -3 10.3923 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 -3 9.84666 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 94955.1 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 108895 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 141242 0.4 #_orig_obs: 185490 DEPM
2022 2.5 -4 161557 0.4 #_orig_obs: 75260 DEPM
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
1992  7 1  0 0 1 -1 -1 100  1.16194 33.7215 29.3911 9.60759 4.65532 3.95347 3.0832 2.62761 2.2752 2.28547 2.41831 4.81936
1993  7 1  0 0 1 -1 -1 100  0.227429 21.396 30.245 20.2877 6.97573 3.48783 2.97627 2.32919 2.03487 2.16526 2.26504 5.60963
1994  7 1  0 0 1 -1 -1 100  2.98201 24.119 24.7258 17.6583 12.4528 4.41499 2.19405 1.84934 1.46623 1.6198 1.87623 4.64148
1995  7 1  0 0 1 -1 -1 100  3.37894 23.4097 16.2553 17.7104 13.3074 9.72268 3.51818 1.77589 1.55814 1.65082 2.17602 5.53644
1996  7 1  0 0 1 -1 -1 100  31.344 22.3022 10.5763 7.61413 8.72835 6.7731 4.91066 1.71189 0.851073 0.926558 1.18921 3.07248
1997  7 1  0 0 1 -1 -1 100  2.47389 49.9285 14.4154 7.40607 5.60703 6.50915 4.90568 3.4233 1.16297 0.73305 0.960445 2.47444
1998  7 1  0 0 1 -1 -1 100  4.14481 22.2055 36.2224 11.0861 5.96046 4.51137 5.13152 3.7822 2.59185 1.02762 0.926397 2.40977
1999  7 1  0 0 1 -1 -1 100  17.7818 15.8617 14.2668 25.2147 8.02764 4.29591 3.204 3.58501 2.61677 1.94383 0.942079 2.25967
2000  7 1  0 0 1 -1 -1 100  5.89929 26.4552 11.6522 11.3641 21.0424 6.78918 3.65437 2.7359 3.11633 2.66383 1.54594 3.08126
2001  7 1  0 0 1 -1 -1 100  29.3484 22.6087 12.5623 6.00572 6.08861 11.1999 3.54767 1.87105 1.40657 1.82251 1.16088 2.37768
2002  7 1  0 0 1 -1 -1 100  7.29246 26.5819 18.5686 11.1974 5.63256 5.89086 11.0973 3.59284 1.98935 1.97121 1.96094 4.2247
2003  7 1  0 0 1 -1 -1 100  19.8198 17.4621 15.8341 11.968 7.59379 3.94879 4.18949 7.98877 2.65453 1.85752 1.93806 4.74513
2004  7 1  0 0 1 -1 -1 100  4.90931 33.682 11.6492 11.4441 9.1006 5.98211 3.15736 3.36802 6.48644 2.59718 2.19389 5.42983
2005  7 1  0 0 1 -1 -1 100  7.09424 37.5622 17.6037 6.30979 6.52149 5.37283 3.62233 1.94892 2.17059 4.6075 2.14981 5.03662
2006  7 1  0 0 1 -1 -1 100  1.97496 24.9255 26.1206 13.2481 4.996 5.34951 4.52023 3.11367 1.84567 3.04938 3.71002 7.1464
2007  7 1  0 0 1 -1 -1 100  1.01095 14.3871 19.0679 21.2124 11.3193 4.42242 4.85678 4.18924 3.00377 2.49202 3.96363 10.0746
2008  7 1  0 0 1 -1 -1 100  19.6149 22.3583 9.18947 10.0489 11.7594 6.50107 2.60509 2.92013 2.60265 2.34294 2.7503 7.30693
2009  7 1  0 0 1 -1 -1 100  10.8122 29.1858 14.553 6.48284 7.45838 9.042 5.12678 2.09777 2.44834 2.75641 2.8797 7.1568
2010  7 1  0 0 1 -1 -1 100  25.5212 23.7511 14.7574 7.96072 3.73116 4.44728 5.52982 3.20049 1.38291 2.06054 2.25213 5.40515
2011  7 1  0 0 1 -1 -1 100  38.5189 18 12.3503 8.32743 4.72685 2.29541 2.80624 3.56129 2.13173 1.28279 1.74795 4.25105
2012  7 1  0 0 1 -1 -1 100  42.9648 28.4364 7.48744 5.57134 3.95228 2.32415 1.15754 1.44431 1.87992 1.28866 0.981131 2.51197
2013  7 1  0 0 1 -1 -1 100  10.6471 35.9019 24.5 7.00054 5.48024 4.02745 2.42896 1.23557 1.60776 2.37716 1.49254 3.30082
2014  7 1  0 0 1 -1 -1 100  9.2701 24.9437 24.3474 17.9838 5.40656 4.38486 3.30507 2.03555 1.10466 1.8065 1.7714 3.64032
2015  7 1  0 0 1 -1 -1 100  17.1737 29.6048 13.3032 14.0676 10.9319 3.40478 2.83209 2.17787 1.36022 0.958764 1.24435 2.94064
2016  7 1  0 0 1 -1 -1 100  3.38225 30.0751 21.6361 10.5333 11.7181 9.43332 3.01317 2.54515 1.94206 1.38887 1.21694 3.11561
2017  7 1  0 0 1 -1 -1 100  6.39776 36.1117 17.4756 12.487 6.39641 7.37266 6.04061 1.89074 1.53556 1.29614 0.903646 2.09211
2018  7 1  0 0 1 -1 -1 100  14.9892 36.8272 17.837 9.21517 6.92693 3.59742 4.01737 3.08839 0.920337 0.823882 0.556306 1.20084
2019  7 1  0 0 1 -1 -1 100  6.82565 30.4554 25.4894 13.3697 7.25902 5.50634 2.823 3.10432 2.36146 0.837977 0.620117 1.34757
2020  7 1  0 0 1 -1 -1 100  4.94139 37.1431 17.5456 15.888 8.75742 4.80058 3.61198 1.83235 2.00511 1.61872 0.573379 1.28243
2021  7 1  0 0 1 -1 -1 100  6.52724 24.4314 25.0455 12.8415 12.2193 6.80034 3.69813 2.75353 1.41684 1.7729 0.911178 1.58211
2022  7 1  0 0 1 -1 -1 100  6.65618 29.7807 15.2355 16.9533 9.13446 8.77415 4.84162 2.60336 1.94463 1.23773 0.970554 1.86779
2023  7 1  0 0 1 -1 -1 100  6.60746 30.1015 18.5566 10.3035 12.0474 6.5519 6.23772 3.40016 1.82413 1.51663 0.875901 1.97706
2024  7 1  0 0 1 -1 -1 100  6.51706 29.9784 18.8479 12.6109 7.35772 8.68264 4.67879 4.39827 2.39078 1.5028 0.986317 2.04842
1992  10.5 2  0 0 1 -1 -1 10  0 3.30598 4.06849 1.08365 0.432491 0.285123 0.0895814 0.0839752 0.0841091 0.107793 0.146345 0.312467
1993  10.5 2  0 0 1 -1 -1 10  0 2.79898 3.69304 2.01731 0.571327 0.219815 0.0745718 0.0633369 0.0628118 0.0835159 0.116254 0.299033
1994  10.5 2  0 0 1 -1 -1 10  0 1.86238 3.70251 2.1548 1.25155 0.341685 0.0675921 0.0618944 0.0558438 0.0776742 0.118786 0.305277
1995  10.5 2  0 0 1 -1 -1 10  0 2.00449 2.63397 2.33847 1.44711 0.809938 0.113468 0.0604544 0.0585185 0.0756635 0.126448 0.331465
1996  10.5 2  0 0 1 -1 -1 10  0 2.74525 2.57276 1.50919 1.42471 0.849705 0.244207 0.0920544 0.0517998 0.0710497 0.119888 0.319384
1997  10.5 2  0 0 1 -1 -1 10  0 4.47512 2.50018 1.04674 0.652912 0.59491 0.18266 0.141663 0.0558096 0.0465137 0.0827636 0.220722
1998  10.5 2  0 0 1 -1 -1 10  0 1.64874 5.31618 1.32632 0.590811 0.356649 0.168023 0.139974 0.112618 0.0587082 0.076341 0.205633
1999  10.5 2  0 0 1 -1 -1 10  0 1.43635 2.5555 3.68091 0.977344 0.42102 0.131196 0.167305 0.144713 0.137402 0.098813 0.249454
2000  10.5 2  0 0 1 -1 -1 10  0 2.30311 2.00867 1.59651 2.44602 0.627685 0.139487 0.11766 0.157563 0.17122 0.137185 0.294895
2001  10.5 2  0 0 1 -1 -1 10  0 2.61071 2.87197 1.11901 0.94659 1.40253 0.185735 0.11176 0.100681 0.168257 0.150471 0.332289
2002  10.5 2  0 0 1 -1 -1 10  0 2.42946 3.34977 1.64624 0.682035 0.556857 0.425116 0.152214 0.0978246 0.124006 0.163051 0.373415
2003  10.5 2  0 0 1 -1 -1 10  0 1.8342 3.28685 2.0245 1.05793 0.422416 0.177244 0.364653 0.136237 0.118579 0.162882 0.414514
2004  10.5 2  0 0 1 -1 -1 10  0 3.27401 2.14229 1.71497 1.12319 0.565591 0.115904 0.130943 0.277082 0.133196 0.146804 0.376014
2005  10.5 2  0 0 1 -1 -1 10  0 3.5352 3.27081 0.955385 0.813236 0.513243 0.132519 0.0729806 0.0866854 0.20604 0.120785 0.293118
2006  10.5 2  0 0 1 -1 -1 10  0 2.10238 4.26718 1.76367 0.547773 0.449312 0.145399 0.100816 0.0613476 0.110615 0.150345 0.301165
2007  10.5 2  0 0 1 -1 -1 10  0 1.53931 3.08295 2.79434 1.22805 0.367543 0.154583 0.134183 0.0967166 0.0838368 0.144978 0.373509
2008  10.5 2  0 0 1 -1 -1 10  0 2.5548 2.07613 1.8501 1.78306 0.755109 0.11588 0.130716 0.117009 0.108239 0.138211 0.370748
2009  10.5 2  0 0 1 -1 -1 10  0 3.02218 2.97417 1.07972 1.02308 0.950147 0.20632 0.0849585 0.0995736 0.113991 0.126893 0.318962
2010  10.5 2  0 0 1 -1 -1 10  0 2.84731 3.50178 1.53946 0.594257 0.542602 0.258384 0.150494 0.0653637 0.099492 0.116707 0.284148
2011  10.5 2  0 0 1 -1 -1 10  0 2.53634 3.44242 1.89136 0.884122 0.328873 0.153972 0.19663 0.118208 0.0734988 0.107996 0.266579
2013  10.5 2  0 0 1 -1 -1 10  0 3.19999 4.31163 1.00397 0.647283 0.364396 0.0841643 0.0430884 0.0564552 0.0873094 0.0617018 0.140011
2014  10.5 2  0 0 1 -1 -1 10  0 2.08592 4.0239 2.42203 0.59968 0.372564 0.107544 0.0666621 0.0367325 0.0642589 0.0706618 0.150043
2015  10.5 2  0 0 1 -1 -1 10  0 2.91038 2.585 2.2277 1.42576 0.340171 0.108364 0.0839043 0.0541408 0.0428447 0.0646197 0.157117
2016  10.5 2  0 0 1 -1 -1 10  0 2.646 3.45618 1.37135 1.25662 0.775006 0.0948115 0.0810371 0.0647154 0.0520961 0.055854 0.146329
2017  10.5 2  0 0 1 -1 -1 10  0 3.21613 3.0319 1.76557 0.744895 0.657749 0.208139 0.0685326 0.0609215 0.06055 0.0543676 0.131242
2018  10.5 2  0 0 1 -1 -1 10  0 3.48236 3.33206 1.40284 0.868641 0.353649 0.160687 0.137106 0.0473503 0.0532692 0.0491566 0.112881
2021  10.5 2  0 0 1 -1 -1 10  0 1.94651 3.9505 1.65055 1.29515 0.56823 0.12643 0.10508 0.0632647 0.0986086 0.0676274 0.128053
2022  10.5 2  0 0 1 -1 -1 10  0 2.55094 2.58329 2.34222 1.04061 0.787856 0.177808 0.106669 0.0927689 0.0756521 0.0786867 0.163498
2023  10.5 2  0 0 1 -1 -1 10  0 2.60367 3.17715 1.43737 1.38582 0.594021 0.231286 0.140621 0.0876416 0.0914255 0.0740608 0.176932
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

