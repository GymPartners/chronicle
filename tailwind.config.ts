import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      fontFamily: {
        sans: ["var(--font-inter)", "ui-sans-serif", "system-ui", "sans-serif"],
        serif: ["var(--font-playfair)", "ui-serif", "Georgia", "serif"],
      },
      colors: {
        rust: {
          50: "#FBF1EC",
          100: "#F5DFD3",
          200: "#E9B9A2",
          300: "#DC9271",
          400: "#CC6B45",
          500: "#B5502D",
          600: "#9A3B26",
          700: "#7D2E1E",
          800: "#602318",
          900: "#451911",
        },
      },
    },
  },
  plugins: [],
};

export default config;
