---
layout: ../../layouts/Post.astro
title: A High-Ride Fastball Environment in the New England Collegiate Baseball League
metaTitle: A high-ride fastball environment in the NECBL
subtitle: What six seasons of TrackMan data reveal about four-seam movement, scouting context, and the limits of attributing that movement with data presented
description: Six seasons of NECBL TrackMan data show 2026 four-seam fastballs averaging 19.96 inches of IVB, 1.03 inches above a trend- and kinematics-adjusted expectation.
summary: Six seasons of NECBL TrackMan data (2021–2026, 108,351 four-seam fastballs) show 2026 fastballs carrying more ride than expected. Four-seamers averaged 19.96 inches of induced vertical break against a model prediction of 18.94, built from velocity, spin, release point and extension. That +1.03-inch gap (95% interval 0.28–1.76) is consistent with the league’s prominent-seamed ball adding ride, though observational data can’t prove the ball is the cause.
keywords: [induced vertical break, TrackMan, collegiate baseball, seam height, fastball ride, baseball aerodynamics, NECBL]
alsoOn: { name: Substack, url: "https://nategrace.substack.com/p/a-high-ride-fastball-environment" }
order: 1
ogImage: og/og-high-ride-fastball.png
ogImageAlt: The NECBL Rawlings baseball beside a low-seam conference ball, with the study title
---

## Abstract

Ball construction can impact aerodynamics, but the established relationship between seam height and drag does not automatically imply a predictable change in fastball lift. This observational case study characterized the 2026 New England Collegiate Baseball League (NECBL) pitching environment. Analysis found that Rawlings balls of the same specification, bearing the marking “EBLH4,” were used throughout the 2026 NECBL season. A supplied photograph shows visually greater seam prominence than a Diamond D1-Pro LS low-seam conference baseball. A de-identified player audit covered all 421,144 source rows from the 2021-2026 seasons after quality and confidence filters. The four-seam-specific analysis included 108,351 pitches, including 60 pitcher-season profiles from the 2026 season. The pitch-weighted 2026 four-seam fastball averaged 88.9 MPH, 2,260 RPM, and 19.9 inches of vertical break (IVB; profile-bootstrap 95% interval: 19.25-20.67). The 2021-2025 historical mean was 19.1 inches, for an unadjusted difference of +0.88 inches. A weighted historical model adjusting for velocity, spin rate, release height, absolute release side, extension, handedness, nonlinear velocity and spin terms, and a linear season trend predicted 18.94 inches of vertical break in 2026. The adjusted residual was 1.03 inches (95% interval: 0.28-1.76) and remained between +1.05 and 1.29 inches across minimum-count thresholds. The 2026 whiff rate was 12.9%, compared to 12% in 2021-2025; these rates are descriptive but cannot be assigned to IVB or ball construction. A 2023 SEC research sample at 16.5 ±4.2 inches and a 2026 industry estimate of 16.2 inches place the NECBL value in a high-IVB range. The evidence supports the view that the NECBL favors pitchers with vertical movement rather than horizontal movement. Causal attribution requires a randomized same-day ball crossover.

*Keywords: induced vertical break; TrackMan; collegiate baseball; seam height; fastball ride; baseball aerodynamics; NECBL*

### What this paper claims and does not claim

| Supported by evidence | Not supported by evidence |
|---|---|
| 2021-2026 NECBL seasons are high-IVB four-seam environments. | The Rawlings baseball caused an exact difference in IVB |
| 2026 value is above internal historical explanations after adjustment for measured pitch and release characteristics. | The photographed seam difference is a physical seam-height measurement. |
| The pattern is aerodynamically plausible and consistent with a seam-related hypothesis. | Historical NECBL seasons used the exact same baseball, or external college samples are interchangeable controls. |

## 1. Introduction

Summer collegiate baseball creates an unusual environment, despite being considered one of the polishing steps before the best young amateur players enter their professional careers. Pitchers arrive from different programs, and train under revolving development systems. This combination makes a league-wide tracking archive valuable from a scouting and player development standpoint, but also creates a translation problem, as raw data can be impacted by league standards, environmental conditions, or a combination of the two.

The practical question motivating this study was simple: do NECBL baseballs exhibit an unusually different pitch movement environment, and is that environment consistent with an aerodynamic hypothesis created by the league ball’s visibly prominent seams? The question is deliberately framed at the environment level. Without NCAA pitch-level data from the same pitchers in this study, the study does not directly estimate how many inches of induced vertical break are caused by changing from one baseball to another.

TrackMan defines Induced Vertical Break as the vertical distance between the observed plate crossing and the location the pitch would have reached under a gravity-affected straight-line reference trajectory (TrackMan, 2026). That metric is conceptually distinct from Vertical Break, which uses a gravity-free reference. This study therefore analyzes IVB only; those fields are not merged or treated as synonyms.

### 1.1 Why seams are a plausible mechanism

Baseball seams can affect flight in at least two ways. Surface roughness and seam relief change boundary-layer behavior and drag. In a controlled full-flight study, high, medium, and low-seam balls produced mean drag coefficients of approximately 0.42, 0.39, and 0.34 respectively (Kensrud et al., 2015). A broader still-air experiment likewise found that lift and drag depended on speed, spin roughness, and seam orientation (Kensrud & Smith, 2018). Those results provide strong evidence that seam construction matters aerodynamically.

The same articles establish an important boundary. Kensrud et al. reported a mean lift coefficient near 0.26 and did not find lift to be sensitive to seam height in that experiment; Kensrud and Smith reached a similar conclusion for baseball lift across the tested orientations and seam heights. Published seam height evidence is strongest for drag and carry, not an automatic increase to IVB. This tension prevents a simplistic “higher seam means more rise” claim and is why a tracking-based case study is useful.

Seams may also generate a seam-shifted wake. Smith and Smith (2021) demonstrated repeatable trajectory differences when seam orientation changed relative to the spin axis and flight direction, with larger effects for balls with larger seams. Ordinary TrackMan movement fields cannot directly identify that mechanism because doing so requires a measured spin axis that can be compared with a movement-inferred axis, plus reliable seam-orientation information. This paper therefore uses the language “consistent with non-Magnus seam effects” only when appropriate, it does not claim to have detected seam-shifted wake.

### 1.2 Collegiate movement context

Public collegiate pitch-shape baselines are limited. Giordano et al. (2024) reported 509 first inning four-seam fastballs from 51 Southeastern Conference (SEC) pitchers in 2023: 91.5 ± 2.6 mph, 16.5 ± 4.2 inches of vertical break, and 11 ± 4.4 inches of arm-side horizontal break. Their vertical break definition matches the gravity-adjusted IVB concept used here. An open TrackMan dataset published by Pifer (2024a, 2024b) provides 3,344 pitches from 21 collegiate exhibition games, but represents a single-stadium exhibition sample rather than an NCAA norm. Moreover, Paradigm PDS (2026) reported a midseason estimate based on more than seven million college pitches overall: 2026 four-seam IVB averaged 16.2 inches nationally and 16.9 inches in the Power 4. Its scale is useful, but methods and exact denominator were not publicly specified.

These sources create a triangulated baseline rather than a control group. They consistently place a 19-20 inch league mean in a high-IVB range, yet their pitchers, velocities, parks, ball models, seasons, and inclusion rules differ. The NECBL’s archive from the last 6 seasons is therefore the principal reference in this paper; external data is only used to establish plausibility and scale.

### 1.3 Study objectives

- Characterize the complete supplied 2021-2026 NECBL four-seam movement environment.
- Compare 2026 with 2021-2025 without assuming historical ball-model continuity.
- Estimate historical expected-IVB model from measured velocity, spin, release point, and handedness.
- Describe, without causal attribution, whether the 2026 movement environment coincided with changes in whiff and zone-related outcomes.
- Translate the findings into scouting, pitch design, and data-governance actions.

## 2. Materials and methods

### 2.1 Study setting

The NECBL is a summer collegiate league operating across the New England region. The supplied audit contained de-identified TrackMan records from the 2021 through 2026 NECBL seasons. The source inventory contained 421,144 pitch rows. Across all seasons, 345,031 pitches were study-eligible. The primary four-seam sample contained 108,351 pitches.

### 2.2 Baseball identification and visual documentation

The 2026 NECBL-used Rawlings baseballs of the same specification across the season are identified by the marking “CHINA EBLH4.” The comparison ball is labeled Diamond D1-PRO LS. Diamond Sports officially lists the D1-PRO LS as a low-seam baseball (Diamond Sports, 2026). The supplied photograph is retained as a qualitative visual comparison; and supports a statement about seam prominence, not a numeric seam-height difference.

![Two baseballs side by side on a black background: the NECBL Rawlings ball on the left and a Diamond D1-Pro LS conference ball on the right, whose seams sit visibly flatter.](../../assets/writing/high-ride-fastball/fig1-baseballs.jpg)

*Figure 1. Visual comparison of the Rawlings baseball used in the 2026 NECBL environment (left) and a Diamond D1-Pro LS low-seam conference baseball (right). The Rawlings ball displays a greater seam prominence than the conference ball.*

### 2.3 Metric definitions

| Metric | Operational definition |
|---|---|
| Induced Vertical Break (IVB) | TrackMan Induced Vertical Break, in inches; gravity-adjusted. |
| Horizontal Break (HB) | TrackMan Horizontal Break; in inches; arm-side magnitude reported as an absolute value. |
| Whiff rate | Swinging strikes divided by total pitches |
| TrackMan zone | TrackMan’s recorded zone classification |
| Elevated location | Prespecified as the upper one-third of the TrackMan zone and all locations above it. |
| Out-of-zone whiff | Any swinging strike outside the TrackMan zone divided by all pitches |
| Foul rate | Foul balls divided by all pitches |
| Called-Strike plus Whiff rate | Called strike plus swinging strikes divided by all pitches. |

### 2.4 Data quality and analytic sample

Pitch identifiers were checked across objects; no duplicate Pitch UID rows were detected. The audit standardized pitch-type naming, retained IVB, VertBreak, and pfxz as separate fields, converted likely metric units, and excluded non-pitch or nonofficial source rows under the supplied filtering rules. It also flagged physically implausible velocity, spin, movement, release height, and extension values before the study sample was created.

Availability was high for velocity, spin rate, IVB, HB, and release geometry in the filtered sample. Spin efficiency was absent throughout the audit outputs and is not analyzed. Some historical subsets had material IVB missingness; park-adjusted claims are therefore avoided. These omissions matter because active spin, approach angle, park, weather, and unit calibration could explain part of a movement residual.

### 2.5 Statistical analysis

Season means were pitch-weighted. Uncertainty around season means and cross-season differences was estimated  with 5,000 nonparametric bootstrap resamples at the pitcher-season profile level while preserving pitch-count weights. This choice prevents a high-volume pitcher from being treated as thousands of independent pitcher-level observations while retaining the environment’s actual pitch distribution.

The historical expected-IVB model was fit to 1,591 four-seam pitcher profiles (pitchers whose fastball movement favors vertical break over horizontal break) using weighted least squares, with four-seam pitch count as the weight. Predictors were mean velocity, velocity squared, mean spin rate, spin rate squared, velocity-by-spin interaction, release height, absolute release side, extension, pitcher handedness, and a linear season trend. The model generated an expected IVB for each of 60 2026 pitcher’s season profiles. The league environment residual was the pitch-weighted mean of observed minus expected IVB. Three specifications were emphasized: (1) the raw 2026 versus 2021-2025 difference; (2) a pooled historical kinematic model without a time trend; and (3) the primary kinematic model with a linear season trend. Sensitivity analyses required at least 30 four-seams per season profile. All intervals are descriptive bootstrap intervals. They quantify sampling stability under the model and supplied data; they are not confidence intervals for a causal ball effect.

### 2.6 External benchmarks

External values were included only when their movement definition was compatible with gravity-adjusted IVB or clearly labeled as an industry estimate. The SEC research sample and 2026 industry values were not pooled into the historical model. NCAA seam-height and carry results were used to frame aerodynamics, not to estimate the study balls’ seam heights. Specifically, the NCAA reported nominal values of 0.031 inches for the flat-seam championship ball and 0.048 inches for the former raised-seam ball, a 0.017 inch or 54.8% difference, along with an approximately 20-foot batted-ball carry change in testing (NCAA, 2014). That carry result concerns batted-ball drag and is not evidence of a 20-foot-or any direct pitch movement change.

## 3. Results

### 3.1 Season-level movement environment

The 2026 four-seam sample comprised 23,468 pitches from 60 pitcher season profiles. Mean velocity was 88.9 mph, mean spin rate was 2,260 rpm, mean IVB was 20 inches, the 90th percentile IVB was 24 inches, and arm-side HB magnitude averaged 9.5 inches. The profile-bootstrap 95% interval around the 2026 IVB mean was 19.25 to 20.67 inches.

The pitch-weighted 2021-2025 historical reference comprised 107,197 and averaged 89 mph, 2,227 rpm and 19.1 inches of IVB. Relative to that baseline, 2026 velocity was 0.15 mph lower, spin was 34 rpm higher, and IVB was 0.88 inches higher. The 2026 release point was 0.08 feet lower on average and extension was 0.14 feet greater. Those geometry differences motivated multivariable adjustment rather than a raw comparison alone.

*Table 1. NECBL four-seam movement by season. Intervals are based on 5,000 season profile bootstrap resamples.*

| Season | Pitches | Velo | Spin | Mean IVB | 95% interval | P90 IVB |
|---|--:|--:|--:|--:|--:|--:|
| 2021 | 6,325 | 88.64 | 2,191 | 19.45 | 18.91-19.98 | 23.88 |
| 2022 | 26,982 | 88.73 | 2,217 | 18.90 | 18.60-19.20 | 22.81 |
| 2023 | 21,659 | 89.06 | 2,221 | 18.99 | 18.64-19.33 | 23.04 |
| 2024 | 24,632 | 89.04 | 2,245 | 19.34 | 19.01-19.68 | 23.39 |
| 2025 | 27,599 | 89.40 | 2,232 | 19.03 | 18.73-19.30 | 23.03 |
| 2026 | 23,468 | 88.88 | 2,260 | 19.96 | 19.25-20.67 | 23.95 |

![Line chart titled “The 2026 NECBL four-seam environment reached the series high.” Pitch-weighted seasonal IVB means with 95% intervals: 2021 19.45, 2022 18.90, 2023 18.99, 2024 19.34, 2025 19.03, 2026 19.96 inches. Reference lines: 2023 SEC research sample 16.5 inches and 2026 national industry estimate 16.2 inches. The values are listed in Table 1.](../../assets/writing/high-ride-fastball/fig2-ivb-by-season.png)

*Figure 2. NECBL four-seam IVB means by season with 95% profile bootstrap intervals. External horizontal lines are context only: Giordano et al.’s 2023 SEC research sample (16.5 inches) and Paradigm PDS’s 2026 national industry estimate (16.2 inches). Samples are not matched controls.*

### 3.2 Historical expected-IVB model

The pooled kinematic model predicted a pitch-weighted 2026 mean of 18.8 inches, yielding a +1.17 inch residual (95% interval: 0.48 to 1.84). Adding a linear season trend raised the expected value to 19 inches and produced the primary adjusted residual of +1.03 inches (95% interval: 0.28 to 1.76). The 2026 observed mean was therefore 5.4% above its trend-adjusted historical expectation.

The result was not driven by the lowest-count profiles. Across minimum thresholds that had 5-30 four-seams, the adjusted residual remained positive and ranged from +1.05 to +1.29 inches. Because the same positive pattern persisted when low-volume profiles were removed, the high-IVB result is more plausibly an environment-wide shift than a single-pitcher artifact. It remains observational and may still reflect omitted active spin, seam orientation, ballpark, or weather.

![Interval chart titled “The 2026 excess remained positive across model specifications.” 2026 IVB difference relative to the 2021-2025 reference: raw difference +0.88 inches [0.13, 1.60]; kinematic adjustment +1.17 [0.48, 1.84]; kinematics plus time trend +1.03 [0.28, 1.76]. All intervals sit above zero.](../../assets/writing/high-ride-fastball/fig3-model-specifications.png)

*Figure 3. Estimated 2026 four-seam IVB difference relative to the 2021-2025 NECBL reference under raw, kinematics-adjusted, and kinematics-plus-time-trend specifications. Intervals are based on 5,000 profile bootstrap resamples. These are environment differences, not causal ball effects.*

*Table 2. Sensitivity of the trend-adjusted 2026 IVB residual to minimum pitcher-season four-seam counts.*

| 2026 inclusion rule | Profiles | Adjusted residual |
|---|--:|--:|
| All profiles | 60 | +1.03 |
| ≥5 four-seams | 57 | +1.05 |
| ≥10 four-seams | 53 | +1.14 |
| ≥15 four-seams | 45 | +1.27 |
| ≥20 four-seams | 41 | +1.29 |
| ≥25 four-seams | 34 | +1.11 |
| ≥30 four-seams | 28 | +1.08 |

### 3.3 External collegiate context

The 2026 NECBL mean exceeded the 2023 SEC research mean by 3.5 inches even though the SEC sample averaged 2.6 mph faster. It also exceeded the 2026 national and Power 4 estimates by 3.8 and 3.1 inches, respectively. Those differences are large enough to establish that the supplied NECBL sample occupies a high-IVB environment. They cannot be directly interpreted as 1:1 comparisons because pitcher quality, classification, timing, weather, are not matched.

*Table 3. External fastball movement context. Values are descriptive.*

| Environment | Design | Sample | Velocity | IVB | Source |
|---|---|---|---|---|---|
| 2026 NECBL analytic sample | Complete supplied season freeze | 1,154 four-seams | 88.88 mph | 19.96 in | Study result |
| 2023 SEC research sample | First inning; ≥4 four-seams; 51 pitchers | 509 four-seams | 91.52 ± 2.61 mph | 16.5 ± 4.2 in | Giordano et al. (2024) |
| 2026 national industry estimate | Midseason, multi-program database | >7 million pitches overall | Not reported for all four-seams | 16.2 in | Paradigm PDS (2026) |
| 2026 Power 4 industry estimate | Midseason, multi-program database | Subset not reported | 91.5 mph | 16.9 in | Paradigm PDS (2026) |

## 4. Discussion

### 4.1 What the evidence establishes

The complete supplied 2026 NECBL sample produced the highest pitch-weighted four-seam IVB mean in a six season archive. The difference persisted after accounting for the measured movement inputs available in both the historical and 2026 aggregate data and after excluding low-volume profiles. External research and industry estimates independently place the 20 inch value well above a typical collegiate reference range. The central empirical conclusion is therefore robust, the NECBL is massively a high-ride fastball environment.

The most useful number from a baseball operations standpoint is not the 0.9 inch raw difference alone. The +1.03 inch trend-adjusted residual indicates how far the 2026 environment sat above the movement expected from its historical combination of velocity, spin, release height, release side, extension, handedness, and time. The residual is a context index. It can be used to temper cross-environment evaluation translations, but should not be attached to each pitcher as if every pitch received an identical ball-driven boost.

### 4.2 How the baseball hypothesis fits

The 2026 NECBL baseball is visually more prominent-seamed than the Diamond D1-Pro LS, and all 2026 NECBL games used the Rawlings baseballs of the same specification. Aerodynamic literature shows that seams, roughness, and seam orientation can meaningfully alter drag and can generate asymmetric wake forces. Those facts make a ball-related mechanism plausible.

The most directly relevant full-flight seam height study found large drag differences but no lift sensitivity to seam height under its test conditions. A league-wide residual could also result from pitcher selection, grip adaptations, active spin changes, seam orientation, weather, or tagging practices. The appropriate conclusion is therefore “consistent with the prominent seam hypothesis,” not “caused by the raised-seam ball.”

### 4.3 Applying to baseball operations

**Scouting:** Report raw IVB with the context of a residual. A pitcher at 20 inches of vertical break in this sample was close to the league environment mean, not the outlier he would have been had he posted it in another league.

**Player development:** Evaluate whether the pitcher’s shape is high relative to his own arm slot and velocity, avoiding IVB in isolation considering the inflation within the NECBL.

**Arsenal design:** Use fastball plane, horizontal break, location, vertical approach angle before considering vertical movement.

### 4.4 Recommended operational model

For internal use, pitches can be assigned an environment-adjusted ride value:

<p class="formula">Environment-Adjusted Ride = observed IVB − expected IVB</p>

Expected IVB should be estimated from a pitch-level model containing velocity, spin, release point, extension, handedness, location, with flexible nonlinear terms. The model should refit by season and ball environment rather than freeze indefinitely.

## 5. Limitations

- No randomized ball comparison. Analysis cannot separate ball effects from all other conditions.
- Aggregate modeling. The adjusted model uses pitcher-season means, so it cannot exploit pitch variation, or model pitch-level binomial outcomes.
- External benchmark mismatch. Published SEC and industry estimates use different pitchers, velocities, and ball environments.

## 6. Conclusion

The 2026 NECBL analytic sample produced a four-seam movement environment with 20 inches of mean IVB. That value was 0.9 inches above the 2021-2025 league baseline and 1.03 inches above a trend and kinematics-adjusted historical expectation, with a positive result across every minimum-count sensitivity test. Peer-reviewed and industry collegiate references also place the environment in a high-IVB range.

The league’s Rawlings ball, bearing the CHINA EBLH4 marking, appears more prominent-seamed than a Diamond D1-PRO LS low-seam ball in the supplied photograph. Aerodynamic literature makes seams a credible explanatory mechanism, but neither the photograph nor observational tracking design can convert that credibility into direct causal proof. The conclusion is exact, the NECBL movement environment is consistent with the prominent-seam hypothesis.

## References

<ul class="refs">
<li>Diamond Sports. (2026). Pro, college & adult baseballs: D1-PRO LS. <a href="https://www.diamond-sports.com/pro-college-adult-baseballs">https://www.diamond-sports.com/pro-college-adult-baseballs</a></li>
<li>Farrel, Z., Cocco, A. R., Dichiara, E. J., Jones, P. C., Skutnik, B. C., Crotin, R. L., Rimer, E., Ivey, P., & Caruso, J. F. (2023). Pitch release speed predictors for Division I collegiate baseball players. Isokinetics and Exercise Science, 31(4), 319-328. <a href="https://doi.org/10.3233/IES-220133">https://doi.org/10.3233/IES-220133</a></li>
<li>Giordano, K. A., Schmitt, A., Nebel, A., Yanagita, Y., & Oliver, G. D. (2024). Normative in-game data for collegiate baseball pitchers using markerless tracking technology. Orthopaedic Journal of Sports Medicine, 12(10). <a href="https://doi.org/10.1177/23259671241274137">https://doi.org/10.1177/23259671241274137</a></li>
<li>Kato, M., & Yanai, T. (2025). Are typical fastballs for a given throwing arm angle easier to hit? A game analysis of US Major League Baseball. International Journal of Sports Science & Coaching. Advance online publication. <a href="https://doi.org/10.1177/17479541251378897">https://doi.org/10.1177/17479541251378897</a></li>
<li>Kensrud, J. R., Smith, L. V., Nathan, A. M., & Nevins, D. (2015). Relating baseball seam height to carry distance. Procedia Engineering, 112, 406-411. <a href="https://doi.org/10.1016/j.proeng.2015.07.216">https://doi.org/10.1016/j.proeng.2015.07.216</a></li>
<li>Kensrud, J. R., & Smith, L. V. (2018). Drag and lift measurements of solid sports balls in still air. Proceedings of the Institution of Mechanical Engineers, Part P: Journal of Sports Engineering and Technology, 232(3), 255-263. <a href="https://doi.org/10.1177/1754337117740749">https://doi.org/10.1177/1754337117740749</a></li>
<li>National Collegiate Athletic Association. (2014, January 10). Division I committee changes to flat-seamed baseballs for 2015 championship. <a href="https://www.ncaa.com/news/baseball/article/2013-11-05/di-committee-changes-flat-seamed-baseballs-2015-championship">https://www.ncaa.com/news/baseball/article/2013-11-05/di-committee-changes-flat-seamed-baseballs-2015-championship</a></li>
<li>New England Collegiate Baseball League. (2026). About the NECBL. <a href="https://necbl.com/About">https://necbl.com/About</a></li>
<li>Paradigm PDS. (2026, April 27). The four-seam fastball is changing college baseball-just not how you think. 11Point7. <a href="https://www.11point7.com/news/the-four-seam-fastball-is-changing-college-baseball----just-not-how-you-think">https://www.11point7.com/news/the-four-seam-fastball-is-changing-college-baseball----just-not-how-you-think</a></li>
<li>Pifer, N. D. (2024a). Optical tracking data from college baseball scrimmages (Version 3) [Data set]. Mendeley Data. <a href="https://doi.org/10.17632/xfnz6mkdzm.3">https://doi.org/10.17632/xfnz6mkdzm.3</a></li>
<li>Pifer, N. D. (2024b). Pitch-level college baseball data captured by optical tracking technology. Data in Brief, 57, 111049. <a href="https://doi.org/10.1016/j.dib.2024.111049">https://doi.org/10.1016/j.dib.2024.111049</a></li>
<li>Smith, A. W., & Smith, B. L. (2021). Using baseball seams to alter a pitch direction: The seam shifted wake. Proceedings of the Institution of Mechanical Engineers, Part P: Journal of Sports Engineering and Technology, 235(1), 21-28. <a href="https://doi.org/10.1177/1754337120961609">https://doi.org/10.1177/1754337120961609</a></li>
<li>TrackMan. (2026, February 19). Radar glossary of terms-Baseball. <a href="https://support.trackmanbaseball.com/hc/en-us/articles/5089413493787-Radar-Glossary-Of-Terms">https://support.trackmanbaseball.com/hc/en-us/articles/5089413493787-Radar-Glossary-Of-Terms</a></li>
</ul>
