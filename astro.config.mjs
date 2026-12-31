// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

// Addresses the Bible Notes had before they moved to /bible-notes/ (30 December 2026)
const moved = [
	'1-peter/marriage',
	'ecclesiastes',
	'ecclesiastes/chapter-1',
	'ecclesiastes/chapter-10',
	'ecclesiastes/chapter-11',
	'ecclesiastes/chapter-12',
	'ecclesiastes/chapter-2',
	'ecclesiastes/chapter-3',
	'ecclesiastes/chapter-4',
	'ecclesiastes/chapter-5',
	'ecclesiastes/chapter-6',
	'ecclesiastes/chapter-7',
	'ecclesiastes/chapter-8',
	'ecclesiastes/chapter-9',
	'ecclesiastes/key-themes',
	'ecclesiastes/resources',
	'genesis',
	'genesis/babel',
	'genesis/created-to-rule',
	'genesis/creation',
	'genesis/nephilim',
	'genesis/noah',
	'genesis/temptation-and-fall',
	'jeremiah/trust',
	'john/the-word',
	'luke/faith',
	'proverbs/chapter-1',
];
const redirects = { '/': '/en/' };
for (const lang of ['en', 'de']) {
	redirects[`/${lang}/studies`] = `/${lang}/bible-notes/`;
	for (const page of moved) redirects[`/${lang}/${page}`] = `/${lang}/bible-notes/${page}/`;
}

export default defineConfig({
	site: 'https://wayoftheking.com',
	redirects,
	integrations: [
		starlight({
			title: 'wayoftheking.com',
			logo: { src: './src/assets/logo-on-dark.svg', alt: '' },
			customCss: ['./src/styles/custom.css'],
			components: {
				Footer: './src/components/Footer.astro',
				SiteTitle: './src/components/SiteTitle.astro',
			},
			defaultLocale: 'en',
			locales: {
				en: { label: 'English' },
				de: { label: 'Deutsch' },
			},
			sidebar: [
				{ label: 'Home', translations: { de: 'Startseite' }, slug: 'index' },
				{
					label: 'Bible Notes',
					translations: { de: 'Bibelnotizen' },
					items: [
						'bible-notes',
						{
							label: 'Genesis',
							translations: { de: '1. Mose' },
							collapsed: true,
							items: [
								'bible-notes/genesis',
								'bible-notes/genesis/creation',
								'bible-notes/genesis/created-to-rule',
								'bible-notes/genesis/temptation-and-fall',
								'bible-notes/genesis/nephilim',
								'bible-notes/genesis/noah',
								'bible-notes/genesis/babel',
							],
						},
						{
							label: 'Proverbs',
							translations: { de: 'Sprüche' },
							collapsed: true,
							items: [
								'bible-notes/proverbs/chapter-1',
							],
						},
						{
							label: 'Ecclesiastes',
							translations: { de: 'Prediger' },
							collapsed: true,
							items: [
								'bible-notes/ecclesiastes',
								'bible-notes/ecclesiastes/key-themes',
								'bible-notes/ecclesiastes/chapter-1',
								'bible-notes/ecclesiastes/chapter-2',
								'bible-notes/ecclesiastes/chapter-3',
								'bible-notes/ecclesiastes/chapter-4',
								'bible-notes/ecclesiastes/chapter-5',
								'bible-notes/ecclesiastes/chapter-6',
								'bible-notes/ecclesiastes/chapter-7',
								'bible-notes/ecclesiastes/chapter-8',
								'bible-notes/ecclesiastes/chapter-9',
								'bible-notes/ecclesiastes/chapter-10',
								'bible-notes/ecclesiastes/chapter-11',
								'bible-notes/ecclesiastes/chapter-12',
								'bible-notes/ecclesiastes/resources',
							],
						},
						{
							label: 'Jeremiah',
							translations: { de: 'Jeremia' },
							collapsed: true,
							items: [
								'bible-notes/jeremiah/trust',
							],
						},
						{
							label: 'Story of Yeshua',
							translations: { de: 'Die Geschichte Jeschuas' },
							collapsed: true,
							items: [
								'bible-notes/john/the-word',
								'bible-notes/luke/faith',
							],
						},
						{
							label: '1 Peter',
							translations: { de: '1. Petrus' },
							collapsed: true,
							items: [
								'bible-notes/1-peter/marriage',
							],
						},
					],
				},
				{
					label: 'DM',
					items: [
						'dm/vision',
						{
							label: 'Resources',
							translations: { de: 'Materialien' },
							items: ['dm/resources/vision-slides', 'dm/resources/seven-questions-slide'],
						},
					],
				},
				{ label: 'Impressum', slug: 'impressum' },
			],
		}),
	],
});
