data cleaned_tourism;
length Country_Name $300 Tourism_Type $20;
retain Country_Name "" Tourism_Type "" ;
set cr.tourism(drop=_1995-_2013);
if A ne . then Country_Name=Country;

if lowcase(Country)="inbound tourism" then Tourism_Type="Inbound tourism";
else if lowcase(Country)="outbound tourism" then Tourism_Type="Outbound tourism";
if Country_Name ne Country and Country ne Tourism_Type;

series=upcase(series);
if series=".." then series="";
ConversionType=scan(Country,-1," ");
if _2014=".." then _2014=".";

if ConversionType="Mn" then do;
if _2014 ne "." then Y2014=input(_2014,16.) * 1000000;
else Y2014=.;
Category=cat(scan(Country,1,"-","r")," -US$");
end;
else if ConversionType="Thousands" then do;
if _2014 ne "." then Y2014=input(_2014,16.) * 1000;
else Y2014=.;
Category=scan(Country,1,"-","r");
end;
format Y2014 comma25.;
drop A ConversionType Country _2014;
run;

proc freq data=cleaned_tourism;
tables Country_Name Tourism_Type series ConversionType;
run;

proc freq data=cleaned_tourism;
tables Country Category;
run;

proc means data=cleaned_tourism min max mean N maxdec=0;
var Y2014;
run;


proc format;
value contIDs
1="North America"
2="South America"
3="Europe"
4="Africa"
5="Asia"
6="Oceania"
7="Antarctica";
run;

proc sort data=cr.country_info(rename=(Country=Country_Name))
out=Country_Sorted;
by Country_Name;
run;

data final_toursim
NoCountryFound(keep=Country_Name);
merge cleaned_tourism(in=t) Country_Sorted(in=c);
by Country_Name;
if t=1 and c=1 then output;
if (t=1 and c=0) and first.Country_Name=1 then output NoCountryFound;
format continent contIDs.;
run;

proc freq data=final_toursim nlevels;
tables Category series Tourism_Type continent/ nocum nopercent;
run;

proc means data=final_toursim min max mean n;
var Y2014;
/* where Category="Tourism expenditure in other countries -US$"; */
run;

proc means data=cleaned_tourism;
var Y2014;
where Category="Tourism expenditure in other countries -US$";
run;

/*Mean of expenditure in oter countries*/
proc means data=final_toursim mean maxdec=0;
    var Y2014;
    where Category = "Tourism expenditure in other countries -US$";
run;


