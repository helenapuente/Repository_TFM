#V3.30.22.00;_safe;_compile_date:_Oct 30 2023;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_13.1
#_Stock_Synthesis_is_a_work_of_the_U.S._Government_and_is_not_subject_to_copyright_protection_in_the_United_States.
#_Foreign_copyrights_may_apply._See_copyright.txt_for_more_information.
#_User_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_User_info_available_at:https://vlab.noaa.gov/group/stock-synthesis
#_Source_code_at:_https://github.com/nmfs-stock-synthesis/stock-synthesis

#_Start_time: Wed May 21 17:07:28 2025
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
-999 1 1 29834.7 0.05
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
1992 10.5 2 17356.7 0.3 #_orig_obs: 28669.5 IBTS
1993 10.5 2 19013.2 0.3 #_orig_obs: 33317 IBTS
1994 10.5 2 21966.9 0.3 #_orig_obs: 12803.8 IBTS
1995 10.5 2 19944.4 0.3 #_orig_obs: 17009.4 IBTS
1996 10.5 2 21853.6 0.3 #_orig_obs: 5800 IBTS
1997 10.5 2 20927.7 0.3 #_orig_obs: 29106.9 IBTS
1998 10.5 2 19323.5 0.3 #_orig_obs: 9636 IBTS
1999 10.5 2 21010.7 0.3 #_orig_obs: 7628.8 IBTS
2000 10.5 2 18116.7 0.3 #_orig_obs: 7216.4 IBTS
2001 10.5 2 17009.3 0.3 #_orig_obs: 10897.2 IBTS
2002 10.5 2 13556.6 0.3 #_orig_obs: 6301 IBTS
2003 10.5 2 13037.1 0.3 #_orig_obs: 3575.1 IBTS
2004 10.5 2 14870.5 0.3 #_orig_obs: 14519.6 IBTS
2005 10.5 2 14447.5 0.3 #_orig_obs: 63066.2 IBTS
2006 10.5 2 14473.8 0.3 #_orig_obs: 19304.9 IBTS
2007 10.5 2 14496.5 0.3 #_orig_obs: 9147.8 IBTS
2008 10.5 2 14319.8 0.3 #_orig_obs: 13423.7 IBTS
2009 10.5 2 13602.3 0.3 #_orig_obs: 25337.6 IBTS
2010 10.5 2 14010.2 0.3 #_orig_obs: 20398.7 IBTS
2011 10.5 2 15877.3 0.3 #_orig_obs: 6922.89 IBTS
2013 10.5 2 20680.9 0.3 #_orig_obs: 72600.6 IBTS
2014 10.5 2 23344.5 0.3 #_orig_obs: 21475.7 IBTS
2015 10.5 2 21817.2 0.3 #_orig_obs: 23917.6 IBTS
2016 10.5 2 20919 0.3 #_orig_obs: 25257.5 IBTS
2017 10.5 2 22700.8 0.3 #_orig_obs: 144121 IBTS
2018 10.5 2 25856.1 0.3 #_orig_obs: 40119.8 IBTS
2021 10.5 2 24508.3 0.3 #_orig_obs: 46790.4 IBTS
2022 10.5 -2 28198.7 0.3 #_orig_obs: 28823.7 IBTS
2023 10.5 -2 29067.4 0.3 #_orig_obs: 46441.8 IBTS
1992 6 3 5.77758 0.14 #_orig_obs: 6.74 CPUE_trawl
1993 6 3 6.07623 0.14 #_orig_obs: 7.61 CPUE_trawl
1994 6 3 7.14221 0.14 #_orig_obs: 7.45 CPUE_trawl
1995 6 3 6.9803 0.14 #_orig_obs: 6.91 CPUE_trawl
1996 6 3 8.34114 0.14 #_orig_obs: 6.99 CPUE_trawl
1997 6 3 7.62648 0.14 #_orig_obs: 7.04 CPUE_trawl
1998 6 3 6.55959 0.14 #_orig_obs: 6.53 CPUE_trawl
1999 6 3 6.84791 0.14 #_orig_obs: 6.41 CPUE_trawl
2000 6 3 6.18079 0.14 #_orig_obs: 5.74 CPUE_trawl
2001 6 3 6.06114 0.14 #_orig_obs: 6.01 CPUE_trawl
2002 6 3 5.41495 0.14 #_orig_obs: 6.44 CPUE_trawl
2003 6 3 5.47923 0.14 #_orig_obs: 6.59 CPUE_trawl
2004 6 3 6.23326 0.14 #_orig_obs: 7.05 CPUE_trawl
2005 6 3 6.24216 0.14 #_orig_obs: 7.53 CPUE_trawl
2006 6 3 6.15344 0.14 #_orig_obs: 7.64 CPUE_trawl
2007 6 3 6.16273 0.14 #_orig_obs: 6.81 CPUE_trawl
2008 6 3 6.56911 0.14 #_orig_obs: 6.96 CPUE_trawl
2009 6 3 6.35222 0.14 #_orig_obs: 6.51 CPUE_trawl
2010 6 3 6.75773 0.14 #_orig_obs: 6.46 CPUE_trawl
2011 6 3 7.95336 0.14 #_orig_obs: 6.06 CPUE_trawl
2012 6 3 8.63297 0.14 #_orig_obs: 7.31 CPUE_trawl
2013 6 3 8.11889 0.14 #_orig_obs: 8.63 CPUE_trawl
2014 6 3 8.35497 0.14 #_orig_obs: 8.23 CPUE_trawl
2015 6 3 8.37591 0.14 #_orig_obs: 8.19 CPUE_trawl
2016 6 3 7.55086 0.14 #_orig_obs: 8.16 CPUE_trawl
2017 6 3 8.20404 0.14 #_orig_obs: 7.73 CPUE_trawl
2018 6 3 9.18108 0.14 #_orig_obs: 7.43 CPUE_trawl
2019 6 3 9.25397 0.14 #_orig_obs: 7.42 CPUE_trawl
2020 6 3 8.78968 0.14 #_orig_obs: 8 CPUE_trawl
2021 6 3 8.28062 0.14 #_orig_obs: 7.49 CPUE_trawl
2022 6 -3 9.99962 0.14 #_orig_obs: 6.28 CPUE_trawl
2023 6 -3 10.5167 0.14 #_orig_obs: 7.9 CPUE_trawl
2024 6 -3 10.0452 0.14 #_orig_obs: 7.63 CPUE_trawl
2013 2.5 4 94952.8 0.4 #_orig_obs: 52910 DEPM
2016 2.5 4 108901 0.4 #_orig_obs: 148810 DEPM
2019 2.5 4 141238 0.4 #_orig_obs: 185490 DEPM
2022 2.5 -4 158731 0.4 #_orig_obs: 75260 DEPM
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
1992  7 1  0 0 1 -1 -1 100  1.17482 33.7429 29.365 9.59193 4.64968 3.95126 3.08422 2.62881 2.27558 2.28087 2.41405 4.84089
1993  7 1  0 0 1 -1 -1 100  0.229303 21.4147 30.169 20.2727 6.9654 3.48742 2.98048 2.33602 2.04256 2.17598 2.27961 5.64686
1994  7 1  0 0 1 -1 -1 100  2.99277 24.0782 24.6772 17.6206 12.4485 4.41634 2.2017 1.85965 1.47761 1.63541 1.89741 4.69454
1995  7 1  0 0 1 -1 -1 100  3.39285 23.3819 16.2169 17.6697 13.2746 9.7161 3.52161 1.78403 1.56943 1.66793 2.20203 5.60282
1996  7 1  0 0 1 -1 -1 100  31.3695 22.2144 10.5557 7.59693 8.70921 6.76684 4.93381 1.72474 0.860676 0.93989 1.20794 3.12044
1997  7 1  0 0 1 -1 -1 100  2.47728 49.8607 14.3718 7.39847 5.60111 6.52056 4.92652 3.45273 1.17478 0.742213 0.971615 2.50214
1998  7 1  0 0 1 -1 -1 100  4.14127 22.1699 36.1689 11.0527 5.96159 4.52129 5.15397 3.80595 2.61806 1.03902 0.935456 2.4319
1999  7 1  0 0 1 -1 -1 100  17.7902 15.8299 14.2396 25.1701 8.01492 4.30642 3.21673 3.60545 2.63574 1.96441 0.94995 2.27659
2000  7 1  0 0 1 -1 -1 100  5.90085 26.407 11.6326 11.3461 21.032 6.78802 3.66709 2.74866 3.13549 2.68426 1.5578 3.1001
2001  7 1  0 0 1 -1 -1 100  29.3387 22.5644 12.5325 5.99235 6.08666 11.222 3.55592 1.88234 1.41696 1.83895 1.1714 2.39778
2002  7 1  0 0 1 -1 -1 100  7.29447 26.5303 18.5381 11.1744 5.62168 5.89257 11.1246 3.60256 2.00214 1.98673 1.97652 4.25604
2003  7 1  0 0 1 -1 -1 100  19.83 17.3999 15.8118 11.9548 7.58228 3.94647 4.19584 8.01684 2.66429 1.87092 1.95127 4.77564
2004  7 1  0 0 1 -1 -1 100  4.92066 33.587 11.6208 11.441 9.10093 5.97987 3.16276 3.38031 6.52214 2.61239 2.20861 5.46348
2005  7 1  0 0 1 -1 -1 100  7.09757 37.5027 17.5624 6.29992 6.52546 5.37774 3.62409 1.95474 2.18182 4.64045 2.1641 5.06894
2006  7 1  0 0 1 -1 -1 100  1.97665 24.8978 26.0946 13.2248 4.9911 5.35589 4.52699 3.11709 1.85139 3.06484 3.72721 7.17164
2007  7 1  0 0 1 -1 -1 100  1.02352 14.3854 19.0514 21.2027 11.3054 4.42047 4.86519 4.19777 3.00875 2.49776 3.96629 10.0754
2008  7 1  0 0 1 -1 -1 100  19.6302 22.3191 9.16544 10.0511 11.7669 6.50023 2.60678 2.92838 2.61085 2.35125 2.75488 7.31491
2009  7 1  0 0 1 -1 -1 100  10.8237 29.173 14.5314 6.46764 7.46207 9.05023 5.12751 2.09971 2.456 2.76592 2.8834 7.1594
2010  7 1  0 0 1 -1 -1 100  25.5279 23.75 14.7453 7.94589 3.721 4.44778 5.53274 3.19973 1.38394 2.06846 2.25944 5.41777
2011  7 1  0 0 1 -1 -1 100  38.5681 17.9473 12.347 8.31876 4.717 2.28865 2.80593 3.56239 2.13104 1.28694 1.7568 4.27012
2012  7 1  0 0 1 -1 -1 100  43.016 28.4551 7.44521 5.55466 3.93741 2.31298 1.15098 1.44022 1.8757 1.29181 0.988556 2.53139
2013  7 1  0 0 1 -1 -1 100  10.6523 35.9635 24.4994 6.95634 5.46013 4.00957 2.41565 1.22775 1.60355 2.38411 1.50279 3.32484
2014  7 1  0 0 1 -1 -1 100  9.27021 24.7402 24.4576 18.0344 5.38766 4.38116 3.29973 2.03017 1.10387 1.82039 1.79175 3.68283
2015  7 1  0 0 1 -1 -1 100  17.1882 29.1531 13.2906 14.2313 11.0403 3.41689 2.84972 2.19067 1.37478 0.97586 1.27478 3.01377
2016  7 1  0 0 1 -1 -1 100  3.44063 29.8324 21.3335 10.5374 11.8703 9.53952 3.02793 2.57119 1.97212 1.4182 1.25118 3.20562
2017  7 1  0 0 1 -1 -1 100  6.44188 35.9803 17.2823 12.3136 6.39948 7.46914 6.13621 1.92387 1.57902 1.34314 0.943776 2.18734
2018  7 1  0 0 1 -1 -1 100  15.0513 37.1723 17.56 8.99031 6.73977 3.58302 4.08931 3.16613 0.945932 0.857279 0.583625 1.26112
2019  7 1  0 0 1 -1 -1 100  6.67611 31.5055 25.3071 12.9445 6.9725 5.32883 2.79866 3.14665 2.41242 0.86085 0.64457 1.40218
2020  7 1  0 0 1 -1 -1 100  5.06618 32.4974 19.3391 16.8632 9.07513 5.01709 3.83213 2.00684 2.26371 1.8592 0.671781 1.50815
2021  7 1  0 0 1 -1 -1 100  9.0807 23.0735 21.1779 13.6754 12.5462 6.97181 3.8633 2.94729 1.58353 2.06963 1.09565 1.91513
2022  7 1  0 0 1 -1 -1 100  10.6598 26.0071 14.6003 14.4984 9.85051 9.33129 5.16226 2.82363 2.1612 1.44598 1.17835 2.28115
2023  7 1  0 0 1 -1 -1 100  10.3538 29.3756 15.9407 9.68119 10.1144 7.09532 6.69065 3.65119 1.99201 1.70522 1.03842 2.36149
2024  7 1  0 0 1 -1 -1 100  10.0909 28.8956 18.2622 10.721 6.85041 7.38957 5.15943 4.79757 2.60949 1.6754 1.14432 2.40415
1992  10.5 2  0 0 1 -1 -1 10  0 3.39772 3.97722 1.08346 0.434518 0.291036 0.0890138 0.0833317 0.0832939 0.106307 0.144331 0.309763
1993  10.5 2  0 0 1 -1 -1 10  0 2.88007 3.6074 2.0205 0.574344 0.224698 0.0741913 0.0629646 0.0623444 0.0827416 0.114994 0.295742
1994  10.5 2  0 0 1 -1 -1 10  0 1.92064 3.62587 2.15949 1.26209 0.349956 0.0674355 0.0616883 0.0555959 0.0771487 0.117701 0.302383
1995  10.5 2  0 0 1 -1 -1 10  0 2.05999 2.56946 2.33503 1.45115 0.827087 0.112743 0.0600551 0.0580508 0.0748865 0.124732 0.326809
1996  10.5 2  0 0 1 -1 -1 10  0 2.81079 2.50627 1.50432 1.4265 0.864627 0.24243 0.0912702 0.051331 0.0702208 0.118019 0.314212
1997  10.5 2  0 0 1 -1 -1 10  0 4.56907 2.42011 1.03914 0.650832 0.602727 0.180173 0.13993 0.0550451 0.0457797 0.0810893 0.216103
1998  10.5 2  0 0 1 -1 -1 10  0 1.70881 5.23252 1.33411 0.598022 0.366735 0.16821 0.140031 0.112795 0.0586465 0.0758811 0.204236
1999  10.5 2  0 0 1 -1 -1 10  0 1.47984 2.50028 3.6866 0.981549 0.430521 0.13056 0.166387 0.143794 0.136583 0.0976461 0.246238
2000  10.5 2  0 0 1 -1 -1 10  0 2.36147 1.95591 1.59133 2.44902 0.637635 0.138216 0.116468 0.155846 0.169157 0.135098 0.289845
2001  10.5 2  0 0 1 -1 -1 10  0 2.67828 2.79648 1.11539 0.947677 1.42712 0.183698 0.110673 0.099578 0.166191 0.14814 0.326772
2002  10.5 2  0 0 1 -1 -1 10  0 2.50079 3.27511 1.64675 0.685369 0.568669 0.422692 0.150998 0.0971375 0.122887 0.161081 0.368522
2003  10.5 2  0 0 1 -1 -1 10  0 1.88809 3.21969 2.03042 1.06529 0.43242 0.176643 0.363202 0.135355 0.117798 0.161187 0.409901
2004  10.5 2  0 0 1 -1 -1 10  0 3.34674 2.08098 1.7088 1.12446 0.575343 0.114832 0.129641 0.274102 0.131359 0.144343 0.369399
2005  10.5 2  0 0 1 -1 -1 10  0 3.62488 3.1821 0.952091 0.815799 0.523523 0.131607 0.0724573 0.0859715 0.204039 0.118992 0.288538
2006  10.5 2  0 0 1 -1 -1 10  0 2.16957 4.18306 1.76823 0.552058 0.461307 0.145447 0.100807 0.061297 0.110287 0.149346 0.29858
2007  10.5 2  0 0 1 -1 -1 10  0 1.58319 3.01922 2.80214 1.23599 0.376324 0.154499 0.134151 0.0966445 0.0835875 0.143887 0.370356
2008  10.5 2  0 0 1 -1 -1 10  0 2.61503 2.0161 1.84411 1.78592 0.768224 0.114919 0.129914 0.116319 0.10742 0.136418 0.365631
2009  10.5 2  0 0 1 -1 -1 10  0 3.09881 2.89267 1.07392 1.02501 0.968063 0.204592 0.0843127 0.0990269 0.113283 0.125428 0.314883
2010  10.5 2  0 0 1 -1 -1 10  0 2.92896 3.41779 1.53628 0.59515 0.553966 0.257048 0.149601 0.0650293 0.0991008 0.115721 0.281347
2011  10.5 2  0 0 1 -1 -1 10  0 2.6059 3.3673 1.89217 0.887496 0.335291 0.153334 0.195896 0.11768 0.0731938 0.107267 0.264469
2013  10.5 2  0 0 1 -1 -1 10  0 3.30021 4.21509 0.998267 0.64818 0.370642 0.0832959 0.042607 0.0559779 0.0865418 0.0609645 0.138226
2014  10.5 2  0 0 1 -1 -1 10  0 2.13365 3.9575 2.43396 0.601499 0.380877 0.107005 0.0662585 0.0364774 0.0639308 0.0701237 0.148718
2015  10.5 2  0 0 1 -1 -1 10  0 2.93987 2.51556 2.24681 1.44192 0.347506 0.108112 0.0836415 0.0538927 0.0425928 0.0641747 0.155915
2016  10.5 2  0 0 1 -1 -1 10  0 2.7015 3.34075 1.37651 1.2829 0.802911 0.0950714 0.0814528 0.0649514 0.052147 0.0557578 0.146042
2017  10.5 2  0 0 1 -1 -1 10  0 3.30728 2.93388 1.74368 0.749694 0.681393 0.209581 0.0685278 0.0610165 0.0604759 0.0540635 0.130411
2018  10.5 2  0 0 1 -1 -1 10  0 3.63615 3.22161 1.37573 0.853176 0.358023 0.160349 0.136448 0.0467671 0.0526308 0.0483178 0.110807
2021  10.5 2  0 0 1 -1 -1 10  0 2.01644 3.46798 1.86779 1.41747 0.615521 0.131767 0.108784 0.0662011 0.103992 0.0706973 0.133357
2022  10.5 2  0 0 1 -1 -1 10  0 2.45432 2.5815 2.13793 1.2015 0.889361 0.190039 0.112448 0.097079 0.0800523 0.0832904 0.172479
2023  10.5 2  0 0 1 -1 -1 10  0 2.84109 2.88849 1.463 1.26428 0.693013 0.252398 0.148969 0.0914847 0.0948179 0.077436 0.185022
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

