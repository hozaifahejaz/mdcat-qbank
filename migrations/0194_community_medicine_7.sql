-- PGET Paper I and FCPS Part 1: Community Medicine, Epidemiology, 20 questions (CMD-0121 to CMD-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0121', 'Community Medicine', 'Epidemiology', 'Causation', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A new observational study reports an association between a dietary factor and colorectal cancer. Which of Bradford Hill''s considerations, if satisfied, would most strengthen the argument that the association is causal?', '["A very small p value, which establishes causation statistically", "A large sample size, which eliminates confounding", "Publication in a high-impact journal, which guarantees validity", "A clear dose-response gradient, with risk rising progressively across levels of intake", "The absence of any biological explanation, which shows the finding is novel"]', 3, 3, '## Bradford Hill''s considerations

| Consideration | Meaning |
|---|---|
| Strength | a large effect is less easily explained by bias |
| Consistency | repeated in different populations, by different investigators and methods |
| Specificity | one exposure, one outcome; weak and often absent in real causes |
| **Temporality** | the exposure precedes the outcome: the only **necessary** criterion |
| **Biological gradient (dose-response)** | risk changes progressively with the level of exposure |
| Plausibility | a credible biological mechanism |
| Coherence | fits with other knowledge of the disease |
| Experiment | removing the exposure reduces the disease |
| Analogy | similar exposures cause similar effects |

A dose-response gradient is persuasive because it is difficult for most forms of confounding or bias to produce a smooth monotonic gradient across several exposure levels, whereas a single dichotomous association is easily so produced.

```flow
Lowest intake -> baseline risk
Low -> slightly raised
Medium -> higher
High -> highest
=> a gradient, hard to explain by chance or simple bias
```

> Key point: temporality is the only criterion that must be met. All the others, including the gradient, strengthen or weaken the argument but none is sufficient alone, and Hill himself insisted they were viewpoints for judgement, not a checklist to be scored.

## Why the others in Hill''s list are weaker than they look

| Criterion | Caveat |
|---|---|
| Specificity | most real causes have many effects: smoking causes a dozen diseases |
| Plausibility | limited by what is currently known; many true causes were implausible when discovered |
| Analogy | easily abused, since almost any analogy can be constructed |
| Strength | a weak association can still be causal, as with passive smoking |

## What a p value and a large sample do and do not do

| | Addresses | Does not address |
|---|---|---|
| Small p value | the role of chance | bias, confounding, reverse causation |
| Large sample | random error, so narrower confidence intervals | **systematic error**: a large biased study is precisely biased |

A very large study with an unmeasured confounder produces a tight confidence interval around the wrong answer, which is more dangerous than a small study that is honestly imprecise.

## The alternative explanations to exclude first

| Explanation | Assessed by |
|---|---|
| Chance | p value, confidence interval |
| Bias | critical appraisal of design and conduct |
| Confounding | adjustment, stratification, causal diagram |
| Reverse causation | temporality, lag analysis, excluding early outcomes |

Only once these are addressed does the Hill reasoning become relevant, which is why the order matters: first ask whether the association is real, then whether it is causal.', '{"0": "A p value addresses the role of chance alone. It says nothing about bias, confounding or reverse causation, and no p value, however small, establishes causation.\n\n**Would be correct if** the only competing explanation were random variation, which it almost never is in observational research.", "1": "A large sample reduces random error but does nothing about confounding, which is systematic. A large study with an unmeasured confounder yields a precise estimate of the wrong quantity.\n\n**Would be correct if** the concern were only statistical imprecision, where a larger sample is the remedy.", "2": "Journal prestige is not a criterion of validity, and findings in high-impact journals are retracted and refuted regularly. Appraisal must be of the study, not its venue.\n\n**Would be correct if** nothing: this is an appeal to authority, not evidence.", "4": "The absence of a mechanism weakens rather than strengthens a causal claim, although it does not refute it, since mechanisms are sometimes discovered later, as with smoking and lung cancer.\n\n**Would be correct if** the question asked which feature should make you more cautious about a causal interpretation."}'),
  ('CMD-0122', 'Community Medicine', 'Epidemiology', 'Lead time and length bias', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A screening programme reports that cancers detected by screening have a five-year survival of 80%, while those presenting symptomatically have 40%. Which biases must be excluded before concluding that screening prolongs life?', '["Recall bias and interviewer bias, which affect survival estimates", "Publication bias alone, which can be assessed with a funnel plot", "Confounding by age only, which can be removed by standardisation", "Lead time bias and length bias, together with selection bias and overdiagnosis; the valid endpoint is mortality in a randomised comparison, not survival from diagnosis", "No bias applies, since survival is an objective measure"]', 3, 3, '## The three biases that inflate screening survival

| Bias | Mechanism |
|---|---|
| **Lead time bias** | screening advances the date of diagnosis without changing the date of death, so survival measured from diagnosis is longer even if nothing was gained |
| **Length (length-time) bias** | slow-growing tumours spend longer in the detectable preclinical phase, so screening preferentially catches indolent disease with a better prognosis, while aggressive tumours arise and present between screens |
| **Overdiagnosis** | detection of disease that would never have caused symptoms or death; every such case counts as a cured cancer and inflates survival without benefiting anyone |

```flow
LEAD TIME
Unscreened:  onset ----------- symptoms --- death
             (survival measured from symptoms = short)
Screened:    onset --- detected ------------ death
             (survival measured from detection = long)
SAME DEATH DATE, longer apparent survival

LENGTH BIAS
Slow tumour: long detectable window -> likely to be screen-detected
Fast tumour: short window -> likely to present between screens
=> screened cases are systematically the better-prognosis ones
```

Add **selection bias**, because people who attend screening are healthier, better educated and more health conscious than those who do not, the healthy screenee effect.

> Key point: survival from diagnosis is not a valid measure of screening benefit, because screening changes the moment from which survival is counted and changes which cases are counted. The only valid endpoint is **disease-specific mortality in the whole population offered screening**, compared with a randomised unscreened group, with all-cause mortality as a check.

## Why all-cause mortality matters as a check

Disease-specific mortality can be distorted by misattribution of cause of death and by deaths caused by the investigation or treatment of screen-detected disease. Reporting all-cause mortality guards against a programme that reduces deaths from the target cancer while causing an equal number elsewhere.

## WHO (Wilson and Jungner) criteria for screening

| Criterion |
|---|
| The condition is an important health problem |
| Its natural history is understood, with a recognisable latent or early stage |
| A suitable test exists: valid, acceptable, safe |
| Facilities for diagnosis and treatment are available |
| Treatment at the early stage is **more effective** than later treatment |
| There is an agreed policy on whom to treat |
| The cost is balanced against the benefit |
| Case finding is a continuing process, not a one-off project |

The fifth criterion is the one most often unmet: early detection is pointless unless early treatment is better, which is why screening has succeeded for cervical cancer and failed for neuroblastoma and for lung cancer by chest radiograph.', '{"0": "Recall and interviewer bias arise in retrospective exposure ascertainment, chiefly in case-control studies. They do not explain a survival difference between screen-detected and symptomatic cancers.\n\n**Would be correct if** the study were a case-control investigation relying on participants'' memory of past exposures.", "1": "Publication bias affects the body of literature, not a single programme''s internal comparison, and a funnel plot is a tool for meta-analysis.\n\n**Would be correct if** the question concerned a systematic review of several screening trials, where small-study effects would be worth examining.", "2": "Age confounding is real and standardisation helps, but it is not the characteristic problem here. Lead time and length bias would persist after perfect age standardisation, because they arise from the timing and selection of diagnosis rather than from the age distribution.\n\n**Would be correct if** the screened and unscreened groups differed only in age distribution.", "4": "Survival is objectively measured but is measured **from diagnosis**, and that starting point is exactly what screening manipulates. Objectivity of measurement does not protect against a biased definition.\n\n**Would be correct if** nothing: this is the error that has sustained ineffective screening programmes for decades."}'),
  ('CMD-0123', 'Community Medicine', 'Epidemiology', 'Case definition and outbreak classification', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'During an outbreak investigation, why is a case definition stated in terms of clinical features, time, place and person, and what is the consequence of making it very narrow?', '["It is a legal requirement with no epidemiological purpose", "It makes case counting consistent between investigators; a very narrow definition is highly specific but misses mild and atypical cases, understating the outbreak and possibly missing its source", "A narrow definition increases sensitivity and finds more cases", "The definition should be changed for each investigator according to judgement", "Case definitions matter only for notifiable diseases"]', 1, 1, '## What a case definition contains

| Component | Example in a suspected typhoid outbreak |
|---|---|
| Clinical criteria | fever of 38 degrees C or more for 3 or more days with headache or abdominal pain |
| Laboratory criteria, if used | *Salmonella* Typhi isolated from blood |
| Time | onset between 1 and 30 November |
| Place | resident in or visiting union council X |
| Person | any age; sometimes restricted, such as children under 15 |

Standardising all four means that two investigators counting the same population arrive at the same number, which is what makes rates comparable between places and over time.

## The sensitivity-specificity trade-off

| Definition | Sensitivity | Specificity | Use |
|---|---|---|---|
| Broad: any fever in the area | high | low | early in an investigation, to find the full extent and generate hypotheses |
| Narrow: laboratory-confirmed only | low | high | later, to confirm the agent and for a precise analytical study |

```flow
Early outbreak: cast the net WIDE
-> find all possible cases, map the extent, find the source
Later: TIGHTEN the definition
-> confirmed cases only, for the analytical study and the report
```

Conventional categories reflect this directly:

| Category | Criteria |
|---|---|
| Suspected (possible) | clinical features only |
| Probable | clinical features plus an epidemiological link to a confirmed case or the source |
| Confirmed | laboratory confirmation |

> Key point: a definition that is too narrow at the start will miss the mild, early and atypical cases, understate the size of the outbreak, and may exclude precisely the cases that would have revealed the source. A definition that is too broad dilutes the analytical study with non-cases and can obscure a real association.

## Why the counts matter beyond the arithmetic

The attack rate, the epidemic curve and every food- or exposure-specific comparison depend on who is counted as a case. Changing the definition midway through, without recounting earlier cases to the same standard, produces an artificial change in the epidemic curve that can be mistaken for a real change in transmission.

## Completing the investigation

| Step after counting |
|---|
| Describe by time (epidemic curve), place (spot map) and person (age, sex, occupation) |
| Generate hypotheses about the source and mode of transmission |
| Test them with an analytical study: case-control, or a retrospective cohort if the exposed group is enumerable |
| Institute control measures, which need not wait for the analysis |
| Verify that the outbreak has ended: no new cases for two incubation periods |
| Communicate and write up, so the lesson is not lost |', '{"0": "Case definitions exist for epidemiological comparability. Legal notification requirements use them, but the purpose is scientific, and the definition is adjusted during an investigation for scientific reasons.\n\n**Would be correct if** nothing: the legal use is downstream of the epidemiological purpose.", "2": "The relationship is the opposite: a narrow definition is more **specific** and finds fewer cases. Sensitivity is increased by broadening the definition.\n\n**Would be correct if** the definition were broadened, which does raise sensitivity at the cost of specificity.", "3": "Individual judgement is precisely what the definition exists to remove. If each investigator applies their own criteria, the counts cannot be combined, compared or trusted.\n\n**Would be correct if** nothing: clinical judgement guides patient care, while a standardised definition governs counting.", "4": "Case definitions are needed for any investigation or surveillance activity, including outbreaks of conditions that are not notifiable, hospital infection surveillance and research.\n\n**Would be correct if** nothing: the need is universal wherever cases are counted."}'),
  ('CMD-0124', 'Community Medicine', 'Epidemiology', 'Incidence and prevalence', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Over a decade, a new treatment greatly prolongs survival in a chronic disease without affecting the number of new cases. What happens to the incidence and prevalence of the disease?', '["Both incidence and prevalence fall, because treatment is effective", "Incidence rises and prevalence falls", "Incidence unchanged, prevalence rises, because prevalence depends on incidence multiplied by average duration", "Both remain unchanged, since treatment does not alter disease occurrence", "Prevalence falls because treated patients are no longer counted as cases"]', 2, 2, '## The relationship

For a reasonably stable condition:

**Prevalence ≈ Incidence × average duration of the disease**

| Quantity | Definition |
|---|---|
| Incidence | new cases arising in a population at risk over a period |
| Prevalence | existing cases, old and new, at a point or over a period |
| Duration | time from onset to recovery or death |

Prolonging survival lengthens duration. With incidence unchanged, prevalence must rise.

```flow
New cases enter at a constant rate (incidence unchanged)
-> patients leave the prevalence pool more slowly (longer survival)
-> the pool fills
=> PREVALENCE RISES
```

> Key point: a rising prevalence is **not** evidence of a worsening epidemic, and a successful treatment programme will raise it. HIV prevalence rose in many countries as antiretroviral therapy transformed a fatal illness into a chronic one, which was a triumph, not a failure. Incidence, not prevalence, is the measure of whether transmission or new occurrence is being controlled.

## What changes each measure

| Change | Incidence | Prevalence |
|---|---|---|
| Effective primary prevention | falls | falls |
| Effective treatment prolonging life | unchanged | **rises** |
| Effective treatment curing the disease | unchanged | falls |
| Rapidly fatal disease | unchanged | low, whatever the incidence |
| Immigration of cases | unchanged (not new cases) | rises |
| Emigration or death of cases | unchanged | falls |
| Improved case detection | apparent rise | apparent rise |

## Which measure for which purpose

| Purpose | Measure |
|---|---|
| Studying causation and testing prevention | **incidence**: it measures new occurrence |
| Planning services, beds, drugs, staff | **prevalence**: it measures the people needing care |
| Monitoring an epidemic''s spread | incidence |
| Assessing the burden of a chronic condition | prevalence |

## The related measures

| Measure | Formula |
|---|---|
| Cumulative incidence (risk) | new cases / population at risk at the start |
| Incidence rate (density) | new cases / total person-time at risk |
| Point prevalence | cases at a moment / population at that moment |
| Period prevalence | cases during a period / average population |
| Case fatality rate | deaths from the disease / cases of the disease |

Person-time is what allows people to be counted for the period they were actually at risk, which matters when follow-up is incomplete or participants join and leave.', '{"0": "Effective treatment that prolongs life does not reduce the number of people living with the disease; it increases it, because they survive longer. Prevalence would fall only if the treatment cured the disease or prevented new cases.\n\n**Would be correct if** the treatment were curative, so that patients left the prevalence pool quickly, or if it also reduced transmission enough to lower incidence.", "1": "Nothing described would raise incidence, since the number of new cases is stated to be unchanged, and prevalence rises rather than falls.\n\n**Would be correct if** nothing: both directions are wrong.", "3": "Treatment does not alter incidence here, which is correct, but it does alter duration and therefore prevalence. Prevalence is a function of both incidence and duration, so holding one constant does not hold prevalence constant.\n\n**Would be correct if** the treatment neither cured the disease nor altered survival, for instance a purely symptomatic treatment with no effect on mortality.", "4": "Treated patients who still have the disease remain prevalent cases: prevalence counts people living with the condition, whether or not they are being treated. Only cure or death removes a person from the prevalence pool.\n\n**Would be correct if** the treatment were curative, in which case recovered patients would indeed leave the prevalence count."}'),
  ('CMD-0125', 'Community Medicine', 'Epidemiology', 'Randomised controlled trials', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a randomised controlled trial, what does allocation concealment mean, how does it differ from blinding, and why does it matter?', '["They are the same thing, described in different words", "Allocation concealment means the trial results are kept secret until publication", "Blinding occurs before allocation and concealment afterwards", "Neither is necessary if the randomisation sequence is computer generated", "Allocation concealment means the person enrolling a participant cannot know which group the next participant will be assigned to, preventing selection bias at entry; blinding operates after allocation and prevents performance and ascertainment bias"]', 0, 4, '## Two distinct safeguards at two distinct moments

| Safeguard | When | Who is kept unaware | Bias prevented |
|---|---|---|---|
| **Allocation concealment** | at the moment of enrolment | the person recruiting and allocating | **selection bias**: steering particular patients into a particular arm |
| **Blinding (masking)** | after allocation, throughout | participant, clinician, outcome assessor, analyst | performance bias, ascertainment or detection bias, attrition bias |

```flow
Eligible patient identified
-> ALLOCATION CONCEALMENT:
   recruiter cannot foresee the next assignment
   (central telephone/web randomisation,
    sequentially numbered opaque sealed envelopes,
    coded identical containers)
-> randomised
-> BLINDING:
   patient, carer and assessor do not know which arm
   (identical placebo, blinded outcome adjudication)
```

> Key point: a computer-generated random sequence is worthless if the recruiter can see it. If the next allocation is visible, a clinician who believes in the new treatment will find reasons to defer the sicker patient until the next slot, and the groups cease to be comparable before the trial has begun. Concealment protects randomisation itself; blinding protects everything that happens afterwards.

## Why both are needed

| Situation | Consequence |
|---|---|
| Randomised but not concealed | groups differ at baseline: the entire basis of the trial is lost |
| Concealed but not blinded | groups comparable at entry, but outcomes assessed and co-interventions given differently |
| Concealed and blinded | both protected |

Some trials cannot be blinded, for instance surgery against medical therapy. In those, concealment is still achievable and the **outcome assessment** can be blinded even when the treatment cannot, which is why blinded endpoint adjudication committees exist.

## The other pillars of internal validity

| Feature | Protects against |
|---|---|
| Randomisation | confounding, including by unmeasured factors |
| Allocation concealment | selection bias at entry |
| Blinding | performance and detection bias |
| **Intention-to-treat analysis** | bias from post-randomisation exclusion and non-adherence |
| Complete follow-up | attrition bias |
| Pre-specified primary outcome and analysis | selective reporting and data-driven analysis |
| Trial registration before recruitment | outcome switching and non-publication |

Intention-to-treat deserves emphasis: analysing participants in the group to which they were randomised, regardless of what they actually received, preserves the comparability randomisation created. Per-protocol analysis, excluding non-adherent participants, reintroduces exactly the selection that randomisation removed, because non-adherence is not random.', '{"0": "They are distinct, operate at different times and prevent different biases. Empirical studies show that trials with inadequate concealment report systematically larger treatment effects, independently of blinding.\n\n**Would be correct if** nothing: conflating them is a common error, and meta-epidemiological research treats them as separate quality domains.", "1": "Keeping results confidential until publication is a publication practice. Allocation concealment concerns knowledge of the **upcoming assignment** at the moment of recruitment, which is a quite different matter.\n\n**Would be correct if** the question concerned embargo and publication policy.", "2": "The order is reversed: concealment applies at and before allocation, blinding after it.\n\n**Would be correct if** the terms were swapped.", "3": "Computer generation ensures the sequence is random; it does nothing to prevent the recruiter seeing it. A perfect random sequence displayed on screen to the enrolling clinician provides no protection at all.\n\n**Would be correct if** the generation were combined with central allocation, where the recruiter telephones or logs a request and is told the assignment only after the patient is irrevocably entered."}'),
  ('CMD-0126', 'Community Medicine', 'Biostatistics', 'Types of data and scales', 'easy', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A researcher records the following for each patient: sex, pain severity as mild, moderate or severe, number of previous admissions, and serum creatinine. Which classification of these four variables is correct?', '["Ordinal, nominal, continuous, discrete", "All four are continuous quantitative variables", "Nominal, nominal, nominal, ordinal", "Nominal, ordinal, discrete quantitative, continuous quantitative", "Discrete, continuous, nominal, ordinal"]', 3, 3, '## The scales of measurement

| Scale | Property | Examples |
|---|---|---|
| **Nominal** | named categories with no order | sex, blood group, religion, district |
| **Ordinal** | ordered categories, but the intervals are not equal | pain mild/moderate/severe, NYHA class, tumour stage, Likert scale |
| **Discrete quantitative** | counts; whole numbers only | number of admissions, parity, number of seizures |
| **Continuous quantitative** | any value within a range, limited only by measurement precision | creatinine, weight, blood pressure, temperature |

So: sex is nominal, pain severity is ordinal, number of admissions is discrete, creatinine is continuous.

```flow
Is it a number?
  No -> is there a natural order?
        No -> NOMINAL
        Yes -> ORDINAL
  Yes -> can it take any value in a range?
        No, counts only -> DISCRETE
        Yes -> CONTINUOUS
```

> Key point: the scale determines the permissible summary and the permissible test. A mean of blood groups is meaningless; a mean pain score of 2.4 on a mild/moderate/severe scale is close to meaningless, because the distance from mild to moderate is not assumed equal to the distance from moderate to severe. Ordinal data are summarised by the median and analysed by rank-based methods.

## What each scale permits

| Scale | Summary | Typical test |
|---|---|---|
| Nominal | proportions, mode | chi-squared, Fisher exact |
| Ordinal | median, range, percentiles | Mann-Whitney, Kruskal-Wallis, Spearman |
| Quantitative, normal | mean, SD | t test, ANOVA, Pearson, regression |
| Quantitative, skewed | median, IQR | non-parametric equivalents, or transform |

## Interval and ratio, the finer distinction

| | Equal intervals | True zero | Example |
|---|---|---|---|
| Interval | yes | no | temperature in Celsius: 40 is not twice as hot as 20 |
| Ratio | yes | yes | weight, height, blood pressure, temperature in Kelvin |

The practical consequence is that ratios are meaningful only on a ratio scale, which is why a doubling of weight makes sense while a doubling of degrees Celsius does not.

## Why categorising a continuous variable loses information

Converting creatinine into normal or abnormal discards the magnitude, reduces statistical power, and makes the result depend on an arbitrary cut-off. It is sometimes justified for clinical decision making, but it should be done consciously and reported, not as a default.', '{"0": "Sex has no order and pain severity has one, so the first two labels are reversed, and the last two are also swapped: admissions are counted and creatinine is measured.\n\n**Would be correct if** every label in the list were exchanged with its neighbour.", "1": "Sex and pain severity are categorical and cannot be continuous. A continuous variable must be able to take any value within a range.\n\n**Would be correct if** nothing: no categorical variable is continuous.", "2": "Number of admissions and creatinine are both quantitative, not nominal, and creatinine certainly has more structure than an ordinal scale.\n\n**Would be correct if** the last two variables had been recorded only as categories, such as frequent versus infrequent admitter and normal versus raised creatinine.", "4": "The order is scrambled: sex is nominal rather than discrete, pain severity is ordinal rather than continuous, admissions are discrete rather than nominal, and creatinine is continuous rather than ordinal.\n\n**Would be correct if** nothing: each label is attached to the wrong variable."}'),
  ('CMD-0127', 'Community Medicine', 'Biostatistics', 'Presentation of data', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which graphical presentation is appropriate for showing the distribution of a continuous variable in a single sample, and which would be wrong?', '["A pie chart is appropriate, since it shows proportions", "A line graph is appropriate, since the variable is continuous", "A scatter plot is appropriate, since it shows every value", "A pictogram is appropriate because it is easier to read", "A histogram is appropriate; a bar chart with gaps between bars is wrong because it implies the categories are discrete"]', 0, 4, '## Matching the graph to the data

| Data | Appropriate display |
|---|---|
| **Continuous, one variable, distribution** | **histogram**; also box plot, dot plot, stem-and-leaf |
| Categorical, one variable | bar chart, with gaps between bars |
| Categorical, parts of a whole | pie chart (only if the categories are exclusive and sum to 100%) |
| Two continuous variables | scatter plot |
| A quantity over time | line graph |
| Comparison of distributions between groups | side-by-side box plots, violin plots |
| Geographical distribution | spot map, choropleth map |
| Cumulative proportion | ogive, survival curve |

A histogram has **adjoining** bars, because the horizontal axis is a continuous scale divided into intervals, and the area of each bar is proportional to the frequency in that interval. The gaps in a bar chart exist precisely to signal that the categories are separate and unordered.

```flow
Continuous variable
-> divide into class intervals of equal width
-> bar height = frequency (or frequency density if widths differ)
-> bars touch, because the scale is continuous
=> HISTOGRAM
```

> Key point: when class intervals are of unequal width, the height must be the frequency **density** (frequency divided by interval width), not the frequency, or the picture misleads. The information in a histogram is carried by area, not height.

## What a box plot shows, and why it is useful

| Element | Meaning |
|---|---|
| Box | interquartile range, 25th to 75th centile |
| Line within the box | median |
| Whiskers | typically to 1.5 times the IQR beyond the box, or to the extremes |
| Points beyond the whiskers | outliers |

Box plots are the best choice for comparing several groups at once, because they show centre, spread, skewness and outliers compactly.

## The common ways graphs mislead

| Fault | Effect |
|---|---|
| Truncated vertical axis not starting at zero | exaggerates differences in a bar chart |
| Changing axis scale between panels | invites false comparison |
| Three-dimensional effects on a pie or bar | distorts apparent size |
| Too many pie segments, or non-exclusive categories | unreadable or invalid |
| Area or volume scaled to the value in a pictogram | doubling a value quadruples the apparent size |
| Omitting the sample size or the units | makes the figure uninterpretable |', '{"0": "A pie chart displays parts of a whole for categorical data. A continuous distribution has no natural segments, and any segments created would depend entirely on arbitrary cut-points.\n\n**Would be correct if** the variable were categorical with a few exclusive categories summing to 100%, such as the distribution of blood groups.", "1": "A line graph connects points to imply a continuous relationship between the axes, which suits a quantity plotted against time or against another continuous variable. It does not display the distribution of a single variable.\n\n**Would be correct if** the data were a series of values over time, such as monthly notified cases.", "2": "A scatter plot requires **two** variables, one on each axis. With a single variable there is nothing to plot against, although a one-dimensional dot plot or strip plot is a legitimate alternative to a histogram for small samples.\n\n**Would be correct if** two continuous variables were being examined for association, such as BMI against fasting glucose.", "3": "Pictograms are approachable but imprecise, and they mislead whenever the symbol is scaled by area or volume rather than by count, because the eye reads area while the data encode a single dimension.\n\n**Would be correct if** the purpose were simple public communication of a single count using identical repeated symbols, each representing a fixed quantity."}'),
  ('CMD-0128', 'Community Medicine', 'Biostatistics', 'Odds ratio and relative risk', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a case-control study of 200 cases and 200 controls, 100 of the cases and 40 of the controls were exposed. What is the odds ratio, and why is the relative risk not calculable from this design?', '["Odds ratio 2.5; relative risk is 2.5 as well, since they are always equal", "Odds ratio 0.25; relative risk is calculable as 100/200 divided by 40/200", "Odds ratio 4; relative risk cannot be calculated because the investigator fixed the number of cases and controls, so the study contains no information on incidence", "Odds ratio 4; relative risk is 2 because the disease is common", "Neither can be calculated without knowing the total population"]', 2, 2, '## The calculation

| | Exposed | Unexposed | Total |
|---|---|---|---|
| Cases | 100 | 100 | 200 |
| Controls | 40 | 160 | 200 |

Odds of exposure in cases = 100/100 = 1.0
Odds of exposure in controls = 40/160 = 0.25

Odds ratio = 1.0 / 0.25 = **4**

Or by cross-products: (100 × 160) / (100 × 40) = 16,000 / 4,000 = **4**

## Why relative risk is not calculable

Relative risk requires the **incidence** in the exposed and in the unexposed. In a case-control study the investigator chooses how many cases and how many controls to recruit, so the ratio of cases to controls in the study is an artefact of design, not of nature.

```flow
Investigator recruits 200 cases and 200 controls
-> apparent "risk" in the exposed = 100/140 = 71%
-> but if 400 controls had been recruited instead,
   the same exposure pattern would give a different figure
=> the number is a property of the SAMPLING, not the population
```

Recruit twice as many controls and the odds ratio is unchanged while any calculated "risk" halves. That invariance is precisely why the odds ratio is the valid measure for this design.

> Key point: the odds ratio approximates the relative risk when the disease is **rare** (conventionally under about 10%), because the odds then approach the risk. For a common outcome the odds ratio exaggerates the relative risk, moving further from 1 than the risk ratio does, which is why odds ratios from cross-sectional and cohort studies of common outcomes should not be reported as if they were risk ratios.

## Which measure each design yields

| Design | Measure |
|---|---|
| Cohort | relative risk, risk difference, incidence rate ratio |
| Case-control | odds ratio |
| Cross-sectional | prevalence ratio, prevalence odds ratio |
| RCT | relative risk, risk difference, number needed to treat |
| Nested case-control / case-cohort | odds ratio or rate ratio estimating the cohort''s measure |

## Population attributable fraction from a case-control study

Although relative risk is unavailable, the population attributable fraction can still be estimated if the exposure prevalence in the population is known, using the odds ratio as an approximation to the relative risk when the disease is rare. This is how the share of lung cancer attributable to smoking was estimated from case-control data.', '{"0": "The odds ratio here is 4, not 2.5, and the odds ratio and relative risk are not always equal. They coincide only as the disease becomes rare.\n\n**Would be correct if** the outcome were very rare and the two measures happened to converge on the same value.", "1": "0.25 inverts the ratio. The expression 100/200 divided by 40/200 computes a ratio of the **proportions exposed among cases and controls**, which is not a relative risk, because the denominators are the recruited numbers of cases and controls, not populations at risk.\n\n**Would be correct if** nothing: that expression has no valid epidemiological interpretation in this design.", "3": "The first half is right in approach, but the second is self-contradictory: if the disease were common the odds ratio would **overstate** the relative risk, and in any case the relative risk cannot be computed at all from a case-control design, however common the disease.\n\n**Would be correct if** nothing: no disease frequency makes relative risk calculable from case-control data alone.", "4": "The odds ratio is calculable from the four cells alone, with no knowledge of the total population, which is the defining practical advantage of the case-control design.\n\n**Would be correct if** the question asked for incidence or for population attributable risk, where the population denominator or exposure prevalence is genuinely required."}'),
  ('CMD-0129', 'Community Medicine', 'Biostatistics', 'Screening statistics', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A test is applied to 1,000 people, of whom 100 have the disease. The test is positive in 90 of those with disease and in 180 of those without. What are the sensitivity, specificity and positive predictive value?', '["Sensitivity 80%, specificity 90%, positive predictive value 50%", "Sensitivity 90%, specificity 80%, positive predictive value 33%", "Sensitivity 90%, specificity 90%, positive predictive value 90%", "Sensitivity 33%, specificity 80%, positive predictive value 90%", "Sensitivity 90%, specificity 20%, positive predictive value 33%"]', 1, 1, '## The 2 × 2 table

| | Disease + | Disease - | Total |
|---|---|---|---|
| Test + | 90 (TP) | 180 (FP) | 270 |
| Test - | 10 (FN) | 720 (TN) | 730 |
| Total | 100 | 900 | 1,000 |

| Quantity | Calculation | Value |
|---|---|---|
| Sensitivity | TP / (TP + FN) = 90/100 | **90%** |
| Specificity | TN / (TN + FP) = 720/900 | **80%** |
| Positive predictive value | TP / (TP + FP) = 90/270 | **33%** |
| Negative predictive value | TN / (TN + FN) = 720/730 | 98.6% |
| Prevalence | 100/1,000 | 10% |
| Accuracy | (90 + 720)/1,000 | 81% |

```flow
Read the table by COLUMNS for sensitivity and specificity
   (they are properties of the test within disease status)
Read it by ROWS for predictive values
   (they answer the patient''s question, given the result)
```

> Key point: only a third of positives have the disease, even with a sensitivity of 90% and specificity of 80%, because the 900 people without disease greatly outnumber the 100 with it, and 20% of 900 is 180 false positives against only 90 true ones. This is why a positive screening result must be confirmed.

## The likelihood ratios, which are prevalence independent

| Ratio | Formula | Value |
|---|---|---|
| Positive likelihood ratio | sensitivity / (1 - specificity) = 0.90/0.20 | 4.5 |
| Negative likelihood ratio | (1 - sensitivity) / specificity = 0.10/0.80 | 0.125 |

A positive result multiplies the pre-test odds by 4.5; a negative result multiplies them by 0.125, an eightfold reduction. Likelihood ratios are useful precisely because they can be applied to any patient''s pre-test probability.

| Likelihood ratio + | Usefulness |
|---|---|
| above 10 | strong evidence for the diagnosis |
| 5 to 10 | moderate |
| 2 to 5 | weak |
| 1 | useless |

## Moving the cut-off

| Cut-off moved | Sensitivity | Specificity |
|---|---|---|
| Lowered (easier to call positive) | rises | falls |
| Raised (harder to call positive) | falls | rises |

The trade-off is displayed by the receiver operating characteristic curve, which plots sensitivity against 1 minus specificity across all cut-offs. The **area under the curve** summarises discrimination: 0.5 is no better than chance, 1.0 is perfect, and the optimal cut-off depends on the relative cost of the two errors, not on statistics alone.', '{"0": "Sensitivity and specificity have been swapped, and the positive predictive value is miscalculated. Sensitivity is computed within the diseased column (90/100), specificity within the non-diseased column (720/900).\n\n**Would be correct if** the test had been positive in 80 of the 100 diseased and negative in 810 of the 900 well.", "2": "Specificity is 720/900 = 80%, not 90%, and the positive predictive value is 90/270 = 33%, not 90%. Reading the top row as though it contained only true positives is the commonest error with these tables.\n\n**Would be correct if** there had been only 90 false positives rather than 180, which would give 90% specificity and a positive predictive value of 50%.", "3": "33% is the positive predictive value, not the sensitivity, and 90% is the sensitivity, not the predictive value. The two have been exchanged.\n\n**Would be correct if** the labels were swapped.", "4": "Specificity of 20% would mean the test was negative in only 180 of the 900 well, whereas it was negative in 720 of them. 20% is 1 minus specificity, the false positive rate.\n\n**Would be correct if** the question had asked for the false positive rate, which is indeed 20%."}'),
  ('CMD-0130', 'Community Medicine', 'Biostatistics', 'Interpreting published research', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A trial reports that a drug reduces the risk of a cardiovascular event from 4.0% to 3.0% over five years. Which presentation of this result is most useful to a clinician discussing treatment with a patient, and what is its value?', '["Absolute risk reduction of 1 percentage point and a number needed to treat of 100 over five years", "Relative risk reduction of 25%, which is the most informative single figure", "Odds ratio of 0.74, which is the standard measure for trials", "A hazard ratio alone, since time to event matters", "The p value, which tells the patient how likely the benefit is for them"]', 0, 0, '## The three ways to express the same result

| Measure | Calculation | Value |
|---|---|---|
| Control event rate | - | 4.0% |
| Treated event rate | - | 3.0% |
| **Absolute risk reduction** | 4.0% - 3.0% | **1.0 percentage point** |
| **Relative risk reduction** | 1.0 / 4.0 | **25%** |
| **Number needed to treat** | 1 / 0.01 | **100 over five years** |

All three are arithmetically correct and describe the same trial. They differ enormously in how they feel.

```flow
"Reduces your risk by 25%"      -> sounds large
"Reduces your risk by 1 in 100" -> sounds small
"100 people must take it for 5 years for 1 to benefit"
                                 -> states the position plainly
```

> Key point: relative measures are **independent of baseline risk**, which makes them portable between populations and appropriate for assessing whether a drug works. Absolute measures depend on baseline risk, which makes them the right basis for deciding whether an individual should take it. A 25% relative reduction is worth a great deal to a patient with a 40% baseline risk and very little to one with a 1% baseline risk, even though the relative figure is identical.

## Why the number needed to treat is useful in conversation

It converts a probability into a count of people, which is easier to grasp, and it invites the companion question: the **number needed to harm**. A drug with an NNT of 100 for benefit and an NNH of 50 for a serious bleed is a poor bargain; the same NNT with an NNH of 5,000 is a good one.

| Must always be stated with an NNT |
|---|
| The time horizon (over five years, here) |
| The baseline risk of the population it came from |
| The outcome it refers to |
| The confidence interval |

An NNT quoted without a time period is meaningless, since any treatment''s NNT falls as the follow-up lengthens.

## Reporting that misleads

| Practice | Effect |
|---|---|
| Reporting relative risk reduction for benefit and absolute risk for harm | makes benefit look large and harm small |
| Quoting NNT without the time horizon | uninterpretable |
| Using a surrogate outcome without saying so | overstates clinical benefit |
| Reporting a composite outcome driven by its least important component | overstates benefit |
| Omitting the confidence interval | hides imprecision |
| Subgroup claims not pre-specified | spurious findings |

Composite outcomes deserve particular suspicion: a reduction in "death, myocardial infarction or hospitalisation" that is driven entirely by fewer hospitalisations is a much weaker finding than the headline implies.', '{"1": "The relative risk reduction is correct arithmetic, and it is the right measure for judging whether the drug has a real effect. But quoted alone it conceals the baseline risk, and a 25% reduction of a small risk is a small benefit.\n\n**Would be correct if** the question asked which measure best expresses the drug''s intrinsic efficacy, transferable across populations.", "2": "An odds ratio of about 0.74 is roughly right for these figures, and odds ratios are standard in case-control studies and in logistic regression. For a trial with a reasonably frequent outcome the risk ratio is preferred, and in any case an odds ratio is harder for a patient to interpret than a relative risk.\n\n**Would be correct if** the analysis were a logistic regression or the design a case-control study.", "3": "A hazard ratio is the right measure for time-to-event data and conveys information a simple risk ratio does not, so reporting it is appropriate. But it is a relative measure, so alone it has the same limitation, and it is the least intuitive of all for a patient.\n\n**Would be correct if** the question asked which measure accounts for the timing of events and for censoring.", "4": "A p value is the probability of data this extreme if the drug had no effect. It says nothing about how large the benefit is or how likely it is for this patient, and it is perhaps the least useful number to bring into a consultation.\n\n**Would be correct if** nothing: the p value addresses only the role of chance in the trial result."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0131', 'Community Medicine', 'Communicable diseases', 'Dengue clinical and public health management', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'During a dengue outbreak, a 22-year-old man presents on day 5 of fever. The fever has just settled, but he now has severe abdominal pain, persistent vomiting, a narrowed pulse pressure and a rising haematocrit with a falling platelet count. What phase is this, and what is the correct management priority?', '["The recovery phase; he can be discharged since the fever has settled", "The febrile phase; paracetamol and reassurance are sufficient", "Established dengue haemorrhagic fever requiring immediate platelet transfusion", "The critical phase, with plasma leakage; careful isotonic crystalloid fluid therapy guided by haematocrit, urine output and haemodynamics, with close monitoring", "Secondary bacterial sepsis requiring broad-spectrum antibiotics and no fluids"]', 3, 3, '## The three phases of dengue

| Phase | Timing | Features | Risk |
|---|---|---|---|
| Febrile | days 1-3 | high fever, myalgia, headache, retro-orbital pain, rash, positive tourniquet test | dehydration, febrile seizures in children |
| **Critical** | **days 3-7, typically as the fever falls** | **plasma leakage: rising haematocrit, falling platelets, narrowing pulse pressure, serosal effusions, warning signs** | **shock, severe bleeding, organ impairment** |
| Recovery | days 7-10 | reabsorption of leaked fluid, confluent rash with islands of sparing, bradycardia, itching | **fluid overload** if infusion is continued |

The danger is counter-intuitive: the patient deteriorates **as the fever settles**, which is exactly when families and inexperienced clinicians relax.

```flow
Fever falls (day 4-6)
-> increased capillary permeability
-> plasma leaks into pleural and peritoneal spaces
-> haematocrit RISES while platelets FALL
-> intravascular volume falls
-> compensated shock: narrow pulse pressure, cool periphery,
   normal systolic BP at first
-> decompensated shock if not treated
```

## The warning signs

| Warning sign |
|---|
| Abdominal pain or tenderness |
| Persistent vomiting |
| Clinical fluid accumulation: ascites, pleural effusion |
| Mucosal bleeding |
| Lethargy or restlessness |
| Liver enlargement over 2 cm |
| **Rising haematocrit with rapidly falling platelet count** |

Any warning sign mandates admission and careful fluid management.

> Key point: the treatment is **fluid**, titrated minute by minute, not platelets. Isotonic crystalloid is given at a rate guided by haematocrit, pulse pressure, urine output and perfusion, and reduced as soon as leakage stops, because over-infusion during the recovery phase causes pulmonary oedema, which is a common iatrogenic cause of death in dengue.

## What to avoid

| Avoid | Reason |
|---|---|
| Aspirin and NSAIDs | bleeding and gastritis in a thrombocytopenic patient; use paracetamol |
| Intramuscular injections | haematoma |
| Prophylactic platelet transfusion | no benefit, and risk; reserve for significant bleeding |
| Corticosteroids | no benefit |
| Over-infusion in the recovery phase | pulmonary oedema |

## The public health response

| Action |
|---|
| Immediate notification and case-based surveillance |
| Source reduction: remove and cover *Aedes* breeding containers around every case''s home and workplace |
| Targeted space spraying around case clusters as an emergency measure |
| Bed nets or screens for febrile patients, so viraemic patients do not infect mosquitoes |
| Hospital preparedness: triage, fluid protocols, trained staff, 24-hour haematocrit |
| Public messaging on warning signs and when to return |

The clinical and vector arms are inseparable: good case management keeps case fatality below 1%, and good vector control reduces the number of cases needing it.', '{"0": "Defervescence marks the **beginning** of the critical phase, not recovery. Discharging a patient with warning signs as the fever settles is the classic and often fatal error in dengue management.\n\n**Would be correct if** he were on day 8 or beyond with a stable haematocrit, rising platelet count, good appetite and no warning signs, where discharge criteria are met.", "1": "The febrile phase is days 1 to 3. On day 5 with warning signs, paracetamol and reassurance would miss evolving shock.\n\n**Would be correct if** he were on day 2 of fever with no warning signs, where oral fluids, paracetamol and daily review are appropriate, with clear instructions on when to return.", "2": "He does have severe dengue with plasma leakage, so the recognition is right, but the management is wrong. Platelet count correlates poorly with bleeding risk in dengue, prophylactic transfusion has not been shown to help, and the immediate threat is intravascular volume loss, not thrombocytopenia.\n\n**Would be correct if** he had clinically significant active bleeding with severe thrombocytopenia, where blood components including platelets may be given alongside fluid resuscitation.", "4": "Bacterial sepsis is a differential in a febrile patient and co-infection occurs, so it should be considered. But the combination of rising haematocrit with falling platelets as the fever settles is characteristic of dengue plasma leakage, and withholding fluid would be directly harmful in either condition.\n\n**Would be correct if** there were a clear bacterial focus with features of sepsis, where antibiotics would be added, although fluid resuscitation would still be required."}'),
  ('CMD-0132', 'Community Medicine', 'Communicable diseases', 'Typhoid and enteric fever', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Pakistan has experienced large outbreaks of extensively drug-resistant typhoid. Which combination correctly describes XDR typhoid and the appropriate public health response?', '["Resistance to chloramphenicol, ampicillin, co-trimoxazole, fluoroquinolones and third-generation cephalosporins, leaving azithromycin and carbapenems; respond with typhoid conjugate vaccine, safe water and sanitation, and antibiotic stewardship", "Resistance to azithromycin alone, treated with ciprofloxacin; respond with mass ciprofloxacin prophylaxis", "Resistance to all antibiotics including carbapenems, with no treatment available; respond by isolating all cases for life", "Resistance confined to third-generation cephalosporins, treated with ampicillin; respond with vitamin A supplementation", "A vaccine-derived strain produced by the typhoid conjugate vaccine; respond by withdrawing the vaccine"]', 0, 0, '## Definitions of resistance in Salmonella Typhi

| Term | Resistant to |
|---|---|
| MDR typhoid | the three first-line agents: chloramphenicol, ampicillin, co-trimoxazole |
| **XDR typhoid** | **MDR plus fluoroquinolones plus third-generation cephalosporins** |
| Remaining options | azithromycin, carbapenems (meropenem) |

The XDR outbreak that began in Hyderabad, Sindh in 2016 and spread widely was caused by the H58 haplotype carrying an acquired plasmid, and it changed national treatment policy and drove the introduction of typhoid conjugate vaccine into routine EPI.

```flow
Faecally contaminated water and food
-> Salmonella Typhi ingested
-> invades through Peyer patches, bacteraemia
-> enteric fever: stepladder fever, relative bradycardia,
   rose spots, splenomegaly, constipation then diarrhoea
-> complications in week 3: ILEAL PERFORATION, haemorrhage,
   encephalopathy, myocarditis
```

## The response, on three fronts

| Front | Measures |
|---|---|
| **Vaccine** | typhoid conjugate vaccine (Vi-TT) at 9 months in routine EPI, plus catch-up campaigns; protects from 6 months of age, single dose, longer protection than the older Vi polysaccharide or oral Ty21a |
| **Water, sanitation and food** | repair of sewage cross-connections, chlorination, safe food handling, hand hygiene; this is the definitive long-term solution |
| **Antibiotic stewardship** | restrict fluoroquinolone and cephalosporin misuse, blood culture before empirical therapy, treat on susceptibility, stop over-the-counter sale |

> Key point: typhoid is a water and sanitation disease, and resistance is an antibiotic-use disease. Vaccination buys time and reduces transmission, but a city with sewage in its water supply will keep producing typhoid however many doses are given. All three fronts are necessary.

## Diagnosis

| Test | Comment |
|---|---|
| Blood culture | the standard; highest yield in week 1; sensitivity reduced by prior antibiotics |
| Bone marrow culture | highest yield, including after antibiotics; rarely practical |
| Stool and urine culture | later in the illness; also detects carriers |
| **Widal test** | poor sensitivity and specificity; cross-reacts, affected by prior exposure and vaccination; **over-relied upon and a major driver of unnecessary antibiotic use in Pakistan** |

## The chronic carrier

About 1 to 4% of untreated cases become chronic carriers, harbouring the organism in the gallbladder, often with gallstones, and excreting it for years. Carriers who handle food are the classic source of outbreaks. Treatment is prolonged antibiotics, with cholecystectomy considered where gallstones are present and carriage persists.', '{"1": "The definition is inverted. Azithromycin is one of the few agents that remains effective in XDR typhoid, and fluoroquinolone resistance is part of the definition, so ciprofloxacin would fail. Mass antibiotic prophylaxis would also accelerate resistance.\n\n**Would be correct if** nothing: this reverses the resistance pattern and recommends the opposite of stewardship.", "2": "XDR typhoid remains treatable with azithromycin and carbapenems, and lifelong isolation is neither necessary nor justifiable. Pan-resistant strains have not defined the Pakistani outbreak.\n\n**Would be correct if** nothing: the term XDR does not mean untreatable, and cases are managed with standard enteric precautions.", "3": "Resistance is far broader than cephalosporins alone, and ampicillin resistance is part of even the older MDR definition, so ampicillin would fail. Vitamin A has no role in typhoid.\n\n**Would be correct if** nothing: vitamin A is relevant to measles and to xerophthalmia, not to enteric fever.", "4": "The typhoid conjugate vaccine contains Vi polysaccharide conjugated to a carrier protein and contains no live organism, so it cannot produce a resistant strain. XDR typhoid arose from antibiotic selection pressure and preceded the vaccine''s introduction.\n\n**Would be correct if** nothing: the vaccine is part of the solution, not the cause, and confusing it with the vaccine-derived poliovirus phenomenon, which concerns a live oral vaccine, is the error here."}'),
  ('CMD-0133', 'Community Medicine', 'Communicable diseases', 'Leishmaniasis and vector-borne disease', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A child from a rural district in Balochistan has a chronic, painless, crusted ulcer on the cheek that has persisted for four months with no response to antibiotics. Which diagnosis and vector should be considered, and what is the key control measure?', '["Cutaneous tuberculosis transmitted by aerosol; control by BCG vaccination", "Cutaneous anthrax transmitted by tsetse fly; control by livestock vaccination", "Buruli ulcer transmitted by mosquitoes; control by water chlorination", "Scabies transmitted by direct contact; control by permethrin for the household", "Cutaneous leishmaniasis transmitted by sandflies (Phlebotomus); control by insecticide-treated nets with fine mesh, residual spraying, reservoir and case management"]', 0, 4, '## The diagnosis

A chronic, painless, slowly enlarging ulcer with a raised crusted edge on an exposed site, unresponsive to antibiotics, in an endemic district, is cutaneous leishmaniasis, the "oriental sore".

| Feature | Detail |
|---|---|
| Organism | *Leishmania tropica* (anthroponotic, urban) or *L. major* (zoonotic, rural, rodent reservoir) |
| Vector | female **sandfly**, *Phlebotomus* species |
| Site | exposed skin: face, arms, legs, where the sandfly bites |
| Course | months; heals with a disfiguring depressed scar |
| Diagnosis | slit-skin smear with Giemsa showing Leishman-Donovan bodies (amastigotes); culture, PCR, histology |
| Treatment | intralesional or systemic pentavalent antimonials; alternatives include paromomycin, cryotherapy, thermotherapy, miltefosine |

```flow
Sandfly bites, injects promastigotes
-> taken up by dermal macrophages
-> become amastigotes, multiply
-> granulomatous reaction
-> papule -> nodule -> ulcer with raised edge
-> heals over months with a scar
```

## Sandfly biology, which dictates control

| Characteristic | Control implication |
|---|---|
| Very small, passes through ordinary mosquito netting | needs **fine-mesh** or insecticide-treated nets |
| Weak flier, short range, breeds in cracks, organic debris, animal shelters | environmental management: plaster cracks, remove rubble and debris, move animal sheds away from houses |
| Bites at night, rests indoors on walls | **indoor residual spraying** is effective |
| Zoonotic reservoirs: rodents (*L. major*), dogs (visceral disease) | reservoir control where applicable |

## Visceral leishmaniasis, for contrast

| | Cutaneous | Visceral (kala-azar) |
|---|---|---|
| Organism | *L. tropica*, *L. major* | *L. donovani*, *L. infantum* |
| Picture | skin ulcer, self-limiting | fever, massive splenomegaly, pancytopenia, wasting, darkening of skin |
| Outcome untreated | scar | **usually fatal** |
| Treatment | local or systemic antimonials | liposomal amphotericin B, miltefosine, antimonials |
| Diagnosis | slit-skin smear | splenic or bone marrow aspirate, rk39 rapid test |

> Key point: cutaneous leishmaniasis is not fatal but is profoundly stigmatising, because the scar is on the face, and in some communities it affects marriage prospects, particularly for girls. That is a legitimate and sufficient reason to treat it, and it is why case detection and treatment matter even for a self-limiting disease.

## Why it is prominent in Pakistan now

Cutaneous leishmaniasis has expanded with population displacement, conflict, movement across the Afghan border, poor housing and interrupted control programmes. It is a neglected tropical disease in the WHO sense: concentrated in poor, remote populations, under-reported, and with treatments that are old, toxic and in short supply.', '{"0": "Cutaneous tuberculosis does exist, as lupus vulgaris or scrofuloderma, and is a genuine differential for a chronic facial lesion. But it is not aerosol transmitted to the skin, and BCG does not prevent it reliably.\n\n**Would be correct if** the lesion showed the apple-jelly nodules of lupus vulgaris with granulomas and acid-fast bacilli on biopsy.", "1": "Cutaneous anthrax produces a rapidly developing painless ulcer with a **black eschar** and marked oedema over days, not months, and it is acquired by contact with infected animal products, not from the tsetse fly, which transmits African trypanosomiasis and does not occur in Pakistan.\n\n**Would be correct if** the lesion were an acute painless black eschar with surrounding oedema in someone handling hides or carcasses.", "2": "Buruli ulcer is caused by *Mycobacterium ulcerans*, is associated with slow-moving water in parts of Africa and Australia rather than Pakistan, and its transmission mode remains uncertain. Chlorination is not its control measure.\n\n**Would be correct if** the patient were from an endemic focus of *M. ulcerans* with a large undermined painless ulcer, usually on a limb.", "3": "Scabies causes intensely itchy papules and burrows in the finger webs, wrists, axillae and genitalia, not a single chronic painless facial ulcer. Permethrin for the household is the correct treatment for scabies but not for this.\n\n**Would be correct if** the child had generalised nocturnal itching with burrows and affected household contacts."}'),
  ('CMD-0134', 'Community Medicine', 'Communicable diseases', 'Polio eradication', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district reports a case of acute flaccid paralysis in an 18-month-old child. Stool testing isolates circulating vaccine-derived poliovirus type 2. What does this finding indicate about the population, and what is the response?', '["The oral polio vaccine is unsafe and should be withdrawn worldwide immediately", "The child has wild poliovirus and the laboratory has made an error", "No response is needed, since vaccine-derived virus is harmless", "Immunity is excessive, and vaccination should be paused in the district", "Population immunity to type 2 is low, allowing a vaccine strain to circulate and regain neurovirulence; respond with an outbreak response campaign using the appropriate type 2 vaccine and intensified surveillance"]', 0, 4, '## What circulating vaccine-derived poliovirus means

Oral polio vaccine contains live attenuated virus. It replicates in the gut, which is what gives it the intestinal immunity and the secondary spread that made it so effective. But replication permits mutation.

```flow
OPV given, virus replicates in the gut
-> excreted, passes to under-immunised contacts
-> in a population with LOW immunity it circulates for months
-> prolonged circulation -> reversion of the attenuating mutations
-> neurovirulence regained
-> cVDPV: paralytic disease indistinguishable from wild polio
```

**A cVDPV outbreak is therefore a marker of a population immunity gap, not of a faulty vaccine.** In a well-immunised population the vaccine strain cannot circulate long enough to revert.

| Virus | Source |
|---|---|
| Wild poliovirus type 1 | endemic transmission; remains in Pakistan and Afghanistan |
| Wild types 2 and 3 | **certified eradicated** (2015 and 2019) |
| cVDPV, mainly type 2 | prolonged circulation of a vaccine strain in under-immunised populations |
| VAPP (vaccine-associated paralytic polio) | a rare event in the vaccinee or a close contact, roughly 1 per 2.7 million first doses; not transmissible as an outbreak |

## The type 2 paradox

Type 2 was eradicated in the wild, so trivalent OPV was replaced by bivalent OPV (types 1 and 3) in 2016 to remove the type 2 component that caused most cVDPV. The consequence is that children born since then have type 2 immunity only from IPV, which gives good individual protection against paralysis but weaker intestinal immunity. Type 2 cVDPV outbreaks have therefore increased, and they are met with monovalent type 2 OPV or the genetically stabilised novel OPV2, which is far less likely to revert.

## The response to a case

| Step |
|---|
| Immediate notification and classification; every case of acute flaccid paralysis is investigated |
| **Two adequate stool specimens** collected 24 hours apart within 14 days of paralysis onset |
| Genomic sequencing to determine wild, vaccine-derived or Sabin-like |
| Case investigation: vaccination history, travel, contacts |
| Outbreak response immunisation: rounds of the appropriate vaccine across the affected and surrounding areas |
| Environmental (sewage) surveillance intensified to map silent circulation |
| Review of why immunity was low: refusals, missed communities, insecurity, poor microplanning |
| 60-day follow-up examination to document residual paralysis |

> Key point: acute flaccid paralysis surveillance, not polio surveillance, is the instrument. Every case of AFP from any cause is investigated, because only about 1 in 200 polio infections is paralytic, so waiting for a confirmed polio case would mean waiting until hundreds are infected. A non-polio AFP rate of at least 2 per 100,000 children under 15 is the indicator that surveillance is sensitive enough.

## The differential diagnosis of acute flaccid paralysis

| Cause | Distinguishing features |
|---|---|
| Poliomyelitis | asymmetrical, proximal, no sensory loss, fever at onset, residual paralysis at 60 days |
| Guillain-Barré syndrome | symmetrical, ascending, sensory symptoms, areflexia, albuminocytological dissociation in CSF |
| Traumatic neuritis | after an injection, pain at the site, single limb |
| Transverse myelitis | symmetrical, sensory level, bladder involvement |
| Other enteroviruses, West Nile virus | can mimic polio |', '{"0": "Withdrawal of OPV is in fact the long-term plan, but it must follow the interruption of wild transmission and the establishment of sufficient IPV-based immunity. Withdrawing it now would leave populations with no intestinal immunity against circulating wild type 1 and would be catastrophic.\n\n**Would be correct if** wild poliovirus transmission had been interrupted globally and IPV coverage were high enough, which is the planned endgame sequence.", "1": "Genomic sequencing distinguishes wild, vaccine-derived and Sabin-like virus unambiguously, and the global laboratory network is accredited for exactly this. Assuming laboratory error would delay the outbreak response.\n\n**Would be correct if** nothing: sequencing is definitive, and discordant results are resolved by reference laboratories rather than assumed to be mistakes.", "2": "Circulating vaccine-derived poliovirus causes paralysis indistinguishable from wild poliovirus and spreads from person to person. It is treated as an outbreak requiring the same urgency as wild virus.\n\n**Would be correct if** nothing: the clinical consequence for the child is identical to wild polio.", "3": "The finding indicates the opposite: immunity is **too low**, which is what permitted prolonged circulation and reversion. Pausing vaccination would widen the gap and extend the outbreak.\n\n**Would be correct if** nothing: low population immunity is the necessary condition for cVDPV to emerge at all."}'),
  ('CMD-0135', 'Community Medicine', 'Communicable diseases', 'Tetanus and immunisation of women', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A woman at 20 weeks of her first pregnancy has never been immunised against tetanus. What schedule should she receive, and what does this prevent?', '["Two doses of tetanus-containing vaccine at least four weeks apart, the second at least two weeks before delivery, with three further doses later to complete five; this prevents maternal and neonatal tetanus", "A single dose at delivery, which protects the newborn", "No vaccine during pregnancy, since vaccines are contraindicated in pregnancy", "Tetanus immunoglobulin alone, which gives lasting protection to the infant", "BCG, which cross-protects against tetanus"]', 0, 0, '## The schedule for a previously unimmunised woman

| Dose | Timing |
|---|---|
| TT1 | at first contact, or as early as possible in pregnancy |
| TT2 | at least 4 weeks after TT1, and at least **2 weeks before delivery** |
| TT3 | at least 6 months after TT2, or in the next pregnancy |
| TT4 | at least 1 year after TT3, or in a subsequent pregnancy |
| TT5 | at least 1 year after TT4, or in a subsequent pregnancy |

| Doses received | Protection |
|---|---|
| 2 | about 80%, for 1-3 years |
| 3 | about 95%, for 5 years |
| 4 | 99%, for 10 years |
| 5 | 99%, for the whole childbearing period |

## What it prevents, and how

```flow
Maternal immunisation
-> maternal IgG antibody
-> ACTIVE TRANSPLACENTAL TRANSFER (mainly after 28 weeks)
-> infant has protective antibody at birth
-> protected through the cord-infection window
   (first 28 days, when the cord stump is the portal)
```

Two doses are needed because a single dose produces a primary response that is slow and of low titre, while the second dose produces the high-titre IgG response needed for transfer. The **two weeks before delivery** rule exists because transplacental transfer takes time.

> Key point: neonatal tetanus is a disease of the cord stump, so there are two complementary preventive measures: maternal immunisation, and **clean delivery and clean cord care**. The traditional practice of applying ash, dung, ghee or soil to the stump inoculates *Clostridium tetani* directly, and chlorhexidine cord care is recommended where such practices persist.

## Clinical neonatal tetanus

| Feature |
|---|
| Normal at birth, feeds and cries normally for the first 2 days |
| Then between day 3 and day 28: inability to suck, trismus, stiffness, opisthotonos, spasms provoked by touch or light |
| High case fatality even with treatment |

The triad of "normal at birth, then stops feeding, then spasms" is the case definition used in surveillance.

## Elimination, not eradication

Maternal and neonatal tetanus elimination is defined as fewer than one neonatal tetanus case per 1,000 live births in every district. Eradication is impossible, because *Clostridium tetani* spores are ubiquitous in soil and there is no human-only reservoir. For the same reason there is **no herd immunity** for tetanus: every individual must be immunised, since no amount of community coverage protects an unimmunised person from the soil.

## Vaccines in pregnancy, in general

| Permitted | Avoided |
|---|---|
| Tetanus and diphtheria toxoid, inactivated | live vaccines in general: MMR, varicella, live attenuated influenza |
| Inactivated influenza, recommended | BCG |
| COVID-19 vaccines as per national policy | yellow fever, unless risk is high |
| Hepatitis B, if indicated | - |
| Rabies vaccine and immunoglobulin, if exposed: never withheld | - |

Note the last entry: in rabies post-exposure prophylaxis, pregnancy is never a reason to withhold treatment, because the alternative is a fatal disease.', '{"1": "A single dose at delivery is far too late: transplacental antibody transfer takes weeks, and a first dose produces only a slow low-titre primary response. The infant would be unprotected.\n\n**Would be correct if** nothing: the timing requirement of two weeks before delivery exists precisely because of this.", "2": "Tetanus toxoid is an inactivated vaccine and is specifically **recommended** in pregnancy. The blanket statement that vaccines are contraindicated is wrong: live vaccines are generally avoided, inactivated ones are not.\n\n**Would be correct if** the vaccine in question were a live attenuated one such as MMR or varicella, which are deferred until after delivery.", "3": "Tetanus immunoglobulin gives passive protection lasting a few weeks and is used for post-exposure prophylaxis of a contaminated wound in an unimmunised person, together with vaccine. It does not confer lasting protection, and it is not a substitute for immunisation in pregnancy.\n\n**Would be correct if** the woman had sustained a tetanus-prone wound and was unimmunised, where immunoglobulin plus vaccine is the correct post-exposure regimen.", "4": "BCG protects against severe childhood tuberculosis and has no effect on tetanus, and it is a live vaccine avoided in pregnancy.\n\n**Would be correct if** nothing: there is no cross-protection between these organisms."}'),
  ('CMD-0136', 'Community Medicine', 'Non-communicable diseases', 'Chronic respiratory disease', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 55-year-old woman from a rural district who has never smoked has progressive breathlessness and a fixed obstructive pattern on spirometry. She has cooked on a wood and dung stove inside her home for 35 years. Which exposure explains her disease, and what intervention addresses it at population level?', '["Occupational asbestos exposure; a national asbestos ban", "Household air pollution from solid fuel combustion; transition to clean cooking fuel such as liquefied petroleum gas or electricity, with improved ventilation as an interim measure", "Alpha-1 antitrypsin deficiency; genetic screening of the population", "Passive smoking only; smoke-free legislation in public places", "Pulmonary tuberculosis; intensified DOTS coverage"]', 1, 1, '## Household air pollution

Burning biomass (wood, dung, crop residue) or coal on an open fire or simple stove inside a poorly ventilated dwelling produces indoor concentrations of fine particulates many times the WHO guideline. Women who cook and the young children carried beside them receive the exposure.

| Outcome | Population affected |
|---|---|
| **COPD in never-smoking women** | women who cook on solid fuel |
| Acute lower respiratory infection, including pneumonia | children under five |
| Lung cancer | especially with coal |
| Ischaemic heart disease and stroke | adults |
| Low birth weight and preterm birth | exposed pregnant women |
| Cataract | women, from smoke exposure to the eye |
| Burns and scalds | children, from open fires |

```flow
Open fire indoors, no chimney
-> PM2.5 and carbon monoxide at extreme levels
-> hours of daily exposure over decades
-> chronic airway inflammation and remodelling
-> fixed airflow obstruction in a never-smoker
```

> Key point: COPD in a never-smoker is not a diagnostic puzzle in a setting where solid fuel is used for cooking. Household air pollution is among the largest environmental causes of death worldwide, and it falls almost entirely on women and young children in poor households.

## The energy ladder, and why halfway measures disappoint

| Fuel | Cleanliness |
|---|---|
| Dung, crop residue | worst |
| Wood | poor |
| Charcoal | poor |
| Kerosene | poor, plus poisoning and burn risk |
| **LPG, biogas, electricity** | clean at the point of use |

Improved biomass stoves reduce emissions but rarely enough to reach the health-based guideline, and in field use the benefit often falls short of laboratory performance because households keep the old stove for some tasks, a pattern called stove stacking. The evidence therefore points to **fuel switching**, not stove improvement, as the intervention that delivers health gains, with ventilation and chimneys as interim mitigation.

| Barrier to clean fuel | Response |
|---|---|
| Cost of the cylinder and refills | subsidy, smaller cylinders, pay-as-you-go |
| Supply and distribution in rural areas | infrastructure |
| Habit and food taste preference | community engagement, demonstration |
| Who decides household spending | engaging men as well as women |

## Why this matters for the COPD programme

A COPD service built around smoking cessation will miss these women entirely. Case finding must include never-smokers with solid-fuel exposure, and the preventive arm belongs to energy policy as much as to health, which is the intersectoral argument again.', '{"0": "Asbestos causes asbestosis, mesothelioma and lung cancer, with a restrictive rather than obstructive pattern in asbestosis, and the history gives no occupational exposure. A national asbestos ban is nonetheless a legitimate and overdue public health measure in Pakistan.\n\n**Would be correct if** she had worked in shipbreaking, insulation, cement sheeting or brake lining manufacture, with pleural plaques or a restrictive pattern.", "2": "Alpha-1 antitrypsin deficiency does cause emphysema in non-smokers, so it is a genuine differential and should be considered in early-onset or basal emphysema with a family history. But it is rare, and population genetic screening would be an extraordinarily inefficient response to a problem whose dominant cause is the cooking fire.\n\n**Would be correct if** she had early-onset basal panacinar emphysema with liver disease or a strong family history and no smoke exposure.", "3": "Second-hand tobacco smoke does cause COPD and should be asked about, and smoke-free legislation is important. But the history points to decades of biomass smoke exposure, which is a far larger exposure in this setting, and smoke-free laws for public places do not reach the kitchen.\n\n**Would be correct if** the exposure history were to a heavy smoker in the household with no solid fuel use.", "4": "Post-tuberculous lung disease is a very important cause of chronic airflow obstruction in Pakistan and must be excluded, since prior tuberculosis leaves bronchiectasis, fibrosis and obstruction. But the history given points to solid fuel, and DOTS, while essential, does not address the cooking fire.\n\n**Would be correct if** she had a history of treated pulmonary tuberculosis with radiological scarring, where post-tuberculous obstructive disease is the explanation."}'),
  ('CMD-0137', 'Community Medicine', 'Non-communicable diseases', 'Oral health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A school survey finds a high prevalence of dental caries. Which population measures are the recognised, evidence-based responses?', '["Reduction of free sugars, exposure to fluoride (water, salt or toothpaste as appropriate), twice-daily brushing with fluoride toothpaste, and integration of oral health into school health programmes", "Annual extraction of all carious teeth, with no preventive measures", "Antibiotic prophylaxis for all schoolchildren", "Avoidance of all fluoride, which causes caries", "Replacing water with fruit juice, which is a natural product"]', 0, 0, '## The two arms of caries prevention

Caries requires a susceptible tooth surface, cariogenic bacteria, fermentable substrate and time. Prevention therefore attacks the substrate and strengthens the tooth.

| Arm | Measures |
|---|---|
| **Reduce free sugars** | WHO recommends free sugars under 10% of energy intake, ideally under 5%; taxation of sugar-sweetened beverages; restriction of marketing to children; school food policy; reduce frequency as well as amount, since each exposure produces an acid attack |
| **Fluoride exposure** | fluoride toothpaste twice daily (the single most important measure globally); water fluoridation at 0.7-1.0 mg/L where natural levels are low; salt or milk fluoridation as alternatives; topical varnish and fissure sealants for high-risk children |

```flow
Fermentable sugar
-> Streptococcus mutans metabolises it
-> acid production, plaque pH falls below 5.5
-> demineralisation of enamel
-> if repeated faster than remineralisation, cavitation
FLUORIDE shifts the balance:
-> incorporated as fluorapatite, more acid resistant
-> promotes remineralisation
-> inhibits bacterial enzymes
```

> Key point: the **frequency** of sugar intake matters as much as the total amount, because each exposure drops plaque pH for 20 to 30 minutes. Sipping a sweet drink through the afternoon is far worse than consuming the same sugar at one sitting, which is the single most useful practical message to give a family.

## Fluoride: the narrow therapeutic window

| Exposure | Effect |
|---|---|
| Too little | caries |
| Optimal, about 0.7-1.0 mg/L in water | caries reduced by 25-40% |
| Excess, above 1.5 mg/L | **dental fluorosis**: mottling |
| Much higher, chronic | skeletal fluorosis, genu valgum |

Parts of Pakistan have naturally high groundwater fluoride, so the policy question there is **defluoridation**, not fluoridation. Measuring the local water before recommending anything is essential, and it is the reason a single national policy on fluoride is inappropriate.

## Why oral health belongs in public health

| Reason |
|---|
| Caries is among the commonest diseases of childhood, and largely preventable |
| It causes pain, infection, missed school and impaired eating and growth |
| Periodontal disease is associated with diabetes, in both directions, and with adverse pregnancy outcomes |
| Oral cancer, driven in Pakistan by tobacco and areca nut, is detected by oral examination |
| The risk factors, sugar and tobacco, are shared with the other major non-communicable diseases, so a common risk factor approach serves both |

That last point is the strategic argument: sugar taxation and tobacco control serve obesity, diabetes, cardiovascular disease, cancer and oral disease at the same time, which is why oral health is integrated into non-communicable disease programmes rather than run separately.', '{"1": "Extraction treats the consequence and leaves the cause untouched, so new caries follows, and the loss of teeth has lasting effects on nutrition and speech. Restorative and surgical treatment is necessary for existing disease but is not a population strategy.\n\n**Would be correct if** the question asked how to manage teeth already irreversibly damaged.", "2": "Antibiotics have no role in caries prevention. They would select resistance, cause harm and achieve nothing, since caries is driven by the local acid environment and biofilm rather than by an infection requiring systemic treatment.\n\n**Would be correct if** a child had a spreading dental abscess with systemic features, where antibiotics are an adjunct to drainage.", "3": "Fluoride prevents caries; it does not cause it. Excess fluoride causes **fluorosis**, a cosmetic and later skeletal problem, which is why the dose matters, but avoidance of all fluoride would remove the single most effective preventive measure available.\n\n**Would be correct if** the local water fluoride were already above 1.5 mg/L, where additional fluoride should indeed be avoided and defluoridation considered.", "4": "Fruit juice contains free sugars and is acidic, so it causes both caries and erosion. Being natural is irrelevant to the chemistry, and juice is counted within the free sugar limit by WHO.\n\n**Would be correct if** nothing: water and milk are the recommended drinks for children."}'),
  ('CMD-0138', 'Community Medicine', 'Non-communicable diseases', 'Substance use', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district wants to reduce harm from substance use. Which set of measures reflects the evidence on effective population-level intervention?', '["Criminal penalties for all users, with imprisonment as the principal response", "Mass media scare campaigns alone, which are the most effective single measure", "Restricting availability and marketing, raising price where a legal market exists, brief interventions in primary care, opioid substitution therapy and naloxone for opioid users, and treating dependence as a health rather than criminal matter", "Compulsory detention in rehabilitation centres for all identified users", "No intervention, since substance use is a personal choice with no public consequences"]', 2, 2, '## What works, by level

| Level | Measure | Evidence |
|---|---|---|
| Population | price and taxation where a legal market exists | strong for tobacco and alcohol |
| Population | restriction of availability: outlet density, hours, age limits | strong |
| Population | marketing and advertising restriction | moderate to strong |
| Population | drink-driving enforcement, random breath testing | strong |
| Community | school and community programmes that build skills rather than give information | modest |
| Individual | **screening and brief intervention** in primary care | strong for alcohol |
| Individual | **opioid substitution therapy** with methadone or buprenorphine | strong: reduces injecting, overdose death, HIV and crime, and retains people in care |
| Individual | **naloxone** distribution to users and families | strong: prevents overdose death |
| Individual | needle and syringe programmes | strong for blood-borne virus prevention |
| System | treating dependence as a treatable health condition | underpins all of the above |

```flow
Dependence treated as a crime
-> users hide, avoid services
-> no treatment, no clean needles, no naloxone
-> HIV, hepatitis C, overdose death, imprisonment
-> release without treatment, high relapse and overdose risk
   (tolerance has fallen: the post-release period is the
    highest-risk window for fatal overdose)
```

> Key point: dependence is a chronic relapsing condition with identifiable neurobiology, and relapse is part of its natural history rather than evidence of failed character. Services designed around that premise retain people; services designed around punishment do not, and the evidence on this is now consistent across many countries.

## Brief intervention: the FRAMES structure

| Element |
|---|
| **F**eedback on personal risk |
| **R**esponsibility for change left with the patient |
| **A**dvice to change, given clearly |
| **M**enu of options for change |
| **E**mpathic style |
| **S**elf-efficacy: building the belief that change is possible |

Delivered in 5 to 15 minutes in primary care, this has a measurable effect on hazardous alcohol use, which is why screening tools such as AUDIT and CAGE exist for routine use.

## The Pakistani context

| Substance | Notes |
|---|---|
| Tobacco, smoked and smokeless | the largest burden by far |
| Opioids, including heroin and increasingly pharmaceutical opioids | injecting drives HIV and hepatitis C transmission |
| Cannabis (charas) | widespread |
| Benzodiazepines and other prescription drugs | available over the counter, a growing problem |
| Areca nut and paan, often from childhood | oral cancer and submucous fibrosis |
| Alcohol | prohibited for Muslims, so use is hidden; harm is under-detected and includes methanol poisoning from illicit production |

The last entry matters clinically: where alcohol is illegal, presentations are late and often involve adulterated product, so methanol toxicity with blindness and acidosis must be considered.', '{"0": "Criminalisation of use has been extensively evaluated and does not reduce prevalence. It deters people from treatment, concentrates harm, fills prisons, and the period after release carries the highest risk of fatal overdose because tolerance has fallen.\n\n**Would be correct if** nothing: supply-side law enforcement against trafficking is a separate question from the criminalisation of users, and even there the health evidence favours demand reduction and harm reduction.", "1": "Scare campaigns have a poor record and can backfire, particularly with adolescents, by exaggerating prevalence and creating a sense that use is normal or by provoking reactance. Media campaigns work only as one component of a broader strategy.\n\n**Would be correct if** nothing: no serious strategy relies on fear messaging alone.", "3": "Compulsory detention has been condemned by WHO and UN agencies on both evidence and human rights grounds. Outcomes are poor, relapse rates after release are very high, and abuses in such centres are extensively documented.\n\n**Would be correct if** nothing: voluntary, community-based treatment is both more effective and more ethical.", "4": "Substance use has substantial consequences for others: blood-borne virus transmission, road traffic injury, violence, household poverty, child neglect, and the cost of acute care. The externalities are the public health justification for acting.\n\n**Would be correct if** nothing: the premise that there are no public consequences is factually wrong."}'),
  ('CMD-0139', 'Community Medicine', 'Non-communicable diseases', 'Non-communicable disease surveillance', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'What is the WHO STEPwise approach to non-communicable disease risk factor surveillance, and what are its three steps?', '["A three-stage treatment protocol escalating from lifestyle advice to one drug and then to combination therapy", "A standardised, staged survey method: Step 1 questionnaire on behavioural risk factors, Step 2 simple physical measurements, Step 3 biochemical measurements", "A method of grading tumours by stage", "A three-tier referral system from primary to tertiary care", "A staged withdrawal of tobacco products from the market over three years"]', 1, 1, '## The STEPS instrument

STEPS gives countries a standardised, comparable way to measure non-communicable disease risk factors, with the steps chosen so that a country can begin with what it can afford and add the rest later.

| Step | Content | Requires |
|---|---|---|
| **Step 1: Questionnaire** | tobacco use, alcohol use, diet (fruit and vegetable intake, salt), physical activity, history of raised blood pressure and diabetes, cervical cancer screening | interviewers only |
| **Step 2: Physical measurements** | height, weight, waist circumference, blood pressure, heart rate | simple equipment |
| **Step 3: Biochemical measurements** | fasting blood glucose, total cholesterol, HDL, triglycerides, urinary sodium and creatinine | laboratory capacity |

```flow
Step 1 alone -> behavioural risk factors, comparable internationally
+ Step 2 -> obesity and raised blood pressure prevalence
+ Step 3 -> diabetes, dyslipidaemia, salt intake
=> the full risk factor profile for planning and monitoring
```

> Key point: the design principle is **expandability with comparability**. A country doing only Step 1 can still compare its results with others and with its own earlier rounds, and adding steps does not invalidate the earlier data. Repeating the survey every five years is what turns it from a snapshot into surveillance.

## Why risk factor surveillance rather than disease surveillance

Non-communicable diseases develop over decades, so by the time incidence changes the opportunity for prevention has passed. Risk factors change first, which makes them the early indicator of whether policy is working.

| Monitored risk factor | Policy it evaluates |
|---|---|
| Tobacco use prevalence | taxation, MPOWER measures |
| Salt intake (urinary sodium) | reformulation and labelling |
| Obesity prevalence | food and activity policy |
| Raised blood pressure, treated and controlled | hypertension programme |
| Raised fasting glucose, awareness and control | diabetes programme |
| Physical inactivity | urban design, workplace and school policy |

## The global monitoring framework

WHO''s framework sets nine voluntary global targets to be measured against a 2010 baseline, including a 25% relative reduction in premature mortality from the four main non-communicable diseases, a 30% relative reduction in salt intake, a 30% relative reduction in tobacco use, a 25% relative reduction in raised blood pressure, and no rise in diabetes and obesity. The SDG target is a one-third reduction in premature non-communicable disease mortality by 2030.

| Why "premature" mortality is the headline indicator |
|---|
| It is measured as the probability of dying between ages 30 and 70 from the four main NCDs |
| It excludes deaths at ages where they are unavoidable, so it reflects what policy can change |
| It is calculable from vital registration or from survey-based estimates |', '{"0": "This describes a therapeutic escalation protocol, such as those used in hypertension or diabetes guidelines. STEPS is a surveillance instrument, not a treatment algorithm.\n\n**Would be correct if** the question concerned a stepped-care treatment protocol.", "2": "Tumour staging uses systems such as TNM and the FIGO staging for gynaecological cancers. STEPS has nothing to do with cancer staging.\n\n**Would be correct if** the question asked about TNM staging.", "3": "A three-tier referral structure is a feature of health service organisation, covering primary, secondary and tertiary levels. It is unrelated to risk factor surveillance.\n\n**Would be correct if** the question concerned levels of health care delivery.", "4": "A phased withdrawal of tobacco products, sometimes proposed as a tobacco endgame measure or generational sales ban, is a policy idea rather than a surveillance method, and it is not what STEPS means.\n\n**Would be correct if** the question concerned proposed tobacco endgame strategies."}'),
  ('CMD-0140', 'Community Medicine', 'Non-communicable diseases', 'Chronic kidney disease', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Chronic kidney disease is rising in Pakistan, and dialysis capacity cannot meet demand. Which approach offers the greatest population benefit?', '["Building dialysis units in every district as the primary strategy", "Screening the entire population annually with renal ultrasound", "Prevention and early detection through control of diabetes and hypertension, avoidance of nephrotoxins, and detection by urine protein and serum creatinine in high-risk groups", "Restricting protein intake across the whole population", "Relying on transplantation, since it is cheaper than prevention"]', 2, 2, '## Why prevention rather than replacement

| Stage of intervention | Cost per patient | Population reach |
|---|---|---|
| Prevention and early treatment | low | very wide |
| Slowing progression in known CKD | moderate | wide |
| Dialysis | very high, lifelong | narrow |
| Transplantation | high initially, then lower than dialysis | very narrow, limited by organ availability |

A single haemodialysis patient consumes resources sufficient to treat hundreds of people with hypertension or diabetes. In a system that cannot afford dialysis for all who need it, the only strategy with population reach is to reduce the number who reach end-stage disease.

## The causes, and what can be done about each

| Cause | Preventive action |
|---|---|
| **Diabetic nephropathy** | glycaemic control, blood pressure control, ACE inhibitor or ARB, SGLT2 inhibitor, annual albuminuria screening |
| **Hypertensive nephrosclerosis** | detection and control of blood pressure |
| Glomerulonephritis | treatment of streptococcal infection, management of chronic glomerular disease |
| Obstructive uropathy and stones | high fluid intake, treatment of obstruction, management of stone disease |
| Chronic infection and reflux in children | detection and management of urinary tract infection and reflux |
| **Nephrotoxins** | avoid NSAID overuse, aminoglycosides where avoidable, unregulated herbal and heavy-metal-containing remedies, contrast without precautions |
| Infections: hepatitis B and C, HIV | vaccination, injection safety, treatment |

```flow
Diabetes or hypertension uncontrolled
-> glomerular hyperfiltration and damage
-> ALBUMINURIA (the earliest marker)
-> declining GFR
-> CKD stages 3-4
-> end-stage renal disease
=> intervene at the albuminuria stage: progression can be slowed
   substantially, and sometimes halted
```

> Key point: albuminuria is the earliest and most actionable marker. Screening a high-risk group, meaning people with diabetes, hypertension, cardiovascular disease, a family history of kidney disease or a history of acute kidney injury, with a urine albumin-to-creatinine ratio and a serum creatinine is cheap and changes management. Screening the general population is not recommended, because the yield is low and the harms of false positives are real.

## Staging, which guides action

| Stage | eGFR (mL/min/1.73 m2) |
|---|---|
| 1 | 90 or more, with evidence of kidney damage |
| 2 | 60-89, with damage |
| 3a | 45-59 |
| 3b | 30-44 |
| 4 | 15-29 |
| 5 | under 15, or on dialysis |

Albuminuria is staged alongside (A1, A2, A3), because the two together predict outcome far better than either alone.

## The Pakistani particulars

| Factor |
|---|
| High and rising diabetes prevalence, with onset at a younger age |
| Widespread unregulated over-the-counter NSAID and antibiotic use |
| Unregulated herbal remedies, some containing heavy metals |
| High burden of hepatitis B and C from unsafe injections, both nephrotoxic through immune complex disease |
| Stone disease in hot climates with low fluid intake |
| Out-of-pocket financing, so dialysis impoverishes families or is simply not accessed |

The last point is the ethical heart of the matter: in a system financed out of pocket, the choice between prevention and dialysis is not abstract, because families sell land to pay for treatment that prevention would have made unnecessary.', '{"0": "Dialysis units are needed, and people with established end-stage disease must not be abandoned, so capacity should grow. But as a **primary strategy** it is the most expensive option available, reaches the fewest people, and does nothing to reduce the number arriving at end-stage disease.\n\n**Would be correct if** the question asked how to provide for patients who have already reached end-stage renal failure.", "1": "Renal ultrasound detects structural abnormality, obstruction and reduced renal size, but it is a poor screening test for chronic kidney disease, which is defined and detected biochemically. Universal annual ultrasound would be enormously expensive with a low yield.\n\n**Would be correct if** the clinical question were obstruction, stones, a renal mass or polycystic kidney disease, where ultrasound is the appropriate investigation.", "3": "Protein restriction has a limited role in advanced chronic kidney disease under dietetic supervision, but applying it to a whole population, including growing children, pregnant women and the undernourished, would cause serious harm in a country where protein-energy malnutrition remains a problem.\n\n**Would be correct if** the question concerned dietary management of an individual with advanced CKD under supervision.", "4": "Transplantation is the best outcome for a suitable individual and is cheaper than long-term dialysis over time, so it should be developed. But it is limited by organ availability, surgical and immunological capacity, and lifelong immunosuppression costs, so it cannot substitute for prevention at population scale. The claim that it is cheaper than prevention is wrong by a wide margin.\n\n**Would be correct if** the comparison were transplantation against lifelong dialysis for an individual patient, where transplantation is indeed the more cost-effective of the two."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0121' AND 'CMD-0140';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
