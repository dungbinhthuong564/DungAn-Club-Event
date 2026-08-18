(function() {
    let themeColor = localStorage.getItem('theme-color');
    if (!themeColor || !themeColor.startsWith('#') || themeColor.length !== 7) {
        themeColor = window.defaultThemeColor || '#0ea5e9';
    }
    document.documentElement.style.setProperty('--theme-accent', themeColor);
    document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(90deg, ${themeColor} 0%, #a012e2 50%, #00f2fe 100%)`);
})();
