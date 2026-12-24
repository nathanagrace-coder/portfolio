// Facts about Nathan, taken from the résumé (Nathan_Grace_Resume.pdf, Dec 2026).
// Nothing here is invented; anything unverified is an [ADD: ...] placeholder.

export const person = {
  name: 'Nathan Grace',
  email: 'nathanagrace@gmail.com',
  linkedin: 'https://www.linkedin.com/in/nathan-grace-mba',
  linkedinLabel: 'linkedin.com/in/nathan-grace-mba',
  jobTitle: 'Director of Analytics, Northeastern University Baseball',
  pitch:
    'Baseball operations and analytics professional who builds authenticated R Shiny portals and communicates critical information to coaches and scouts.',
  seeking: '2027 co-op: baseball operations, scouting or analytics',
};

export const quickFacts = [
  { label: 'Current role', value: 'Director of Analytics, Northeastern Baseball' },
  { label: 'MBA', value: 'Northeastern, Analytics (expected 2028)' },
  { label: 'Scouting', value: 'Northeast Area Scout, Reliance Baseball' },
  { label: 'Seeking', value: '2027 co-op: baseball ops, scouting, analytics' },
];

export const education = [
  { school: 'Northeastern University, D’Amore-McKim School of Business', place: 'Boston, MA', degree: 'Candidate for Master of Business Administration, Concentration in Analytics', date: 'Expected May 2028' },
  { school: 'Johnson & Wales University', place: 'Providence, RI', degree: 'Bachelor of Science in Sports, Entertainment, and Event Management · GPA 3.94', date: 'May 2026' },
];

export const roles = [
  {
    org: 'Reliance Baseball', place: 'Remote · Contract', title: 'Northeast Area Scout',
    dates: 'September 2026 – present', start: '2026-09',
    bullets: [
      'Scout amateur and college players for the MLB Draft within about 90 miles of Boston.',
      'Write 20–80 scouting reports and player evaluations on draft prospects for Reliance’s operations team.',
      'Build relationships with players, families, coaches and college programs across the territory.',
    ],
  },
  {
    org: 'Northeastern University Baseball', place: 'Boston, MA', title: 'Director of Analytics',
    dates: 'September 2026 – present', start: '2026-09',
    bullets: [
      'Support player-development technology involving TruMedia, HitTrax and Blast Motion, including equipment calibration, data review, and communication with coaches and players.',
      'Designed and developed an authenticated R Shiny portal integrating player data, video resources, goals, meetings, practice assignments, development logs and analytical reporting.',
      'Gather requirements from baseball personnel and translate feedback into accessible application features, models, visualizations and instructional resources.',
    ],
  },
  {
    org: 'Newport Gulls Baseball Club (NECBL)', place: 'Newport, RI', title: 'Director of Analytics and Scout Liaison',
    dates: 'January 2026 – August 2026', start: '2026-01',
    bullets: [
      'Built and led the analytics operation, connecting player development, advance scouting, baseball technology, coaching, operations and professional scouting.',
      'Developed an authenticated R Shiny platform integrating TrackMan and Synergy data, video, scouting reports, player-development resources, statistical models and visualizations.',
      'Produced advance-scouting and player-development reports; established data-quality standards; and coordinated player information and in-game support for professional scouts.',
    ],
  },
  {
    org: 'Newport Gulls Baseball Club (NECBL)', place: 'Newport, RI', title: 'Baseball Operations Manager and TrackMan/Synergy Coordinator',
    dates: 'January 2025 – August 2025', start: '2025-01',
    bullets: [
      'Operated and tagged TrackMan during games, managed Synergy camera workflows, completed postgame quality checks, and supported daily team operations and staff coordination.',
    ],
  },
  {
    org: 'Johnson & Wales University Baseball', place: 'Providence, RI', title: 'Team Manager – Director of Player Development and Analytics',
    dates: 'December 2023 – May 2026', start: '2023-12',
    bullets: [
      'Supported three collegiate seasons through Rapsodo and AWRE Sports operation, equipment preparation, practice setup, player-information systems and daily team logistics.',
    ],
  },
];

export const toolkit = {
  code: ['R and RStudio', 'R Shiny (modular apps)', 'tidyverse (dplyr, tidyr, stringr, purrr, readr)', 'ggplot2', 'data.table', 'SQL: SQLite and PostgreSQL', 'Python (NumPy, OpenCV, PyArrow)', 'JavaScript', 'Excel and openxlsx', 'Git'],
  engineering: ['targets pipelines with validated vendor ingest', 'Numbered SQL migrations (SQLite and PostgreSQL)', 'testthat suites on synthetic test databases', 'renv locked dependencies', 'Role-based sign-in and password hashing', 'Scripted deploys to Posit Connect'],
  modeling: ['XGBoost', 'Generalized additive models (mgcv)', 'Mixed-effects models (lme4)', 'Empirical-Bayes shrinkage', 'Gaussian mixture clustering for pitch classification', 'Stuff+ and Location+', 'xwOBA, run expectancy and win probability', 'Pitch movement, arm angle and induced vertical break'],
  scouting: ['MLB Draft scouting reports and player evaluations', 'Advance-scouting reports and opponent pitcher packets', 'Catcher call cards and defensive pocket cards', 'Pitch-tipping reports from video', 'In-game support for professional scouts', 'Writing for coaches, players and scouts in plain language'],
  baseballTech: ['TrackMan', 'Synergy Sports', 'TruMedia', 'HitTrax', 'Blast Motion', 'Rapsodo', 'AWRE Sports'],
  certifications: ['Google Data Analysis with R Programming', 'Rapsodo Baseball Hitting', 'Rapsodo Baseball Pitching'],
  affiliations: ['Society for American Baseball Research (SABR)', 'Friend of Athletics Award, Johnson & Wales University Athletics (2025)'],
};

export const knowsAbout = [
  'Baseball operations', 'Baseball analytics', 'Scouting', 'MLB Draft scouting', 'Player development', 'R', 'R Shiny',
  'Statistical modeling', 'Advance scouting', 'Python', 'SQL', 'PostgreSQL', 'Pitch movement', 'Induced vertical break', 'TrackMan', 'Synergy Sports', 'TruMedia', 'NCAA Division I baseball', 'NECBL',
];

export const featured = {
  title: 'A High-Ride Fastball Environment in the New England Collegiate Baseball League',
  path: 'writing/high-ride-fastball/',
  url: 'https://nategrace.substack.com/p/a-high-ride-fastball-environment',
  datePublished: '2026-08-24',
  summary:
    'Six seasons of NECBL TrackMan data (2021–2026, 108,351 four-seam fastballs) show 2026 fastballs carrying more ride than expected. Four-seamers averaged 19.96 inches of induced vertical break against a model prediction of 18.94, built from velocity, spin, release point and extension. That +1.03-inch gap (95% interval: 0.28–1.76) is consistent with the league’s prominent-seamed ball adding ride, though observational data can’t prove the ball is the cause.',
};
