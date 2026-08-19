/*
This bundle adapts STAT6250-01_w17-team-7_project1_data_analysis_by_MS.sas.

That file addresses per-player research questions (average shot clock,
average points type, average dribbles) against a SHOT_analytic_file dataset
that the team built via %include of
STAT6250-01_w17-team-7_project1_data_preparation.sas.

[Jenner adaptation] %include of the sibling file, and that file's own PROC
HTTP fetch of shot_logs.csv from a GitHub raw URL, are replaced below with a
small inline DATALINES block holding a 28-row real excerpt of the team's own
shot_logs.csv (7 players, 4 shots each) -- followed by the same RETAIN/KEEP
DATA step the team's data-preparation file uses to build SHOT_analytic_file.
The three PROC MEANS/PROC PRINT blocks below are unchanged from the MS
analysis file.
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



title1 'Research question: what is the average time between shots for each player?';
title2 'Rationale: It is desired to see what is the average time between shots for each player, that is the time between any consecutive shots for each player.';
footnote1 'Calculate the mean for all the GAME_CLOCK';
footnote2 'The end result is calculated based on the sample dataset in this bundle.';
footnote3 'The avg_t can be compared to any single GAME_CLOCK data point separately.';

*
Methodology: take the average SHOT_CLOCK for each player.
compare the average to each individual player.
Note: See Chapter 2, and 3 for Proc, and Proc mean commands.
;

proc means data=SHOT_analytic_file noprint;
    var SHOT_CLOCK;
    class player_name;
    output out= avg_t_bwn_shots_for_each_player;
run;

proc print noobs data=avg_t_bwn_shots_for_each_player(obs=5);
run;

title;
footnote;

title1 'Research question: what is the average points type for each player?';
title2 "Rationale: It is desired to review performance of each player based on their points type per game";
footnote1 'Calculate the mean for PTS_TYPE data.';
footnote2 'Total number of shots for each player is displayed.';
footnote3 'Result can be compared amongst all players.';

*
Methodology: Take the sum of shots for each player compare this value between all the players
Note: See Chapter 2, and 3 for Proc, and Proc mean commands
;

proc means data=SHOT_analytic_file noprint;
	var PTS_TYPE;
	class player_name;
	output out= sum_of_points_of_each_player;

run;

proc print noobs data=sum_of_points_of_each_player(obs=5);
run;

title;
footnote;

title1 'Research question: what is the average shot dribbles per player, per game?';
title2 'Rationale: It is desired to calculate the average dribbles before any shot per player, per game.';
footnote1 'Calculate the mean for DRIBBLES.';
footnote2 'Average of dribbles for each player is displayed.';
footnote3 'Result can be compared amongst all players.';
*
Methodology: take the average of dribbles for each player.
Note: See Chapter 2, and 3 for Proc, and Proc mean commands.
;
proc means data=SHOT_analytic_file noprint;
	var DRIBBLES;
	class player_name;
	output out= avg_of_dribbles_for_each_player;
run;

proc print noobs data= avg_of_dribbles_for_each_player(obs=5);
run;

title;
footnote;
