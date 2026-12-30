// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

export default defineConfig({
	site: 'https://docs.wayoftheking.com',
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
				{ label: 'Impressum', slug: 'impressum' },
			],
		}),
	],
});
