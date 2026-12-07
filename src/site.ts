// Site-wide content and links.
export const site = {
  name: 'Pavel Krutsko',
  role: 'Senior Product Designer',
  description:
    'Pavel Krutsko — Senior Product Designer in Prague. I design products that make complex work feel clear.',
  // Shown live in the header as "6y:0m:19d".
  experienceSince: '2020-09-12',
  // "Contact Me" buttons open LinkedIn
  contactUrl: 'https://www.linkedin.com/in/pavel-krutsko/',
  // Built from tools/cv/cv.html by tools/cv/build.sh (real fonts and a clean text layer for ATS).
  // Don't export it from Figma: Figma writes the text as Type3 glyphs, which parsers read as broken words.
  cvUrl: '/Pavel_Krutsko_Senior_Product_Designer_CV.pdf',
  location: 'Prague, Czechia',
  timeZone: 'Europe/Prague',
  links: {
    email: 'mailto:krutsko.pavel@gmail.com',
    linkedin: 'https://www.linkedin.com/in/pavel-krutsko/',
    telegram: 'https://t.me/pavelkrutsko',
  },
};
