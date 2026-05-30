#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Wed May 21 17:07:52 2025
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
-999 1 1 29756.9 0.05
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
1992 10.5 2 16787.5 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 18436.9 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 21348.2 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 19340.1 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 21152.7 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 20229.8 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 18838.9 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 20418.5 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 17550.4 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 16484.1 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 13173.9 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 12694.4 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 14413.2 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 13995.4 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 14096.4 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 14102.3 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 13864.5 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 13206.3 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 13627.1 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 15437.6 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 20092.7 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 22785.5 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 21411.1 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 20809 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 22919 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 26324.6 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 -2 22450.5 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 -2 27091.3 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 -2 28361.1 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 5.78293 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.09009 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.16291 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 7.00351 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.37272 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.65079 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.58231 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.87131 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.20478 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 6.07153 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.4253 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.48977 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.24838 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.25757 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.17767 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.20034 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.61382 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.40321 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.80488 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 8.00342 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.67101 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.16145 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.4094 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.49113 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.6739 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 8.43708 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 9.4279 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 9.42608 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 -3 8.33608 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 -3 7.79695 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 -3 9.52586 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 -3 9.93443 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 -3 9.36759 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 93703.5 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 108320 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 143889 0.4 #_orig_obs: 185490 DEPM
2022 2.5 -4 156770 0.4 #_orig_obs: 75260 DEPM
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
1992  7 1  0 0 1 -1 -1 100  1.18607 33.5919 29.4442 9.62317 4.65832 3.95778 3.08728 2.63466 2.2884 2.30928 2.44156 4.77743
1993  7 1  0 0 1 -1 -1 100  0.238009 21.3597 30.2777 20.2837 6.97298 3.48601 2.97768 2.33141 2.03998 2.17315 2.26216 5.59753
1994  7 1  0 0 1 -1 -1 100  2.95038 24.0281 24.7298 17.6999 12.466 4.42406 2.20149 1.85803 1.4744 1.63133 1.88357 4.65293
1995  7 1  0 0 1 -1 -1 100  3.39982 23.3213 16.2608 17.7059 13.3332 9.72887 3.52577 1.78182 1.56518 1.65857 2.17951 5.53926
1996  7 1  0 0 1 -1 -1 100  31.3364 22.2296 10.5794 7.62059 8.73052 6.79559 4.9315 1.72215 0.856701 0.932356 1.19112 3.07412
1997  7 1  0 0 1 -1 -1 100  2.51972 49.76 14.4038 7.42627 5.62637 6.53579 4.94232 3.44809 1.17204 0.737293 0.95962 2.46872
1998  7 1  0 0 1 -1 -1 100  4.15278 22.1355 36.1691 11.0846 5.98345 4.53502 5.15881 3.81286 2.61068 1.03376 0.923921 2.39951
1999  7 1  0 0 1 -1 -1 100  17.7691 15.8173 14.2355 25.2076 8.03961 4.31953 3.22444 3.60624 2.63805 1.95574 0.9394 2.24751
2000  7 1  0 0 1 -1 -1 100  5.92269 26.3707 11.6301 11.3494 21.0595 6.80596 3.67704 2.75446 3.13502 2.68267 1.54486 3.06758
2001  7 1  0 0 1 -1 -1 100  29.3022 22.5475 12.5584 6.01071 6.0982 11.2404 3.56522 1.88661 1.41851 1.83527 1.16307 2.37394
2002  7 1  0 0 1 -1 -1 100  7.30086 26.5193 18.5227 11.1965 5.63855 5.90104 11.1374 3.60989 2.00493 1.98451 1.96347 4.22092
2003  7 1  0 0 1 -1 -1 100  19.8098 17.41 15.8167 11.9536 7.60286 3.95793 4.20108 8.02398 2.66853 1.87068 1.94072 4.74403
2004  7 1  0 0 1 -1 -1 100  4.97946 33.5279 11.6303 11.4469 9.10189 5.99729 3.1685 3.38094 6.52083 2.612 2.19911 5.43486
2005  7 1  0 0 1 -1 -1 100  7.09169 37.4485 17.5983 6.31229 6.53628 5.38444 3.63886 1.95949 2.18272 4.63812 2.15817 5.05109
2006  7 1  0 0 1 -1 -1 100  2.00934 24.8367 26.0513 13.2511 5.00065 5.3645 4.53241 3.12955 1.8566 3.06725 3.72798 7.17266
2007  7 1  0 0 1 -1 -1 100  1.03046 14.2892 19.0396 21.1689 11.3287 4.42921 4.87332 4.20307 3.02092 2.50745 3.98431 10.1248
2008  7 1  0 0 1 -1 -1 100  19.5976 22.2866 9.18113 10.044 11.747 6.51296 2.61168 2.93298 2.61393 2.35768 2.76625 7.3482
2009  7 1  0 0 1 -1 -1 100  10.8141 29.0999 14.5195 6.48272 7.46139 9.04047 5.14071 2.10494 2.46138 2.77145 2.89894 7.20455
2010  7 1  0 0 1 -1 -1 100  25.4997 23.6916 14.7362 7.95469 3.73686 4.45595 5.53741 3.21414 1.38981 2.07358 2.26704 5.44302
2011  7 1  0 0 1 -1 -1 100  38.5142 17.9768 12.3227 8.31761 4.72449 2.29951 2.81242 3.56709 2.14139 1.28893 1.75812 4.27673
2012  7 1  0 0 1 -1 -1 100  43.0133 28.4383 7.46615 5.55016 3.94142 2.31933 1.15778 1.44521 1.87966 1.28973 0.982525 2.51639
2013  7 1  0 0 1 -1 -1 100  10.6248 36.0747 24.4574 6.96803 5.44954 4.00912 2.41955 1.23359 1.60512 2.36844 1.49072 3.29894
2014  7 1  0 0 1 -1 -1 100  9.27459 24.9023 24.482 17.9648 5.38511 4.36326 3.29226 2.02903 1.10248 1.8005 1.76712 3.63658
2015  7 1  0 0 1 -1 -1 100  17.1133 30.1446 13.1612 14.0256 10.828 3.36257 2.79429 2.15034 1.34148 0.945909 1.22834 2.90436
2016  7 1  0 0 1 -1 -1 100  3.35198 29.9649 22.0854 10.4461 11.7114 9.36621 2.98301 2.51507 1.9181 1.37097 1.20379 3.08306
2017  7 1  0 0 1 -1 -1 100  6.338 37.0218 17.38 12.4969 6.21923 7.22411 5.87205 1.82887 1.48083 1.24859 0.871176 2.0184
2018  7 1  0 0 1 -1 -1 100  15.1719 36.8988 18.2599 9.10685 6.88675 3.46815 3.89544 2.96931 0.880375 0.785616 0.530646 1.14618
2019  7 1  0 0 1 -1 -1 100  6.55926 31.9726 25.2413 13.5239 7.06916 5.35568 2.64738 2.91075 2.18173 0.763939 0.559634 1.2147
2020  7 1  0 0 1 -1 -1 100  10.4327 20.5295 21.9725 18.7679 10.5396 5.53946 4.16684 2.03976 2.23272 1.77528 0.619883 1.38398
2021  7 1  0 0 1 -1 -1 100  10.3965 29.2767 12.6691 14.6707 13.1341 7.41558 3.86884 2.88145 1.43092 1.78772 0.904231 1.56413
2022  7 1  0 0 1 -1 -1 100  10.5063 29.2672 18.171 8.50801 10.3263 9.29216 5.20451 2.68598 2.00643 1.23321 0.960327 1.83864
2023  7 1  0 0 1 -1 -1 100  10.3937 29.4493 18.2208 12.2391 6.00586 7.32583 6.53663 3.61808 1.8629 1.54252 0.862102 1.94318
2024  7 1  0 0 1 -1 -1 100  10.2337 29.2494 18.4322 12.3385 8.68602 4.28303 5.17861 4.56424 2.51872 1.51902 0.980156 2.01641
1992  10.5 2  0 0 1 -1 -1 10  0 3.31213 4.06895 1.08508 0.431327 0.283617 0.0896156 0.0839915 0.0842812 0.108276 0.146062 0.306668
1993  10.5 2  0 0 1 -1 -1 10  0 2.79827 3.69785 2.02015 0.570282 0.21879 0.0746667 0.0633169 0.0627499 0.0832662 0.115044 0.295607
1994  10.5 2  0 0 1 -1 -1 10  0 1.86367 3.70126 2.16182 1.25018 0.340608 0.0677655 0.0619709 0.0558045 0.0774363 0.11764 0.30184
1995  10.5 2  0 0 1 -1 -1 10  0 2.00546 2.63551 2.34172 1.44788 0.80788 0.113926 0.0606044 0.0585608 0.0754193 0.12522 0.327814
1996  10.5 2  0 0 1 -1 -1 10  0 2.7403 2.5759 1.51401 1.42406 0.849629 0.245555 0.0925064 0.0519535 0.0709704 0.118858 0.316261
1997  10.5 2  0 0 1 -1 -1 10  0 4.46961 2.49919 1.0515 0.654248 0.594648 0.184232 0.142655 0.056149 0.0465812 0.0822181 0.218968
1998  10.5 2  0 0 1 -1 -1 10  0 1.64549 5.31308 1.32917 0.592329 0.357071 0.169248 0.141243 0.113424 0.0589357 0.0758878 0.204126
1999  10.5 2  0 0 1 -1 -1 10  0 1.43349 2.55064 3.68609 0.976994 0.421538 0.132313 0.168545 0.146005 0.138198 0.0983785 0.247811
2000  10.5 2  0 0 1 -1 -1 10  0 2.29957 2.00685 1.59826 2.44587 0.627283 0.140834 0.118807 0.158892 0.172683 0.137148 0.293806
2001  10.5 2  0 0 1 -1 -1 10  0 2.60468 2.87075 1.12138 0.946258 1.4021 0.187189 0.112985 0.101773 0.169741 0.150904 0.332228
2002  10.5 2  0 0 1 -1 -1 10  0 2.42605 3.34302 1.64917 0.68195 0.556099 0.428269 0.153493 0.0989276 0.125198 0.163684 0.374141
2003  10.5 2  0 0 1 -1 -1 10  0 1.82966 3.28319 2.02487 1.05743 0.42195 0.178384 0.367613 0.137466 0.119823 0.163669 0.415951
2004  10.5 2  0 0 1 -1 -1 10  0 3.26803 2.13884 1.71782 1.12152 0.5651 0.11675 0.131961 0.279685 0.134506 0.147765 0.378011
2005  10.5 2  0 0 1 -1 -1 10  0 3.52597 3.27002 0.957166 0.813796 0.512631 0.133611 0.0736658 0.0875408 0.208342 0.121836 0.295418
2006  10.5 2  0 0 1 -1 -1 10  0 2.10002 4.25787 1.76738 0.547642 0.449245 0.146385 0.101743 0.0619906 0.111832 0.151904 0.303994
2007  10.5 2  0 0 1 -1 -1 10  0 1.53735 3.07877 2.79286 1.22721 0.366895 0.155686 0.135126 0.0976331 0.0847239 0.146464 0.377286
2008  10.5 2  0 0 1 -1 -1 10  0 2.54887 2.07499 1.85245 1.77888 0.754178 0.116633 0.13181 0.117984 0.109421 0.139797 0.374981
2009  10.5 2  0 0 1 -1 -1 10  0 3.01721 2.96979 1.08212 1.02267 0.94753 0.207797 0.0856266 0.10055 0.11517 0.1285 0.323042
2010  10.5 2  0 0 1 -1 -1 10  0 2.84199 3.49716 1.54063 0.594258 0.541868 0.2597 0.151697 0.0659384 0.100583 0.118208 0.287971
2011  10.5 2  0 0 1 -1 -1 10  0 2.53518 3.4358 1.89237 0.882506 0.328438 0.154915 0.19772 0.119214 0.0742519 0.10941 0.270196
2013  10.5 2  0 0 1 -1 -1 10  0 3.2168 4.30371 1.00061 0.642534 0.361462 0.0841309 0.0431697 0.0565918 0.0875456 0.0621895 0.141267
2014  10.5 2  0 0 1 -1 -1 10  0 2.07921 4.04002 2.41919 0.595416 0.368903 0.107349 0.0665866 0.036778 0.0643992 0.071037 0.15111
2015  10.5 2  0 0 1 -1 -1 10  0 2.9653 2.55748 2.22422 1.40992 0.334813 0.107304 0.0831729 0.0537147 0.0426395 0.0644936 0.156943
2016  10.5 2  0 0 1 -1 -1 10  0 2.66114 3.49716 1.34998 1.24286 0.760146 0.0933742 0.0797374 0.0637528 0.0514044 0.0553543 0.145098
2017  10.5 2  0 0 1 -1 -1 10  0 3.30325 3.00482 1.76325 0.720534 0.640042 0.20264 0.066528 0.0590834 0.0588064 0.0529935 0.128056
2018  10.5 2  0 0 1 -1 -1 10  0 3.47832 3.39797 1.38293 0.859089 0.33921 0.156403 0.132565 0.0456354 0.0512951 0.0474711 0.109115
2021  10.5 2  0 0 1 -1 -1 10  0 2.63962 2.2532 2.1292 1.57148 0.703503 0.152363 0.127621 0.0747415 0.117267 0.0798899 0.151112
2022  10.5 2  0 0 1 -1 -1 10  0 2.63975 3.23253 1.235 1.23565 0.881409 0.204856 0.118838 0.104136 0.0828119 0.0862492 0.178767
2023  10.5 2  0 0 1 -1 -1 10  0 2.6632 3.24988 1.78122 0.720524 0.696665 0.257929 0.160432 0.096688 0.10122 0.080312 0.191933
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

