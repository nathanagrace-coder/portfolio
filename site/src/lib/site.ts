// Facts about Nathan, taken from the résumé (Nathan_Grace_Resume.pdf, Dec 2026).
// Nothing here is invented; anything unverified is an [ADD: ...] placeholder.

export const person = {
  name: 'Nathan Grace',
  email: 'nathanagrace@gmail.com',
  linkedin: 'https://www.linkedin.com/in/nathan-grace-mba',
  linkedinLabel: 'linkedin.com/in/nathan-grace-mba',
  jobTitle: 'Director of Analytics, Northeastern University Baseball',
  pitch:
    'Baseball operations and analytics staffer who builds authenticated R Shiny portals, research models and league-level analysis for coaches and scouts.',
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
    org: 'Reliance Baseball', place: 'Boston, MA', title: 'Northeast Area Scout',
    dates: '[ADD: start month and year] – present', start: '',
    bullets: [
      'Scout amateur and college players for the MLB Draft across a territory within about 90 miles of Boston, at games one to two days a week.',
      'Write scouting reports and player evaluations on the 20–80 scale and work with Reliance’s operations team on draft prospects.',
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
    dates: '2026', start: '2026',
    bullets: [
      'Built and led the analytics operation, connecting player development, advance scouting, baseball technology, coaching, operations and professional scouting.',
      'Developed an authenticated R Shiny platform integrating TrackMan and Synergy data, video, scouting reports, player-development resources, statistical models and visualizations.',
      'Produced advance-scouting and player-development reports; established data-quality standards; and coordinated player information and in-game support for professional scouts.',
    ],
  },
  {
    org: 'Newport Gulls Baseball Club (NECBL)', place: 'Newport, RI', title: 'Baseball Operations Manager and TrackMan/Synergy Coordinator',
    dates: '2025', start: '2025',
    bullets: [
      'Operated and tagged TrackMan during games, managed Synergy camera workflows, completed postgame quality checks, and supported daily team operations and staff coordination.',
    ],
  },
  {
    org: 'Johnson & Wales University Baseball', place: 'Providence, RI', title: 'Team Manager; Director of Player Development and Analytics',
    dates: 'December 2023 – May 2026', start: '2023-12',
    bullets: [
      'Supported three collegiate seasons through Rapsodo and AWRE Sports operation, equipment preparation, practice setup, player-information systems and daily team logistics.',
    ],
  },
];

export const toolkit = {
  code: ['R', 'RStudio', 'R Shiny', 'tidyverse and ggplot2', 'Excel', 'SQLite', 'PostgreSQL', 'XGBoost'],
  baseballTech: ['TrackMan', 'Synergy Sports', 'TruMedia', 'HitTrax', 'Blast Motion', 'Rapsodo', 'AWRE Sports'],
  certifications: ['Google Data Analysis with R Programming', 'Rapsodo Baseball Hitting', 'Rapsodo Baseball Pitching'],
  affiliations: ['Society for American Baseball Research (SABR)', 'Friend of Athletics Award, Johnson & Wales University Athletics (2025)'],
};

export const knowsAbout = [
  'Baseball operations', 'Baseball analytics', 'Scouting', 'MLB Draft scouting', 'Player development', 'R', 'R Shiny',
  'Statistical modeling', 'TrackMan', 'Synergy Sports', 'TruMedia', 'NCAA Division I baseball', 'NECBL',
];
