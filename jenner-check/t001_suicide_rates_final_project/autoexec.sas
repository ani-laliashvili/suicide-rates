/* cap input rows for the captured run */
options obs=100;

/* library the script writes to */
libname data '.';

/* stand-in for master.csv (the Kaggle suicide-rates file), same column layout after PROC IMPORT */
data data.suicide;
	infile datalines dlm='|' dsd truncover;
	length country $14 sex $6 age $12 generation $16;
	input country $ year sex $ age $ suicides_no population HDI_for_year gdp_per_capita____ generation $;
	suicides_100k_pop = suicides_no * 100000 / population;
	datalines;
Argentina|1995|male|15-24 years|1784|1558253|.|9000|Generation X
Argentina|1995|male|35-54 years|1546|1856009|.|9000|Boomers
Argentina|1995|male|75+ years|510|503819|.|9000|G.I. Generation
Argentina|1995|female|15-24 years|105|594810|.|9000|Generation X
Argentina|1995|female|35-54 years|163|443265|.|9000|Boomers
Argentina|1995|female|75+ years|69|1100509|.|9000|G.I. Generation
Argentina|2005|male|15-24 years|1189|2018841|0.761|12000|Generation X
Argentina|2005|male|35-54 years|422|580477|0.715|12000|Boomers
Argentina|2005|male|75+ years|720|2571684|0.757|12000|G.I. Generation
Argentina|2005|female|15-24 years|767|2845036|0.715|12000|Generation X
Argentina|2005|female|35-54 years|668|2620545|0.712|12000|Boomers
Argentina|2005|female|75+ years|74|1127284|0.734|12000|G.I. Generation
United States|1995|male|15-24 years|834|1414709|.|15000|Generation X
United States|1995|male|35-54 years|675|2467800|.|15000|Boomers
United States|1995|male|75+ years|1102|1493866|.|15000|G.I. Generation
United States|1995|female|15-24 years|82|958021|.|15000|Generation X
United States|1995|female|35-54 years|710|2595804|.|15000|Boomers
United States|1995|female|75+ years|148|1761948|.|15000|G.I. Generation
United States|2005|male|15-24 years|344|463356|0.858|18000|Generation X
United States|2005|male|35-54 years|714|1063853|0.836|18000|Boomers
United States|2005|male|75+ years|1925|1993452|0.819|18000|G.I. Generation
United States|2005|female|15-24 years|991|2656024|0.792|18000|Generation X
United States|2005|female|35-54 years|199|1457313|0.746|18000|Boomers
United States|2005|female|75+ years|96|1223814|0.776|18000|G.I. Generation
United Kingdom|1995|male|15-24 years|1609|2402833|.|11000|Generation X
United Kingdom|1995|male|35-54 years|1502|1640641|.|11000|Boomers
United Kingdom|1995|male|75+ years|1111|1407698|.|11000|G.I. Generation
United Kingdom|1995|female|15-24 years|46|507026|.|11000|Generation X
United Kingdom|1995|female|35-54 years|210|1953734|.|11000|Boomers
United Kingdom|1995|female|75+ years|168|1634686|.|11000|G.I. Generation
United Kingdom|2005|male|15-24 years|1334|2250859|0.871|14000|Generation X
United Kingdom|2005|male|35-54 years|500|525563|0.846|14000|Boomers
United Kingdom|2005|male|75+ years|768|1515952|0.789|14000|G.I. Generation
United Kingdom|2005|female|15-24 years|602|2692967|0.816|14000|Generation X
United Kingdom|2005|female|35-54 years|168|488412|0.769|14000|Boomers
United Kingdom|2005|female|75+ years|643|2188512|0.716|14000|G.I. Generation
Belgium|1995|male|15-24 years|417|454466|.|14000|Generation X
Belgium|1995|male|35-54 years|1243|1498587|.|14000|Boomers
Belgium|1995|male|75+ years|928|2069152|.|14000|G.I. Generation
Belgium|1995|female|15-24 years|655|1818126|.|14000|Generation X
Belgium|1995|female|35-54 years|95|1655445|.|14000|Boomers
Belgium|1995|female|75+ years|372|2136490|.|14000|G.I. Generation
Belgium|2005|male|15-24 years|753|2762382|0.715|17000|Generation X
Belgium|2005|male|35-54 years|1066|1115229|0.733|17000|Boomers
Belgium|2005|male|75+ years|703|1238571|0.827|17000|G.I. Generation
Belgium|2005|female|15-24 years|58|537982|0.802|17000|Generation X
Belgium|2005|female|35-54 years|368|2504518|0.735|17000|Boomers
Belgium|2005|female|75+ years|706|2005738|0.771|17000|G.I. Generation
Brazil|1995|male|15-24 years|2302|1941879|.|7000|Generation X
Brazil|1995|male|35-54 years|2075|1795686|.|7000|Boomers
Brazil|1995|male|75+ years|197|833008|.|7000|G.I. Generation
Brazil|1995|female|15-24 years|109|834591|.|7000|Generation X
Brazil|1995|female|35-54 years|63|1178682|.|7000|Boomers
Brazil|1995|female|75+ years|304|2670963|.|7000|G.I. Generation
Brazil|2005|male|15-24 years|213|1382503|0.807|10000|Generation X
Brazil|2005|male|35-54 years|1313|2442237|0.844|10000|Boomers
Brazil|2005|male|75+ years|1767|1536354|0.876|10000|G.I. Generation
Brazil|2005|female|15-24 years|903|2362127|0.867|10000|Generation X
Brazil|2005|female|35-54 years|89|426462|0.899|10000|Boomers
Brazil|2005|female|75+ years|476|2545755|0.802|10000|G.I. Generation
Greece|1995|male|15-24 years|479|1853059|.|20000|Generation X
Greece|1995|male|35-54 years|1631|2860403|.|20000|Boomers
Greece|1995|male|75+ years|220|999474|.|20000|G.I. Generation
Greece|1995|female|15-24 years|219|1075616|.|20000|Generation X
Greece|1995|female|35-54 years|111|661072|.|20000|Boomers
Greece|1995|female|75+ years|36|420518|.|20000|G.I. Generation
Greece|2005|male|15-24 years|795|2577262|0.725|23000|Generation X
Greece|2005|male|35-54 years|1370|1725090|0.718|23000|Boomers
Greece|2005|male|75+ years|852|1072216|0.738|23000|G.I. Generation
Greece|2005|female|15-24 years|395|2860906|0.788|23000|Generation X
Greece|2005|female|35-54 years|483|2726142|0.731|23000|Boomers
Greece|2005|female|75+ years|237|683827|0.819|23000|G.I. Generation
Mexico|1995|male|15-24 years|1457|2214923|.|8000|Generation X
Mexico|1995|male|35-54 years|168|560226|.|8000|Boomers
Mexico|1995|male|75+ years|1518|1637118|.|8000|G.I. Generation
Mexico|1995|female|15-24 years|750|2207485|.|8000|Generation X
Mexico|1995|female|35-54 years|202|877122|.|8000|Boomers
Mexico|1995|female|75+ years|406|1060734|.|8000|G.I. Generation
Mexico|2005|male|15-24 years|1279|2415672|0.876|11000|Generation X
Mexico|2005|male|35-54 years|2750|2478230|0.894|11000|Boomers
Mexico|2005|male|75+ years|1118|2415051|0.864|11000|G.I. Generation
Mexico|2005|female|15-24 years|170|581725|0.766|11000|Generation X
Mexico|2005|female|35-54 years|423|2374314|0.742|11000|Boomers
Mexico|2005|female|75+ years|541|1691897|0.836|11000|G.I. Generation
Singapore|1995|male|15-24 years|2392|2471497|.|25000|Generation X
Singapore|1995|male|35-54 years|1295|1582715|.|25000|Boomers
Singapore|1995|male|75+ years|2777|2772065|.|25000|G.I. Generation
Singapore|1995|female|15-24 years|338|1018501|.|25000|Generation X
Singapore|1995|female|35-54 years|581|1880592|.|25000|Boomers
Singapore|1995|female|75+ years|138|1151014|.|25000|G.I. Generation
Singapore|2005|male|15-24 years|1186|2266876|0.707|28000|Generation X
Singapore|2005|male|35-54 years|310|317176|0.820|28000|Boomers
Singapore|2005|male|75+ years|454|1287056|0.854|28000|G.I. Generation
Singapore|2005|female|15-24 years|339|1644018|0.885|28000|Generation X
Singapore|2005|female|35-54 years|640|1665991|0.793|28000|Boomers
Singapore|2005|female|75+ years|68|537801|0.758|28000|G.I. Generation
;
run;
