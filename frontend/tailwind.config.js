const plugin = require('tailwindcss/plugin');

// Opaque colors hold channels, so that `/50` works. Translucent ones are complete colors.
const solid = (name) => `hsl(var(--${name}) / <alpha-value>)`;

/** @type {import('tailwindcss').Config} */
module.exports = {
  darkMode: ['class'],
  content: ['./src/**/*.{js,ts,jsx,tsx,mdx}'],
  theme: {
    extend: {
      fontFamily: {
        sans: ['-apple-system', 'BlinkMacSystemFont', '"Segoe UI"', 'system-ui', 'sans-serif'],
      },
      // Sizes of macOS controls: the body text is 13 px
      fontSize: {
        '2xs': ['10px', '13px'],
        xs: ['11px', '14px'],
        ctl: ['12px', '16px'],
        sm: ['13px', '18px'],
        base: ['13px', '19px'],
        lg: ['15px', '20px'],
        xl: ['20px', '26px'],
        '2xl': ['26px', '32px'],
        '3xl': ['26px', '32px'],
      },
      colors: {
        // Layers, from the back to the front. See docs/DESIGN.md
        surface: 'var(--surface)',
        sidebar: 'var(--sidebar)',
        modal: 'var(--modal)',
        control: 'var(--control)',
        hover: 'var(--hover)',
        raised: { DEFAULT: 'var(--raised)', hover: 'var(--raised-hover)' },
        keycap: 'var(--keycap)',
        line: { DEFAULT: 'var(--line)', strong: 'var(--line-strong)' },
        // Text
        ink: { DEFAULT: 'var(--ink)', soft: 'var(--ink-soft)', muted: 'var(--ink-muted)', faint: 'var(--ink-faint)' },
        // Meaning. DEFAULT is a fill under white text, `ink` is text, `soft` is a background
        brand: { DEFAULT: '#0a6fe8', bright: '#0a84ff', ink: 'var(--brand-ink)', soft: 'rgba(10, 132, 255, 0.16)' },
        danger: { DEFAULT: '#d63a30', ink: 'var(--danger-ink)', soft: 'rgba(255, 69, 58, 0.14)' },
        ok: { DEFAULT: '#1d8238', ink: 'var(--ok-ink)', soft: 'rgba(48, 209, 88, 0.14)' },
        warn: { DEFAULT: '#a35c00', ink: 'var(--warn-ink)', soft: 'rgba(255, 179, 64, 0.13)' },
        sky: 'var(--sky)',
        logo: 'var(--logo)',

        // Names that the shadcn components use
        background: solid('background'),
        foreground: solid('foreground'),
        ring: solid('ring'),
        primary: { DEFAULT: solid('primary'), foreground: solid('primary-foreground') },
        destructive: { DEFAULT: solid('destructive'), foreground: solid('primary-foreground') },
        popover: { DEFAULT: solid('popover'), foreground: solid('foreground') },
        card: { DEFAULT: 'var(--card)', foreground: solid('foreground') },
        secondary: { DEFAULT: 'var(--raised)', foreground: solid('foreground') },
        muted: { DEFAULT: 'var(--control)', foreground: 'var(--ink-muted)' },
        accent: { DEFAULT: 'var(--raised)', foreground: solid('foreground') },
        border: 'var(--line)',
        input: 'var(--line-strong)',
      },
      backgroundImage: {
        'tile-orange': 'linear-gradient(#f7783a, #ed6a2b)',
        'tile-blue': 'linear-gradient(#2895f8, #0d77f2)',
        'tile-grey': 'linear-gradient(#6f6e6d, #4a4949)',
      },
      borderRadius: { sm: '6px', md: '8px', lg: '10px', xl: '12px', '2xl': '16px', card: '18px' },
      boxShadow: {
        glass: 'var(--glass-edge)',
        keycap: 'var(--keycap-edge)',
        float: 'var(--float-shadow)',
      },
      ringOffsetColor: { DEFAULT: 'transparent' },
      keyframes: {
        'accordion-down': { from: { height: '0' }, to: { height: 'var(--radix-accordion-content-height)' } },
        'accordion-up': { from: { height: 'var(--radix-accordion-content-height)' }, to: { height: '0' } },
      },
      animation: {
        'accordion-down': 'accordion-down 0.2s ease-out',
        'accordion-up': 'accordion-up 0.2s ease-out',
        // In steps: macOS draws the whole window anew for each picture, and a smooth dot asks for 120 of them in a second
        pulse: 'pulse 2s steps(8) infinite',
      },
      typography: {
        DEFAULT: {
          css: {
            '--tw-prose-body': 'var(--ink)',
            '--tw-prose-headings': 'var(--ink)',
            '--tw-prose-bold': 'var(--ink)',
            '--tw-prose-links': 'var(--brand-ink)',
            '--tw-prose-bullets': 'var(--ink-muted)',
            '--tw-prose-counters': 'var(--ink-muted)',
            '--tw-prose-quotes': 'var(--ink-muted)',
            '--tw-prose-quote-borders': 'var(--line-strong)',
            '--tw-prose-captions': 'var(--ink-muted)',
            '--tw-prose-code': 'var(--ink)',
            '--tw-prose-pre-code': 'var(--ink)',
            '--tw-prose-pre-bg': 'var(--field)',
            '--tw-prose-hr': 'var(--line)',
            '--tw-prose-th-borders': 'var(--line-strong)',
            '--tw-prose-td-borders': 'var(--line)',
          },
        },
      },
    },
  },
  plugins: [
    require('tailwindcss-animate'),
    require('@tailwindcss/typography'),
    require('@tailwindcss/container-queries'),
    // The window has no title bar there: the buttons of the window are over the sidebar
    plugin(({ addVariant }) => addVariant('macos', 'html[data-platform="macos"] &')),
  ],
};
