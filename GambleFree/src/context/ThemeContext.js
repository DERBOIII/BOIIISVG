import React, { createContext, useContext } from 'react';

const theme = {
  colors: {
    primary: '#4A90D9',
    primaryDark: '#3A7BC8',
    secondary: '#5CB85C',
    secondaryDark: '#4CAE4C',
    danger: '#FF6B6B',
    dangerDark: '#E55A5A',
    warning: '#F0AD4E',
    background: '#F5F7FA',
    card: '#FFFFFF',
    text: '#2C3E50',
    textLight: '#7F8C8D',
    textWhite: '#FFFFFF',
    border: '#E1E8ED',
    moodGood: '#5CB85C',
    moodNeutral: '#F0AD4E',
    moodBad: '#FF6B6B',
    premium: '#FFD700',
    premiumDark: '#B8860B',
    overlay: 'rgba(0,0,0,0.5)',
  },
  spacing: {
    xs: 4,
    sm: 8,
    md: 16,
    lg: 24,
    xl: 32,
    xxl: 48,
  },
  borderRadius: {
    sm: 8,
    md: 12,
    lg: 16,
    xl: 24,
    round: 999,
  },
  fontSize: {
    xs: 12,
    sm: 14,
    md: 16,
    lg: 20,
    xl: 24,
    xxl: 32,
    hero: 48,
  },
};

const ThemeContext = createContext(theme);

export function ThemeProvider({ children }) {
  return (
    <ThemeContext.Provider value={theme}>{children}</ThemeContext.Provider>
  );
}

export function useTheme() {
  return useContext(ThemeContext);
}
