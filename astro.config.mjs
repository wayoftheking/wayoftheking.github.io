// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

export default defineConfig({
	site: 'https://wayoftheking.com',
	redirects: { '/': '/en/' },
	integrations: [
		starlight({
			title: 'wayoftheking.com',
			logo: { src: './src/assets/logo-on-dark.svg', alt: '' },
			customCss: ['./src/styles/custom.css'],
			components: { Footer: './src/components/Footer.astro' },
			defaultLocale: 'en',
			locales: {
				en: { label: 'English' },
				de: { label: 'Deutsch' },
			},
			sidebar: [
				{ label: 'Home', translations: { de: 'Startseite' }, slug: 'index' },
				'studies',
				{
					label: 'Genesis',
					translations: { de: '1. Mose' },
					collapsed: true,
					items: [
						'genesis',
						'genesis/creation',
						'genesis/created-to-rule',
						'genesis/temptation-and-fall',
						'genesis/nephilim',
						'genesis/noah',
						'genesis/babel',
					],
				},
				{
					label: 'Proverbs',
					translations: { de: 'Sprüche' },
					collapsed: true,
					items: [
						'proverbs/chapter-1',
					],
				},
				{
					label: 'Ecclesiastes',
					translations: { de: 'Prediger' },
					collapsed: true,
					items: [
						'ecclesiastes',
						'ecclesiastes/key-themes',
						'ecclesiastes/chapter-1',
						'ecclesiastes/chapter-2',
						'ecclesiastes/chapter-3',
						'ecclesiastes/chapter-4',
						'ecclesiastes/chapter-5',
						'ecclesiastes/chapter-6',
						'ecclesiastes/chapter-7',
						'ecclesiastes/chapter-8',
						'ecclesiastes/chapter-9',
						'ecclesiastes/chapter-10',
						'ecclesiastes/chapter-11',
						'ecclesiastes/chapter-12',
						'ecclesiastes/resources',
					],
				},
				{
					label: 'Jeremiah',
					translations: { de: 'Jeremia' },
					collapsed: true,
					items: [
						'jeremiah/trust',
					],
				},
				{
					label: 'Story of Yeshua',
					translations: { de: 'Die Geschichte Jeschuas' },
					collapsed: true,
					items: [
						'john/the-word',
						'luke/faith',
					],
				},
				{
					label: '1 Peter',
					translations: { de: '1. Petrus' },
					collapsed: true,
					items: [
						'1-peter/marriage',
					],
				},
				{ label: 'Impressum', slug: 'impressum' },
			],
		}),
	],
});
