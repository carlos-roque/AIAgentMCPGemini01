/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    './src/components/**/*.{js,ts,jsx,tsx,mdx}',
    './src/app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        'neo4j-green': '#00bf63',
        'neo4j-blue': '#008cc8',
        'neo4j-dark': '#1a1a1a',
      }
    },
  },
  plugins: [],
}