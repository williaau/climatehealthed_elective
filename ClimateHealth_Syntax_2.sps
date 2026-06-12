* Encoding: UTF-8.
*Climate Health Project.
*Post-Assessment Results.
********************************
    
********************************
Clean Data
********************************.

*Clean the demographic variables.

FREQUENCIES
college
program
gradyear
precourse.

RECODE college
("College of Medicine"=1)
("College of Nursing"=2)
("College of Graduate Studies"=3)
("College of Health Professions"=4)
("External to Upstate"=5)
(ELSE=SYSMIS)
 INTO college_n.

VALUE LABELS college_n
 1 "College of Medicine"
 2 "College of Nursing"
 3 "College of Graduate Studies"
 4 "College of Health Professions"
 5 "External to Upstate".

VARIABLE LEVEL college_n (NOMINAL).

EXECUTE.

DESCRIPTIVES college_n.
FREQUENCIES college_n.
CODEBOOK college_n.

*Program.
RECODE program
 ("MPH"=1)
 ("MD/MPH"=2)
 ("MD"=3)
 ("RN"=4)
 ("DNP"=5)
 ("DPT"=6)
 ("PhD"=7)
 ("Bachelor's Degree"=8)
 ("Other Master Degree not listed here"=9)
 ("Other"=10)
 (ELSE=SYSMIS)
 INTO program_n.

VALUE LABELS program_n
 1 "MPH"
 2 "MD/MPH"
 3 "MD"
 4 "RN"
 5 "DNP"
 6 "DPT"
 7 "PhD"
 8 "Bachelor's"
 9 "Other Master's"
 10 "Other".

VARIABLE LEVEL program_n (NOMINAL).

EXECUTE.

DESCRIPTIVES program_n.
FREQUENCIES program_n.
CODEBOOK program_n.

* Graduation Year.
RECODE gradyear
 ("2026"=2026)
 ("2027"=2027)
 ("2028"=2028)
 ("2029"=2029)
 ("2030"=2030)
 ("2031"=2031)
 (ELSE=SYSMIS)
 INTO gradyear_n.

VARIABLE LEVEL gradyear_n (ORDINAL).

EXECUTE.

DESCRIPTIVES gradyear_n.
FREQUENCIES gradyear_n.
CODEBOOK gradyear_n.

* Prior climate / environmental course (Yes / No.
RECODE priorcourse
    ("Yes"=1)
    ("No"=0)
    ("Unsure"=2)
    (ELSE=SYSMIS)
    INTO priorcourse_n.

VALUE LABELS priorcourse
 0 "No"
 1 "Yes"
 2 "Unsure".

VARIABLE LEVEL priorcourse_n (NOMINAL).

EXECUTE.

*Check.
FREQUENCIES college_n program_n gradyear_n priorcourse_n.


frequencies knowledge1.


DO REPEAT s =
  knowledge1 knowledge2 knowledge3 knowledge4 knowledge5 knowledge6
  attitude1 attitude2 attitude3 attitude4 attitude5
  behaviors1 behaviors2 behaviors3 behaviors4 behaviors5
  confidence1 confidence2 confidence3 confidence4 confidence5
  competence1 competence2 competence3 competence4 competence5
  inter1 inter2 inter3 inter4 inter5
 /n =
  knowledge1_n knowledge2_n knowledge3_n knowledge4_n knowledge5_n knowledge6_n
  attitude1_n attitude2_n attitude3_n attitude4_n attitude5_n
  behaviors1_n behaviors2_n behaviors3_n behaviors4_n behaviors5_n
  confidence1_n confidence2_n confidence3_n confidence4_n confidence5_n
  competence1_n competence2_n competence3_n competence4_n competence5_n
  inter1_n inter2_n inter3_n inter4_n inter5_n.

  RECODE s
    ("Strongly Disagree"=1)
    ("Disagree"=2)
    ("Neither Agree or Disagree"=3)
    ("Neither agree nor disagree"=3)
    ("Neither"=3)
    ("Agree"=4)
    ("Strongly Agree"=5)
    ("Strongly agree"=5)
    ("Strongly disagree"=1)
    (""=SYSMIS)
    (" " =SYSMIS)
    (ELSE=SYSMIS)
    INTO n.
END REPEAT.

EXECUTE.


VALUE LABELS
  knowledge1_n TO knowledge6_n
  attitude1_n TO attitude5_n
  behaviors1_n TO behaviors5_n
  confidence1_n TO confidence5_n
  competence1_n TO competence5_n
  inter1_n TO inter5_n
  1 "Strongly Disagree"
  2 "Disagree"
  3 "Neither agree nor disagree"
  4 "Agree"
  5 "Strongly Agree".

EXECUTE.

VARIABLE LEVEL
  knowledge1_n TO knowledge6_n (ORDINAL)
  attitude1_n TO attitude5_n (ORDINAL)
  behaviors1_n TO behaviors5_n (ORDINAL)
  confidence1_n TO confidence5_n (ORDINAL)
  competence1_n TO competence5_n (ORDINAL)
  inter1_n TO inter5_n (ORDINAL).


FREQUENCIES
  knowledge1_n TO knowledge6_n
  attitude1_n TO attitude5_n
  behaviors1_n TO behaviors5_n
  confidence1_n TO confidence5_n
  competence1_n TO competence5_n
  inter1_n TO inter5_n.


COMPUTE Knowledge_Mean   = MEAN.6(knowledge1_n,knowledge2_n,knowledge3_n,knowledge4_n,knowledge5_n,knowledge6_n).
COMPUTE Attitudes_Mean   = MEAN.5(attitude1_n,attitude2_n,attitude3_n,attitude4_n,attitude5_n).
COMPUTE Behaviors_Mean   = MEAN.5(behaviors1_n,behaviors2_n,behaviors3_n,behaviors4_n,behaviors5_n).
COMPUTE Confidence_Mean  = MEAN.5(confidence1_n,confidence2_n,confidence3_n,confidence4_n,confidence5_n).
COMPUTE Competence_Mean  = MEAN.5(competence1_n,competence2_n,competence3_n,competence4_n,competence5_n).
COMPUTE IPE_Mean         = MEAN.5(inter1_n,inter2_n,inter3_n,inter4_n,inter5_n).

VARIABLE LABELS
  Knowledge_Mean  "Knowledge domain mean (1–5)"
  Attitudes_Mean  "Attitudes domain mean (1–5)"
  Behaviors_Mean  "Behaviors domain mean (1–5)"
  Confidence_Mean "Confidence domain mean (1–5)"
  Competence_Mean "Competence domain mean (1–5)"
  IPE_Mean        "Interprofessional domain mean (1–5)".

VARIABLE LEVEL
  Knowledge_Mean Attitudes_Mean Behaviors_Mean Confidence_Mean Competence_Mean IPE_Mean (SCALE).

EXECUTE.

DESCRIPTIVES
  Knowledge_Mean Attitudes_Mean Behaviors_Mean Confidence_Mean Competence_Mean IPE_Mean
 /STATISTICS=MEAN STDDEV MIN MAX.


LIST recordid Knowledge_Mean Attitudes_Mean Behaviors_Mean Confidence_Mean Competence_Mean IPE_Mean
  /CASES=FROM 1 TO 5.


T-TEST PAIRS=
 Knowledge_Pre WITH Knowledge_Post
 /CRITERIA=CI(.95).













