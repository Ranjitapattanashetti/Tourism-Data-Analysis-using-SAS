/* cap input rows for the captured run */
options obs=100;

/* Stand in for the SAS Studio 'cr' library the script reads from, so the
   case study runs self-contained. The rows below are a small sample lifted
   from the project's own TOURISM_DATA.csv (a handful of countries with their
   Inbound/Outbound sub-rows). Only the columns the script actually uses are
   populated -- A, Country, Series (series) and _2014 -- because the script
   drops _1995-_2013 on the first SET; those year columns exist here only so
   the drop= resolves. Values that are missing in the source keep the source's
   ".." sentinel, exactly as the original data represents them. */
data cr.tourism;
  length A 8 Country $80 Series $12
         _1995-_2013 $12 _2014 $12;
  retain _1995-_2013 "";
  infile datalines dsd dlm='|' truncover;
  input A Country $ Series $ _2014 $;
  datalines;
4|AFGHANISTAN||
|Inbound tourism||
|Arrivals - Thousands|..|..
|Tourism expenditure in the country - US$ Mn|IMF|91
|Travel - US$ Mn|IMF|82
|Passenger transport - US$ Mn|IMF|9
|Outbound tourism||
|Departures - Thousands|..|..
|Tourism expenditure in other countries - US$ Mn|IMF|122
|Travel - US$ Mn|IMF|111
|Passenger transport - US$ Mn|IMF|11
8|ALBANIA||
|Inbound tourism||
|Arrivals - Thousands|VF|3673
|Tourism expenditure in the country - US$ Mn|IMF|1849
|Travel - US$ Mn|IMF|1700
|Passenger transport - US$ Mn|IMF|149
|Outbound tourism||
|Departures - Thousands|VF|4146
|Tourism expenditure in other countries - US$ Mn|IMF|1689
|Travel - US$ Mn|IMF|1590
|Passenger transport - US$ Mn|IMF|99
12|ALGERIA||
|Inbound tourism||
|Arrivals - Thousands|VF|2301
|Tourism expenditure in the country - US$ Mn|IMF|347
|Travel - US$ Mn|IMF|258
|Passenger transport - US$ Mn|IMF|89
|Outbound tourism||
|Departures - Thousands|TF|2839
|Tourism expenditure in other countries - US$ Mn|IMF|685
|Travel - US$ Mn|IMF|612
|Passenger transport - US$ Mn|IMF|73
16|AMERICAN SAMOA||
|Inbound tourism||
|Arrivals - Thousands|TF|21.6
|Tourism expenditure in the country - US$ Mn|..|..
|Travel - US$ Mn|..|..
|Outbound tourism||
|Departures - Thousands|..|..
20|ANDORRA||
|Inbound tourism||
|Arrivals - Thousands|VF|2363
|Outbound tourism||
|Departures - Thousands|..|..
24|ANTIGUA AND BARBUDA||
|Inbound tourism||
|Arrivals - Thousands|TF|249
|Tourism expenditure in the country - US$ Mn|IMF|298
|Outbound tourism||
|Departures - Thousands|..|..
;
run;

/* Stand in for cr.country_info: a small country -> continent-code lookup.
   Codes map to the contIDs format the script defines (1=North America ...
   7=Antarctica). ANTIGUA AND BARBUDA is intentionally absent so the IN=
   merge populates both final_toursim and the NoCountryFound dataset. */
data cr.country_info;
  length Country $80 continent 8;
  infile datalines dsd dlm='|' truncover;
  input Country $ continent;
  datalines;
AFGHANISTAN|5
ALBANIA|3
ALGERIA|4
AMERICAN SAMOA|6
ANDORRA|3
;
run;
