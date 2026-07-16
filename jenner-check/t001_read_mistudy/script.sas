options ls=78 nodate;

/* jenner-check: infile 'MIstudy.dat' replaced with an inline DATALINES
   sample (20 of the 500 rows in data/MIstudy.csv) so the bundle is
   self-contained -- the column layout, informats, and labels below are
   unchanged from data/read_MIstudy-1.sas. */
data MIstudy;
  input @1 id @5 age @10 gender @15 hr f3. @22 sysbp f3. @27 diasbp f3.
      @33 bmi f7.4 @44 cvd f3. @49 afib f3. @54 shock f3. @58 chf f3.
      @62 av3 f3. @67 miord f3. @72 mitype f3. @77 year f3.
      @82 los f3. @87 dstat f3. @92 dthtime f8.4 @105 dthstat f3.
      @110 obese f3. @115 overweight f3. @120 obese_ovwt f3.;
  label id='ID #'
        age='Patient age (yrs)'
        gender='Sex (0=male, 1=female)'
        hr='Heart rate'
        sysbp='Systolic BP'
        diasbp='Diastolic BP'
        bmi='BMI (kg/m^2)'
        cvd='History of cardiovascular disease'
        afib='Atrial fibrillation'
        shock='Cardiogenic shock'
        chf='Congestive heart failure'
        av3='Complete heart block'
        miord='MI order (0=first,1=recurrent)'
        mitype='MI Type (0=non Q-wave, Q-wave)'
        year='Year of cohort (1=1997, 2=1999, 3=2001)'
        los='Length of hospital stay (days)'
        dstat='Hospital discharge status (0=alive,1=dead)'
        dthtime='Time to death or follow-up (months)'
        dthstat='Vital status (0=alive, 1=dead)'
        obese='Obese (BMI>=30)'
        overweight='Overweight (BMI 25-29.9)'
        obese_ovwt='Obese/Overweight (BMI>=25)';
  datalines;
   1 83    0   89    152   78   25.5405      1    1    0   0   0    1    0    1    5    0   71.6447       0    0    1    1
   2 49    0   84    120   60   24.0240      1    0    0   0   0    0    1    1    5    0   71.4474       0    0    0    0
   3 70    1   83    147   88   22.1429      0    0    0   0   0    0    1    1    5    0   72.0395       0    0    0    0
   4 70    0   65    123   76   26.6319      1    0    0   1   0    0    1    1   10    0    9.7697       1    0    1    1
   5 70    0   63    135   85   24.4125      1    0    0   0   0    0    1    1    6    0   70.0987       0    0    0    0
   6 70    0   76     83   54   23.2424      1    0    0   0   1    0    0    1    1    1    0.0329       1    0    0    0
   7 57    0   73    191  116   39.4905      1    0    0   0   0    0    1    1    5    0   69.8026       0    1    0    1
   8 55    0   91    147   95   27.1161      1    0    0   0   0    0    1    1    4    0   49.2105       1    0    1    1
   9 88    1   63    209  100   27.4355      1    0    0   1   0    0    0    1    4    0   30.2632       1    0    1    1
  10 54    0  104    166  106   25.5445      1    0    0   0   0    0    0    1    5    0   71.5461       0    0    1    1
  11 48    0   95    160  110   33.4511      0    0    0   0   0    0    1    1    5    0   71.4803       0    1    0    1
  12 75    0  154    193  123   28.6972      1    1    0   1   0    0    1    1   10    0   54.9671       1    0    1    1
  13 48    0   85    149   80   35.0836      1    0    0   0   0    0    0    1    7    0   72.1053       0    1    0    1
  14 54    1   95    150   65   18.5616      1    1    0   1   0    0    0    1   21    0   28.4539       1    0    0    0
  15 67    0   93    138   84   26.3127      0    0    0   0   0    1    0    1    4    0   71.2500       0    0    1    1
  16 61    0   63    142   92   24.6618      0    0    0   0   0    1    0    1    1    0   71.3158       0    0    0    0
  17 70    1   95    127   53   23.6752      1    0    0   1   0    1    0    1   13    0   29.7697       1    0    0    0
  18 51    1  133    166  134   24.3745      0    0    0   1   0    0    1    1   14    0   77.4013       1    0    0    0
  19 56    0  105    200  100   25.0178      0    0    0   0   0    0    1    1    6    0   70.5921       0    0    1    1
  20 73    0   42    142   79   22.6555      1    0    0   1   1    0    1    1   17    0    2.0066       1    0    0    0
;
run;

proc contents data=MIstudy;
  title 'Contents of Worcester Heart Attack Study dataset';

proc means data=Mistudy;
  var  age hr sysbp diasbp bmi chf obese overweight obese_ovwt;
  title 'means of a few study variables';
run;
