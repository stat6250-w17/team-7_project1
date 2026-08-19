/*
This bundle adapts STAT6250-01_w17-team-7_project1_data_analysis_by_EB.sas.

That file addresses several research questions about NBA shooters and
defenders against a SHOT_analytic_file dataset that the team built via
%include of STAT6250-01_w17-team-7_project1_data_preparation.sas (assumed to
sit in the same directory).

[Jenner adaptation] %include of a sibling file, and that file's own PROC HTTP
fetch of shot_logs.csv from a GitHub raw URL, are replaced below with a small
inline DATALINES block holding a 28-row real excerpt of the team's own
shot_logs.csv (7 players, 4 shots each) -- followed by the same RETAIN/KEEP
DATA step the team's data-preparation file uses to build SHOT_analytic_file.
Everything below that point -- the PROC LOGISTIC model, the best-shooter
PROC MEANS/PROC SORT/PROC PRINT, and the best-defender PROC MEANS/PROC
SORT/PROC PRINT -- is unchanged from the EB analysis file.
*/

data SHOT_raw;
	infile datalines dlm='|' dsd missover;
	input
		GAME_ID
		MATCHUP :$32.
		LOCATION :$1.
		W :$1.
		FINAL_MARGIN
		SHOT_NUMBER
		PERIOD
		GAME_CLOCK :$8.
		SHOT_CLOCK
		DRIBBLES
		TOUCH_TIME
		SHOT_DIST
		PTS_TYPE
		SHOT_RESULT :$8.
		CLOSEST_DEFENDER :$24.
		CLOSEST_DEFENDER_PLAYER_ID
		CLOSE_DEF_DIST
		FGM
		PTS
		player_name :$20.
		player_id
	;
	datalines;
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|1|1|1:09|10.8|2|1.9|7.7|2|made|Anderson, Alan|101187|1.3|1|2|brian roberts|203148
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|2|1|0:14|3.4|0|0.8|28.2|3|missed|Bogdanovic, Bojan|202711|6.1|0|0|brian roberts|203148
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|3|1|0:00|.|3|2.7|10.1|2|missed|Bogdanovic, Bojan|202711|0.9|0|0|brian roberts|203148
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|4|2|11:47|10.3|2|1.9|17.2|2|missed|Brown, Markel|203900|3.4|0|0|brian roberts|203148
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|1|3|2:52|22.8|0|0.0|2.7|2|made|Young, Thaddeus|201152|4.3|1|2|bismack biyombo|202687
21400890|MAR 03, 2015 - CHA vs. LAL|H|W|1|1|4|8:24|9.9|1|1.9|8.4|2|missed|Lin, Jeremy|202391|2.0|0|0|bismack biyombo|202687
21400882|MAR 01, 2015 - CHA @ ORL|A|W|15|1|1|1:42|4.0|0|1.0|17.3|2|missed|Dedmon, Dewayne|203473|6.2|0|0|bismack biyombo|202687
21400882|MAR 01, 2015 - CHA @ ORL|A|W|15|2|2|11:28|8.2|2|3.0|3.2|2|made|Harkless, Maurice|203090|1.4|1|2|bismack biyombo|202687
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|1|1|11:27|10.9|1|2.2|8.7|2|missed|Plumlee, Mason|203486|1.7|0|0|al jefferson|2744
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|2|1|10:51|14.3|0|1.0|15.6|2|made|Anderson, Alan|101187|4.2|1|2|al jefferson|2744
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|3|1|8:06|9.7|0|0.7|8.4|2|made|Lopez, Brook|201572|5.3|1|2|al jefferson|2744
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|4|1|7:03|10.6|0|0.8|4.9|2|made|Johnson, Joe|2207|6.4|1|2|al jefferson|2744
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|1|2|10:51|12.5|0|0.9|21.9|2|missed|Young, Thaddeus|201152|10.3|0|0|cody zeller|203469
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|2|2|9:56|4.8|1|1.4|12.3|2|missed|Young, Thaddeus|201152|1.6|0|0|cody zeller|203469
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|3|2|9:53|23.4|0|0.5|4.1|2|made|Jack, Jarrett|101127|2.6|1|2|cody zeller|203469
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|4|3|2:53|23.8|1|7.1|1.3|2|missed|Young, Thaddeus|201152|1.9|0|0|cody zeller|203469
21400902|MAR 04, 2015 - MIN vs. DEN|H|L|-15|1|1|1:24|15.4|0|0.8|20.3|2|made|Nelson, Jameer|2749|2.8|1|2|gary neal|202390
21400902|MAR 04, 2015 - MIN vs. DEN|H|L|-15|2|1|0:27|20.2|1|1.4|26.3|3|missed|Nelson, Jameer|2749|3.4|0|0|gary neal|202390
21400902|MAR 04, 2015 - MIN vs. DEN|H|L|-15|3|1|0:02|0.7|4|4.8|24.9|3|missed|Barton, Will|203115|3.2|0|0|gary neal|202390
21400902|MAR 04, 2015 - MIN vs. DEN|H|L|-15|4|2|8:50|10.0|0|1.0|20.3|2|missed|Barton, Will|203115|2.2|0|0|gary neal|202390
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|1|1|9:33|8.8|2|2.0|15.4|2|missed|Williams, Deron|101114|2.7|0|0|gerald henderson|201945
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|2|1|2:31|5.9|0|0.7|20.0|3|missed|Anderson, Alan|101187|1.8|0|0|gerald henderson|201945
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|3|2|2:27|8.0|0|0.8|16.3|2|made|Williams, Deron|101114|5.7|1|2|gerald henderson|201945
21400899|MAR 04, 2015 - CHA @ BKN|A|W|24|4|2|1:24|0.6|1|1.8|15.9|2|missed|Bogdanovic, Bojan|202711|0.7|0|0|gerald henderson|201945
21400643|JAN 23, 2015 - CHA @ CLE|A|L|-39|1|1|10:38|5.8|3|3.2|3.5|2|made|Love, Kevin|201567|0.3|1|2|kemba walker|202689
21400643|JAN 23, 2015 - CHA @ CLE|A|L|-39|2|1|10:08|17.5|0|0.9|23.9|3|made|Irving, Kyrie|202681|4.9|1|3|kemba walker|202689
21400643|JAN 23, 2015 - CHA @ CLE|A|L|-39|3|1|8:54|16.4|9|7.8|25.2|3|missed|Irving, Kyrie|202681|3.2|0|0|kemba walker|202689
21400643|JAN 23, 2015 - CHA @ CLE|A|L|-39|4|1|7:34|21.3|4|3.9|1.9|2|missed|Smith, J.R.|2747|3.5|0|0|kemba walker|202689
;
run;

* check raw SHOT dataset for duplicates with respect to its composite key;
proc sort nodupkey data=SHOT_raw dupout=SHOT_raw_dups out=_null_;
	by GAME_ID SHOT_NUMBER;
run;

*build analytic dataset from SHOTLOG dataset with the least number of columns
and minimal cleaning/transformation needed to address research questions in
corresponding data-analysis files;

data SHOT_analytic_file;
	retain
		SHOT_CLOCK
		DRIBBLES
		TOUCH_TIME
		SHOT_DIST
		PTS
		SHOT_RESULT
		CLOSEST_DEFENDER
		CLOSE_DEF_DIST
		FGM
		PLAYER_NAME
		GAME_CLOCK
		PTS_TYPE
	;
	keep
		SHOT_CLOCK
		DRIBBLES
		TOUCH_TIME
		SHOT_DIST
		PTS
		SHOT_RESULT
		CLOSEST_DEFENDER
		CLOSE_DEF_DIST
		FGM
		PLAYER_NAME
		GAME_CLOCK
		PTS_TYPE
	;
	set SHOT_raw;
run;



title1 'Research Question: What factors significantly correlate with making a shot?';
title2 'Rationale: Want to understand what are biggest factors in a good shot. These are factors that shooters should ensure they have when attempting a shot.';
footnote1 'A logit regression is used with the descending option to model made shots (1).';
footnote2 'All of the independent variables are significant and we can learn from their coefficient whether they are positively or negatively correlated.';
footnote3 'Example: For every one unit increase in SHOT_CLOCK, the log odds of making the shot increases by 0.0154.';

*
Methodology: Use PROC LOGISTIC to compute a simple binary regession model
with these factors: SHOT_CLOCK, DRIBBLES, TOUCH_TIME, SHOT_DIST,
CLOSE_DEF_DIST as they relate to made field goals (FGM).
;

proc logistic data=SHOT_analytic_file descending;
    model FGM = SHOT_CLOCK DRIBBLES TOUCH_TIME SHOT_DIST CLOSE_DEF_DIST;
run;

title;
footnote;

title1 'Research Question: Who is the best shooter in the NBA?';
title2 'Rationale: Want to see who deserves the most praise and recognition in terms of their shooting percentage.';
footnote1 'The shooter with best field goal percentage is displayed. His average shot distance and number of shots is also shown.';
footnote2 'A shooter typically takes most of his shots from outside the key and does not get many dunks or lobs.';
footnote3 'A filter is used to select players with more than 3 shot attempts in this sample. In the full dataset the team used a 99-shot, 7.5-foot filter -- scaled down here to fit a 28-row sample.';

*
Methodolgy: Compute the mean shooting percentage for all players and sort in
descending order. Select the top player.
Note: See Lesson 11 in SAS Essentials
;
proc means data=SHOT_analytic_file noprint;
    var FGM SHOT_DIST;
    class player_name;
	output out=SHOT_fg_perc_by_player mean=fg_perc shot_dist_avg n=num_shots;
run;

proc sort data=SHOT_fg_perc_by_player;
    by descending fg_perc;
run;

proc print noobs data=SHOT_fg_perc_by_player(obs=1);
    id player_name;
	var fg_perc shot_dist_avg num_shots;
	where num_shots > 3;
run;

title;
footnote;


title1 'Research Question: Who is the best defender in the NBA?';
title2 'Rationale: Want to see who deserves the most praise and recognition based on their ability to make oppenents miss shots.';
footnote1 'The defender with the lowest field goal percentage for oppenents is displayed. His number of defensive plays is shown as well.';
footnote2 'In the full dataset the team filtered on more than 99 defended shots; scaled down to 1 here to fit a 28-row sample.';

*
Methodolgy: Compute the opponent's shooting percentage for all defenders and
sort in descending order. Select the top player.
Note: See Lesson 11 in SAS Essentials
;
proc means data=SHOT_analytic_file noprint;
    var FGM;
    class CLOSEST_DEFENDER;
	output out=SHOT_fg_perc_by_def_player mean=fg_perc_def n=num_defends;
run;

proc sort data=SHOT_fg_perc_by_def_player;
    by fg_perc_def;
run;

proc print noobs data=SHOT_fg_perc_by_def_player(obs=1);
    id CLOSEST_DEFENDER;
	var fg_perc_def num_defends;
	where num_defends > 1;
run;

title;
footnote;
