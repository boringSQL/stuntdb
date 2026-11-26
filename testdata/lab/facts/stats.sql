--
-- PostgreSQL database dump
--

\restrict stuntdb

-- Dumped from database version 18.7 (Debian 18.7-1.pgdg13+5)
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Statistics for Name: coupons; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'coupons',
	'relpages', '109'::integer,
	'reltuples', '20000'::real,
	'relallvisible', '109'::integer,
	'relallfrozen', '109'::integer
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'coupons',
	'attname', 'code',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '6'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{C1,C10177,C10357,C10537,C10717,C10898,C11077,C11257,C11437,C11617,C11798,C11978,C12157,C12337,C12517,C12698,C12878,C13057,C13237,C13417,C13598,C13778,C13958,C14137,C14317,C14498,C14678,C14858,C15037,C15217,C15398,C15578,C15758,C15938,C16117,C16298,C16478,C16658,C16838,C17017,C17198,C17378,C17558,C17738,C17918,C18098,C18278,C18458,C18638,C18818,C18999,C19178,C19358,C19538,C19718,C19899,C2077,C2257,C2437,C2617,C2798,C2978,C3157,C3337,C3517,C3698,C3878,C4057,C4237,C4417,C4598,C4778,C4958,C5137,C5317,C5498,C5678,C5858,C6037,C6217,C6398,C6578,C6758,C6938,C7117,C7298,C7478,C7658,C7838,C8017,C8198,C8378,C8558,C8738,C8918,C9098,C9278,C9458,C9638,C9818,C9999}'::text,
	'correlation', '-0.39336452'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'coupons',
	'attname', 'discount',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '4'::integer,
	'n_distinct', '20'::real,
	'most_common_vals', '{5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}'::text,
	'most_common_freqs', '{0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05}'::real[],
	'correlation', '0.05071245'::real
);


--
-- Statistics for Name: customers; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers',
	'relpages', '2803'::integer,
	'reltuples', '300000'::real,
	'relallvisible', '2803'::integer,
	'relallfrozen', '2803'::integer
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers',
	'attname', 'created_at',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '8'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{"2024-01-01 00:35:33.272679+00","2024-01-08 18:16:03.184613+00","2024-01-15 14:35:47.677529+00","2024-01-22 18:17:22.317965+00","2024-01-30 02:11:08.672742+00","2024-02-06 22:59:22.846086+00","2024-02-13 10:20:41.422619+00","2024-02-20 16:19:56.596881+00","2024-02-27 04:23:34.883962+00","2024-03-05 15:19:20.692242+00","2024-03-12 20:07:00.377213+00","2024-03-19 17:57:17.195812+00","2024-03-26 08:47:11.611265+00","2024-04-02 20:26:11.045934+00","2024-04-09 08:52:28.0049+00","2024-04-17 05:57:02.4888+00","2024-04-24 07:29:27.546873+00","2024-05-01 10:29:40.205482+00","2024-05-08 00:48:53.84254+00","2024-05-14 15:07:01.442951+00","2024-05-22 02:37:53.433429+00","2024-05-29 10:52:51.32459+00","2024-06-05 02:17:09.235427+00","2024-06-12 09:59:39.652501+00","2024-06-19 11:58:44.221325+00","2024-06-26 08:23:26.473311+00","2024-07-03 03:00:38.22996+00","2024-07-09 08:16:45.156855+00","2024-07-16 10:43:13.803104+00","2024-07-22 23:30:30.175927+00","2024-07-30 10:12:50.489766+00","2024-08-06 17:05:56.721318+00","2024-08-12 23:33:55.617543+00","2024-08-20 03:06:47.733267+00","2024-08-27 15:09:27.41084+00","2024-09-03 16:39:50.135334+00","2024-09-10 06:50:10.102565+00","2024-09-18 10:05:51.203686+00","2024-09-25 16:16:50.553765+00","2024-10-03 07:04:22.012052+00","2024-10-10 03:00:42.461949+00","2024-10-16 17:52:20.02213+00","2024-10-23 14:32:48.538202+00","2024-10-30 19:22:52.864113+00","2024-11-06 18:40:37.872405+00","2024-11-14 04:43:13.549398+00","2024-11-20 16:00:25.547562+00","2024-11-28 06:00:53.70912+00","2024-12-05 08:48:10.741558+00","2024-12-12 18:43:00.517467+00","2024-12-19 08:36:39.962239+00","2024-12-26 05:01:28.060858+00","2025-01-01 11:55:28.66524+00","2025-01-08 17:01:04.342238+00","2025-01-15 00:43:01.555103+00","2025-01-21 20:43:22.968165+00","2025-01-28 18:49:17.448129+00","2025-02-04 18:47:31.455164+00","2025-02-11 17:44:45.495964+00","2025-02-18 23:34:54.331717+00","2025-02-26 04:40:01.334672+00","2025-03-05 10:36:48.351165+00","2025-03-13 01:28:23.892369+00","2025-03-20 04:06:28.440807+00","2025-03-27 06:15:54.318855+00","2025-04-03 03:12:20.182197+00","2025-04-10 01:47:16.205909+00","2025-04-17 04:32:35.775786+00","2025-04-24 06:23:44.434342+00","2025-05-01 01:09:01.147577+00","2025-05-07 22:37:15.940472+00","2025-05-15 06:43:10.022806+00","2025-05-22 06:56:32.397527+00","2025-05-29 04:35:11.42013+00","2025-06-04 07:59:32.316345+00","2025-06-11 11:50:05.631027+00","2025-06-17 19:42:29.721872+00","2025-06-24 14:40:45.311165+00","2025-07-01 11:20:15.703711+00","2025-07-08 13:27:08.355035+00","2025-07-16 02:29:33.117884+00","2025-07-22 12:57:05.464831+00","2025-07-29 11:25:12.403955+00","2025-08-05 13:04:46.620705+00","2025-08-12 19:59:41.228748+00","2025-08-19 18:01:52.434614+00","2025-08-26 20:04:03.119203+00","2025-09-02 22:26:41.374353+00","2025-09-10 02:11:40.592416+00","2025-09-17 04:08:56.011567+00","2025-09-24 01:51:05.245856+00","2025-09-30 05:56:01.399451+00","2025-10-06 16:43:52.511654+00","2025-10-12 15:49:52.073229+00","2025-10-20 04:39:40.885121+00","2025-10-27 12:28:00.678381+00","2025-11-03 07:33:34.520452+00","2025-11-10 06:11:53.026525+00","2025-11-17 04:51:24.159614+00","2025-11-23 18:05:35.131388+00","2025-11-30 22:32:19.486761+00"}'::text,
	'correlation', '-7.692302e-05'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers',
	'attname', 'email',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '22'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{user100008@example.com,user102669@example.com,user105237@example.com,user107730@example.com,user11101@example.com,user113867@example.com,user116540@example.com,user119213@example.com,user122022@example.com,user124713@example.com,user127531@example.com,user130167@example.com,user132951@example.com,user135688@example.com,user138395@example.com,user141171@example.com,user143692@example.com,user146467@example.com,user149223@example.com,user152044@example.com,user154861@example.com,user157379@example.com,user160255@example.com,user162846@example.com,user165581@example.com,user168479@example.com,user17105@example.com,user173598@example.com,user176448@example.com,user178963@example.com,user181487@example.com,user184288@example.com,user186760@example.com,user189582@example.com,user192246@example.com,user194980@example.com,user197491@example.com,user199984@example.com,user202618@example.com,user205429@example.com,user208089@example.com,user210711@example.com,user213628@example.com,user216224@example.com,user218841@example.com,user221814@example.com,user224504@example.com,user227253@example.com,user230050@example.com,user232886@example.com,user235790@example.com,user23848@example.com,user241197@example.com,user243965@example.com,user246623@example.com,user249494@example.com,user252472@example.com,user255296@example.com,user258020@example.com,user260583@example.com,user263256@example.com,user266149@example.com,user26879@example.com,user271646@example.com,user274183@example.com,user276686@example.com,user279107@example.com,user281814@example.com,user2844@example.com,user28698@example.com,user289349@example.com,user292156@example.com,user29495@example.com,user297734@example.com,user30707@example.com,user33767@example.com,user36263@example.com,user38@example.com,user41293@example.com,user43918@example.com,user46573@example.com,user490@example.com,user51507@example.com,user54480@example.com,user57212@example.com,user59823@example.com,user62620@example.com,user65253@example.com,user68011@example.com,user70601@example.com,user73041@example.com,user7547@example.com,user78193@example.com,user81002@example.com,user83783@example.com,user86478@example.com,user89120@example.com,user91965@example.com,user94558@example.com,user97493@example.com,user99998@example.com}'::text,
	'correlation', '-0.13752274'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers',
	'attname', 'id',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '8'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{24,2843,5752,8782,11745,14934,18122,21049,24468,27536,30322,33716,36507,39630,42291,45282,48259,50748,53823,57006,59849,62899,65988,68990,71672,74339,77315,80333,83517,86477,89459,92540,95578,98533,101478,104267,107123,110685,113943,116795,119742,122865,126058,128989,131849,134969,138008,141060,143803,146940,150011,152945,156012,158893,162099,164961,168117,170915,173711,176898,179649,182595,185589,188506,191617,194495,197270,200044,203132,206051,209119,212188,215161,218055,221409,224324,227300,230490,233631,236662,239649,242585,245552,248559,252060,255193,258193,261010,264133,267260,270297,273258,276246,278850,281886,284907,287591,290469,293557,296732,299998}'::text,
	'correlation', '1'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers',
	'attname', 'tenant_id',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '4'::integer,
	'n_distinct', '2000'::real,
	'most_common_vals', '{1,1037,1177,400,1525,93,501,567,571,697,902,1007}'::text,
	'most_common_freqs', '{0.40466666,0.00073333335,0.00066666666,0.00063333334,0.00063333334,0.0006,0.0006,0.0006,0.0006,0.0006,0.0006,0.0006}'::real[],
	'histogram_bounds', '{2,22,43,63,81,100,119,139,157,178,198,217,239,259,279,299,318,338,358,378,398,419,439,459,481,500,520,542,561,583,602,622,639,661,682,703,725,744,764,783,804,823,843,864,885,904,922,941,960,980,1003,1022,1044,1064,1081,1102,1120,1140,1159,1180,1201,1218,1237,1257,1278,1298,1318,1339,1357,1376,1397,1418,1437,1455,1476,1493,1513,1534,1554,1571,1591,1611,1631,1651,1673,1696,1715,1736,1755,1774,1796,1816,1836,1854,1876,1897,1919,1942,1962,1980,2000}'::text,
	'correlation', '0.16069585'::real
);


--
-- Statistics for Name: order_items; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'order_items',
	'relpages', '29412'::integer,
	'reltuples', '4e+06'::real,
	'relallvisible', '29412'::integer,
	'relallfrozen', '0'::integer
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'order_items',
	'attname', 'order_id',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '8'::integer,
	'n_distinct', '-0.53202724'::real,
	'histogram_bounds', '{14,19582,39158,60722,80965,100113,117601,136941,155114,175409,194487,214974,235273,256245,275133,295024,315127,334631,354344,372505,393045,412526,431391,451993,472326,492620,512460,533842,555650,575111,593700,613528,633109,653467,673300,693568,714609,734483,752936,772006,792855,814321,834315,854356,875003,894980,914724,936898,958260,977833,997467,1018730,1037834,1057049,1078208,1099009,1118812,1140162,1159209,1178738,1199689,1221635,1243895,1264355,1285256,1304286,1324954,1344389,1366421,1384449,1403978,1425280,1446060,1467258,1485581,1504491,1521980,1541076,1562351,1581994,1601244,1622534,1644302,1663935,1682632,1702427,1721622,1741555,1761448,1780457,1799461,1819470,1838486,1859218,1877736,1897408,1919389,1940438,1959946,1980326,1999959}'::text,
	'correlation', '0.4992688'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'order_items',
	'attname', 'price',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '6'::integer,
	'n_distinct', '9987'::real,
	'most_common_vals', '{38.57,24.30,26.14,48.26,5.13,9.72,9.99,12.02,13.25,26.39,43.28,45.52,60.94,67.86,84.75}'::text,
	'most_common_freqs', '{0.00043333333,0.0004,0.00036666667,0.00036666667,0.00033333333,0.00033333333,0.00033333333,0.00033333333,0.00033333333,0.00033333333,0.00033333333,0.00033333333,0.00033333333,0.00033333333,0.00033333333}'::real[],
	'histogram_bounds', '{0.01,0.98,2.02,2.97,3.96,4.95,5.94,6.86,7.95,9.04,10.11,11.14,12.23,13.31,14.19,15.21,16.14,17.12,18.21,19.07,20.05,21.07,22.08,23.15,24.18,25.21,26.26,27.21,28.25,29.20,30.15,31.07,32.02,33.01,34.00,35.00,36.00,36.94,37.92,38.93,39.91,40.91,41.98,43.00,44.06,45.06,46.03,47.13,48.03,48.95,49.96,51.06,51.93,52.90,53.97,54.89,55.71,56.74,57.82,58.72,59.68,60.77,61.71,62.74,63.74,64.68,65.65,66.67,67.68,68.68,69.76,70.79,71.80,72.77,73.86,74.92,75.87,76.81,77.83,78.95,79.93,80.86,81.82,82.88,83.82,84.83,85.86,86.86,87.86,88.91,89.93,90.87,91.75,92.70,93.86,94.82,95.76,96.84,97.86,98.96,100.00}'::text,
	'correlation', '0.00074228627'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'order_items',
	'attname', 'qty',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '4'::integer,
	'n_distinct', '3'::real,
	'most_common_vals', '{2,3,1}'::text,
	'most_common_freqs', '{0.33376667,0.33373332,0.3325}'::real[],
	'correlation', '0.33294907'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'order_items',
	'attname', 'sku',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '6'::integer,
	'n_distinct', '1996'::real,
	'most_common_vals', '{SKU1,SKU2,SKU3,SKU4,SKU5,SKU6,SKU7,SKU8,SKU9,SKU10,SKU12,SKU11,SKU14,SKU13,SKU15,SKU19,SKU16,SKU18,SKU23,SKU20,SKU24,SKU17,SKU22,SKU21,SKU30,SKU26,SKU28,SKU33,SKU25,SKU34,SKU29,SKU44,SKU31,SKU32,SKU42,SKU36,SKU43,SKU27,SKU46,SKU35,SKU45,SKU40,SKU48,SKU51,SKU37,SKU47,SKU60,SKU38,SKU41,SKU52,SKU61,SKU39,SKU54,SKU64,SKU67,SKU50,SKU56,SKU113,SKU76,SKU53,SKU128,SKU49,SKU57,SKU74,SKU58,SKU59,SKU69,SKU94,SKU81,SKU85,SKU107,SKU78,SKU80,SKU83,SKU111,SKU117,SKU65,SKU68,SKU70,SKU73,SKU88,SKU77,SKU62,SKU63,SKU109,SKU55,SKU66,SKU71,SKU75,SKU90,SKU102,SKU115,SKU121,SKU122,SKU72,SKU84,SKU97,SKU99,SKU114,SKU82}'::text,
	'most_common_freqs', '{0.0819,0.0213,0.013533333,0.0113,0.009666666,0.008333334,0.0077,0.0066,0.0060666665,0.005633333,0.005566667,0.0055333334,0.0052,0.0045666667,0.0045666667,0.0042666667,0.0039666668,0.0037,0.0035666667,0.0033666666,0.0033666666,0.0033,0.0032,0.003,0.0029333334,0.0028666668,0.0028666668,0.0028666668,0.0028,0.0027333333,0.0027,0.0027,0.0026333334,0.0026,0.0026,0.0024333333,0.0023333333,0.0023,0.0022666666,0.0022333334,0.0022333334,0.0021666666,0.0021333334,0.0021333334,0.0020666667,0.0020666667,0.0020666667,0.002,0.0019666667,0.0019333333,0.0019333333,0.0019,0.0019,0.0019,0.0019,0.0018666667,0.0018333333,0.0018,0.0018,0.0017333333,0.0016666667,0.0016666667,0.0016666667,0.0016666667,0.0016333334,0.0016333334,0.0016333334,0.0016333334,0.0016,0.0016,0.0015666666,0.0015666666,0.0015666666,0.0015666666,0.0015333333,0.0015333333,0.0015333333,0.0015333333,0.0015333333,0.0015333333,0.0015333333,0.0015,0.0014333334,0.0014333334,0.0014,0.0014,0.0013666666,0.0013666666,0.0013666666,0.0013666666,0.0013333333,0.0013333333,0.0013333333,0.0013333333,0.0013333333,0.0013333333,0.0013333333,0.0013333333,0.0013,0.0013}'::real[],
	'histogram_bounds', '{SKU100,SKU1014,SKU1035,SKU1052,SKU1072,SKU1094,SKU1114,SKU1137,SKU116,SKU118,SKU1198,SKU1222,SKU124,SKU126,SKU1285,SKU1303,SKU1322,SKU1340,SKU1364,SKU1387,SKU1409,SKU1425,SKU1444,SKU1469,SKU149,SKU151,SKU153,SKU1557,SKU158,SKU160,SKU162,SKU1645,SKU1669,SKU1694,SKU1717,SKU174,SKU1760,SKU1785,SKU181,SKU1834,SKU1856,SKU188,SKU1907,SKU1931,SKU196,SKU1988,SKU203,SKU211,SKU220,SKU227,SKU236,SKU246,SKU255,SKU265,SKU276,SKU286,SKU296,SKU308,SKU320,SKU331,SKU342,SKU353,SKU365,SKU378,SKU390,SKU403,SKU416,SKU429,SKU442,SKU455,SKU469,SKU484,SKU500,SKU516,SKU530,SKU545,SKU562,SKU579,SKU597,SKU612,SKU629,SKU644,SKU662,SKU682,SKU700,SKU718,SKU738,SKU757,SKU777,SKU792,SKU812,SKU833,SKU855,SKU87,SKU89,SKU91,SKU923,SKU943,SKU96,SKU98,SKU999}'::text,
	'correlation', '0.013170296'::real
);


--
-- Statistics for Name: orders; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'relpages', '20764'::integer,
	'reltuples', '2e+06'::real,
	'relallvisible', '20764'::integer,
	'relallfrozen', '0'::integer
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'attname', 'coupon_code',
	'inherited', 'f'::boolean,
	'null_frac', '0.89816666'::real,
	'avg_width', '5'::integer,
	'n_distinct', '9723'::real,
	'histogram_bounds', '{C100,C1065,C1167,C1238,C1337,C1422,C1508,C1610,C1723,C1813,C1926,C2015,C2105,C2178,C2270,C2358,C2459,C2556,C2686,C2785,C2877,C2991,C3077,C318,C3250,C3342,C3408,C3496,C3583,C366,C3740,C3814,C3904,C3999,C411,C4169,C4272,C4400,C4463,C4580,C472,C4799,C4870,C4945,C5018,C512,C5193,C5259,C5333,C5408,C55,C5565,C5656,C5749,C5848,C5955,C6046,C6187,C6294,C6384,C6468,C6537,C6613,C6707,C6808,C6927,C7046,C7137,C7217,C7292,C7382,C7450,C754,C7629,C772,C7797,C7868,C7948,C8037,C8114,C8186,C8277,C8361,C8439,C8519,C8646,C874,C8822,C8908,C8979,C9059,C9184,C9271,C9350,C9445,C9552,C9641,C9761,C9814,C99,C9992}'::text,
	'correlation', '0.0027036716'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'attname', 'created_at',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '8'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{"2024-01-01 00:07:59.320826+00","2024-01-07 23:09:25.837707+00","2024-01-13 22:04:11.024708+00","2024-01-20 19:22:51.781943+00","2024-01-27 10:59:18.000279+00","2024-02-03 10:34:26.211134+00","2024-02-10 08:53:43.979866+00","2024-02-17 18:08:03.68066+00","2024-02-24 20:54:06.530756+00","2024-03-04 01:03:45.659732+00","2024-03-11 03:05:53.007355+00","2024-03-18 07:17:02.158887+00","2024-03-26 01:51:18.402344+00","2024-04-02 06:42:37.950887+00","2024-04-09 06:40:56.287451+00","2024-04-16 05:14:30.718465+00","2024-04-23 09:07:47.604922+00","2024-04-30 09:40:53.097509+00","2024-05-07 04:46:07.657436+00","2024-05-14 02:37:17.830099+00","2024-05-20 16:37:48.749402+00","2024-05-27 13:47:06.521744+00","2024-06-03 15:12:29.390769+00","2024-06-11 12:02:20.472263+00","2024-06-18 06:09:28.921473+00","2024-06-25 10:13:54.952716+00","2024-07-02 10:46:55.12815+00","2024-07-09 05:48:26.184044+00","2024-07-16 09:54:55.073326+00","2024-07-23 04:02:03.313857+00","2024-07-30 01:42:48.752083+00","2024-08-05 16:12:34.028961+00","2024-08-13 01:50:28.295424+00","2024-08-19 18:59:26.345757+00","2024-08-27 08:08:24.199522+00","2024-09-02 20:02:21.923103+00","2024-09-09 18:55:28.759136+00","2024-09-16 21:06:22.03253+00","2024-09-24 11:17:25.275225+00","2024-10-01 17:01:51.204067+00","2024-10-08 21:29:54.773028+00","2024-10-16 03:24:59.420289+00","2024-10-22 22:54:24.031225+00","2024-10-30 02:00:58.775613+00","2024-11-06 04:24:54.268993+00","2024-11-13 11:37:10.121572+00","2024-11-20 13:05:41.798149+00","2024-11-28 06:21:24.567164+00","2024-12-05 10:01:24.341954+00","2024-12-11 19:46:53.553929+00","2024-12-18 18:35:31.19824+00","2024-12-25 02:55:47.582784+00","2024-12-31 11:33:45.373961+00","2025-01-07 09:54:53.102133+00","2025-01-14 04:21:58.905795+00","2025-01-20 18:45:27.35082+00","2025-01-27 19:33:25.044807+00","2025-02-04 03:19:23.494962+00","2025-02-11 07:33:44.563362+00","2025-02-18 01:13:13.145577+00","2025-02-24 22:34:18.825861+00","2025-03-04 06:11:03.879493+00","2025-03-11 17:30:30.583233+00","2025-03-19 00:43:12.328085+00","2025-03-25 05:24:37.931947+00","2025-04-01 13:51:47.801086+00","2025-04-08 12:46:49.679924+00","2025-04-15 07:05:45.541343+00","2025-04-22 07:41:29.95347+00","2025-04-28 22:59:05.147907+00","2025-05-05 16:46:25.492708+00","2025-05-12 21:59:04.992849+00","2025-05-19 00:06:57.58328+00","2025-05-25 23:13:54.379753+00","2025-06-01 20:12:21.126959+00","2025-06-09 03:29:00.268955+00","2025-06-16 11:17:41.381645+00","2025-06-23 14:36:06.59839+00","2025-06-30 17:18:23.466352+00","2025-07-07 14:08:25.070198+00","2025-07-15 01:36:04.157286+00","2025-07-22 20:05:06.513257+00","2025-07-30 12:42:23.599055+00","2025-08-05 22:25:57.511764+00","2025-08-12 08:52:18.843986+00","2025-08-19 01:11:22.8522+00","2025-08-25 08:05:50.029994+00","2025-09-01 03:20:26.363736+00","2025-09-08 09:50:06.189032+00","2025-09-15 17:12:20.743904+00","2025-09-23 01:03:05.018337+00","2025-09-29 18:24:28.64969+00","2025-10-06 23:29:29.61432+00","2025-10-14 06:37:16.756685+00","2025-10-21 01:50:14.506147+00","2025-10-28 02:07:17.778682+00","2025-11-03 19:21:28.628517+00","2025-11-10 21:32:44.38798+00","2025-11-17 13:43:43.925241+00","2025-11-24 07:01:08.827377+00","2025-11-30 23:35:41.573205+00"}'::text,
	'correlation', '0.0004810801'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'attname', 'customer_id',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '8'::integer,
	'n_distinct', '-0.1301155'::real,
	'histogram_bounds', '{8,3065,6051,8896,12166,15179,17802,21023,24044,26894,29770,32560,35594,38726,41753,44921,47655,50560,53595,56560,59386,62214,65311,68076,70822,73988,77038,80197,83153,86205,89181,92111,95367,98422,101942,104942,107731,110936,113633,116525,119218,122428,125436,128096,131354,134229,137366,140068,143236,146132,149138,152164,154851,157857,160837,164117,167102,169926,172908,176076,179022,182174,185234,188206,191206,194268,196982,200065,203529,206617,209353,212337,215077,218061,221192,224446,227175,230105,233281,236428,239467,242418,245492,248529,251455,254447,257424,260719,263959,266537,269580,272573,275960,278922,281890,285050,288148,291113,293964,297109,299998}'::text,
	'correlation', '-0.0039038775'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'attname', 'id',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '8'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{33,18864,37772,57437,77024,97498,118192,136874,156046,177109,195424,213405,233570,252992,272194,292352,313801,333367,352793,372453,392259,413306,432301,452665,471977,491965,511483,532140,551311,571106,591757,611707,631411,651229,670555,691494,713438,735007,755535,776239,795748,815683,836242,856402,875916,895686,917466,938243,957291,976335,993934,1012967,1033526,1051641,1070951,1090825,1113791,1134338,1154440,1174191,1194721,1216676,1234469,1255441,1275278,1294286,1314294,1333825,1354631,1375481,1396098,1415459,1434418,1455482,1475685,1495835,1515715,1536832,1557232,1577466,1596376,1615027,1635563,1656773,1676228,1696465,1716101,1737215,1756895,1778345,1799517,1819445,1838692,1858396,1879486,1899426,1920137,1940001,1960315,1977984,1999990}'::text,
	'correlation', '1'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'attname', 'status',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '9'::integer,
	'n_distinct', '4'::real,
	'most_common_vals', '{delivered,pending,refunded,fraud_review}'::text,
	'most_common_freqs', '{0.9556,0.0391,0.0048666666,0.00043333333}'::real[],
	'correlation', '0.91725546'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'attname', 'tenant_id',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '4'::integer,
	'n_distinct', '2000'::real,
	'most_common_vals', '{1,1388,612,727,1080,675,880,1243,1300,76,312,686,1099,1533,1742,1959}'::text,
	'most_common_freqs', '{0.39503333,0.00073333335,0.00066666666,0.00066666666,0.00066666666,0.00063333334,0.00063333334,0.00063333334,0.00063333334,0.0006,0.0006,0.0006,0.0006,0.0006,0.0006,0.0006}'::real[],
	'histogram_bounds', '{2,23,44,64,84,103,124,146,165,186,205,228,248,270,288,308,331,350,371,391,412,431,454,476,498,517,535,554,573,592,614,635,653,672,692,711,733,753,772,790,812,829,849,869,890,912,930,949,965,986,1006,1025,1042,1062,1079,1098,1118,1137,1157,1178,1200,1222,1240,1261,1281,1301,1322,1341,1359,1377,1399,1419,1440,1461,1479,1497,1516,1539,1560,1580,1598,1617,1639,1660,1682,1700,1720,1736,1757,1775,1795,1817,1833,1852,1872,1897,1918,1938,1957,1980,2000}'::text,
	'correlation', '0.15757'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders',
	'attname', 'total',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '6'::integer,
	'n_distinct', '29865'::real,
	'most_common_vals', '{132.59}'::text,
	'most_common_freqs', '{0.00026666667}'::real[],
	'histogram_bounds', '{0.00,3.19,6.21,9.12,11.92,15.05,17.93,20.60,24.03,27.10,30.10,33.12,36.28,39.52,42.88,45.78,48.58,51.51,54.43,57.27,60.17,62.93,65.60,68.40,71.49,74.58,77.81,80.73,83.46,86.20,89.18,92.37,94.92,97.78,100.86,104.07,107.22,110.48,113.37,116.09,118.93,121.94,124.64,127.78,130.77,133.74,136.90,139.75,142.98,145.76,148.84,151.91,154.83,157.98,161.16,163.89,166.73,169.47,172.44,175.46,178.57,181.81,184.79,187.87,190.96,194.47,197.47,200.70,203.78,206.86,209.81,212.52,215.56,218.35,221.11,224.26,227.16,230.17,233.19,236.29,239.33,242.47,245.55,248.90,251.97,254.73,257.63,260.88,263.89,267.01,270.08,272.99,276.12,279.06,281.85,285.10,288.15,290.88,294.03,296.97,299.99}'::text,
	'correlation', '0.0020941708'::real
);


--
-- Statistics for Name: tenants; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'tenants',
	'relpages', '13'::integer,
	'reltuples', '2000'::real,
	'relallvisible', '13'::integer,
	'relallfrozen', '13'::integer
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'tenants',
	'attname', 'id',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '4'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{1,20,40,60,80,100,120,140,160,180,200,220,240,260,280,300,320,340,360,380,400,420,440,460,480,500,520,540,560,580,600,620,640,660,680,700,720,740,760,780,800,820,840,860,880,900,920,940,960,980,1000,1020,1040,1060,1080,1100,1120,1140,1160,1180,1200,1220,1240,1260,1280,1300,1320,1340,1360,1380,1400,1420,1440,1460,1480,1500,1520,1540,1560,1580,1600,1620,1640,1660,1680,1700,1720,1740,1760,1780,1800,1820,1840,1860,1880,1900,1920,1940,1960,1980,2000}'::text,
	'correlation', '1'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'tenants',
	'attname', 'name',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '10'::integer,
	'n_distinct', '-1'::real,
	'histogram_bounds', '{tenant1,tenant1015,tenant1033,tenant1051,tenant107,tenant1088,tenant1105,tenant1123,tenant1141,tenant116,tenant1178,tenant1196,tenant1213,tenant1231,tenant125,tenant1268,tenant1286,tenant1303,tenant1321,tenant134,tenant1358,tenant1376,tenant1394,tenant1411,tenant143,tenant1448,tenant1466,tenant1484,tenant1501,tenant152,tenant1538,tenant1556,tenant1574,tenant1592,tenant161,tenant1628,tenant1646,tenant1664,tenant1682,tenant170,tenant1718,tenant1736,tenant1754,tenant1772,tenant1790,tenant1808,tenant1826,tenant1844,tenant1862,tenant1880,tenant1899,tenant1916,tenant1934,tenant1952,tenant1970,tenant1989,tenant205,tenant223,tenant241,tenant26,tenant278,tenant296,tenant313,tenant331,tenant35,tenant368,tenant386,tenant403,tenant421,tenant44,tenant458,tenant476,tenant494,tenant511,tenant53,tenant548,tenant566,tenant584,tenant601,tenant62,tenant638,tenant656,tenant674,tenant692,tenant71,tenant728,tenant746,tenant764,tenant782,tenant80,tenant818,tenant836,tenant854,tenant872,tenant890,tenant908,tenant926,tenant944,tenant962,tenant980,tenant999}'::text,
	'correlation', '-0.38968256'::real
);
SELECT * FROM pg_catalog.pg_restore_attribute_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'tenants',
	'attname', 'plan',
	'inherited', 'f'::boolean,
	'null_frac', '0'::real,
	'avg_width', '5'::integer,
	'n_distinct', '2'::real,
	'most_common_vals', '{free,enterprise}'::text,
	'most_common_freqs', '{0.9,0.1}'::real[],
	'correlation', '0.8186477'::real
);


--
-- Statistics for Name: coupons_pkey; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'coupons_pkey',
	'relpages', '94'::integer,
	'reltuples', '20000'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: customers_email_idx; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers_email_idx',
	'relpages', '2610'::integer,
	'reltuples', '300000'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: customers_pkey; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers_pkey',
	'relpages', '825'::integer,
	'reltuples', '300000'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: customers_tenant_idx; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'customers_tenant_idx',
	'relpages', '322'::integer,
	'reltuples', '300000'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: order_items_order_idx; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'order_items_order_idx',
	'relpages', '10970'::integer,
	'reltuples', '4e+06'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: order_items_sku_idx; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'order_items_sku_idx',
	'relpages', '3959'::integer,
	'reltuples', '4e+06'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: orders_customer_idx; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders_customer_idx',
	'relpages', '3412'::integer,
	'reltuples', '2e+06'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: orders_pkey; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders_pkey',
	'relpages', '5486'::integer,
	'reltuples', '2e+06'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: orders_status_idx; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders_status_idx',
	'relpages', '1588'::integer,
	'reltuples', '2e+06'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: orders_tenant_created_idx; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'orders_tenant_created_idx',
	'relpages', '9927'::integer,
	'reltuples', '2e+06'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- Statistics for Name: tenants_pkey; Type: STATISTICS DATA; Schema: public; Owner: -
--

SELECT * FROM pg_catalog.pg_restore_relation_stats(
	'version', '180007'::integer,
	'schemaname', 'public',
	'relname', 'tenants_pkey',
	'relpages', '8'::integer,
	'reltuples', '2000'::real,
	'relallvisible', '0'::integer,
	'relallfrozen', '0'::integer
);


--
-- PostgreSQL database dump complete
--

\unrestrict stuntdb

