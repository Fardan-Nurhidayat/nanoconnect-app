/** @type {import('tailwindcss').Config} */
export default {
    content: [
        "./index.html",
        "./src/**/*.{js,ts,jsx,tsx}",
    ],
    theme: {
        extend: {
            colors: {
                primary: '#db5461',
                secondary: '#686963',
                accent: '#8aa29e',
                background: '#fafafa',
                surface: '#e3f2fd',
            },
            fontFamily: {
                sans: ['Inter', 'Poppins', 'Roboto', 'sans-serif'],
                heading: ['Poppins', 'sans-serif'],
            },
        },
    },
    plugins: [],
}
