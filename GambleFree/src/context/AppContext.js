import React, { createContext, useContext, useEffect, useReducer } from 'react';
import { loadData, saveData, KEYS, clearAll } from '../utils/storage';
import { todayString, daysBetween } from '../utils/dateUtils';
import i18n from '../i18n';

const initialState = {
  language: 'de',
  isPremium: false,
  streakStartDate: null,
  longestStreak: 0,
  dailyBudget: 0,
  diaryEntries: [],
  testResults: [],
  loaded: false,
};

function reducer(state, action) {
  switch (action.type) {
    case 'LOAD_DATA':
      return { ...state, ...action.payload, loaded: true };
    case 'SET_LANGUAGE':
      return { ...state, language: action.payload };
    case 'TOGGLE_PREMIUM':
      return { ...state, isPremium: !state.isPremium };
    case 'START_STREAK':
      return { ...state, streakStartDate: todayString() };
    case 'RESET_STREAK': {
      const currentStreak = state.streakStartDate
        ? daysBetween(state.streakStartDate, todayString())
        : 0;
      return {
        ...state,
        streakStartDate: todayString(),
        longestStreak: Math.max(state.longestStreak, currentStreak),
      };
    }
    case 'SET_DAILY_BUDGET':
      return { ...state, dailyBudget: action.payload };
    case 'ADD_DIARY_ENTRY':
      return { ...state, diaryEntries: [action.payload, ...state.diaryEntries] };
    case 'DELETE_DIARY_ENTRY':
      return {
        ...state,
        diaryEntries: state.diaryEntries.filter((e) => e.id !== action.payload),
      };
    case 'ADD_TEST_RESULT':
      return { ...state, testResults: [action.payload, ...state.testResults] };
    case 'RESET_ALL':
      return { ...initialState, loaded: true };
    default:
      return state;
  }
}

const AppContext = createContext();

export function AppProvider({ children }) {
  const [state, dispatch] = useReducer(reducer, initialState);

  // Load persisted data on mount
  useEffect(() => {
    (async () => {
      const settings = await loadData(KEYS.SETTINGS);
      const streak = await loadData(KEYS.STREAK);
      const diary = await loadData(KEYS.DIARY);
      const testResults = await loadData(KEYS.TEST_RESULTS);

      const payload = {};
      if (settings) {
        payload.language = settings.language || 'de';
        payload.isPremium = settings.isPremium || false;
        payload.dailyBudget = settings.dailyBudget || 0;
        i18n.changeLanguage(settings.language || 'de');
      }
      if (streak) {
        payload.streakStartDate = streak.streakStartDate;
        payload.longestStreak = streak.longestStreak || 0;
      }
      if (diary) {
        payload.diaryEntries = diary;
      }
      if (testResults) {
        payload.testResults = testResults;
      }
      dispatch({ type: 'LOAD_DATA', payload });
    })();
  }, []);

  // Persist on state change
  useEffect(() => {
    if (!state.loaded) return;
    saveData(KEYS.SETTINGS, {
      language: state.language,
      isPremium: state.isPremium,
      dailyBudget: state.dailyBudget,
    });
    saveData(KEYS.STREAK, {
      streakStartDate: state.streakStartDate,
      longestStreak: state.longestStreak,
    });
    saveData(KEYS.DIARY, state.diaryEntries);
    saveData(KEYS.TEST_RESULTS, state.testResults);
  }, [state]);

  const actions = {
    setLanguage: (lang) => {
      i18n.changeLanguage(lang);
      dispatch({ type: 'SET_LANGUAGE', payload: lang });
    },
    togglePremium: () => dispatch({ type: 'TOGGLE_PREMIUM' }),
    startStreak: () => dispatch({ type: 'START_STREAK' }),
    resetStreak: () => dispatch({ type: 'RESET_STREAK' }),
    setDailyBudget: (amount) =>
      dispatch({ type: 'SET_DAILY_BUDGET', payload: parseFloat(amount) || 0 }),
    addDiaryEntry: (entry) =>
      dispatch({ type: 'ADD_DIARY_ENTRY', payload: entry }),
    deleteDiaryEntry: (id) =>
      dispatch({ type: 'DELETE_DIARY_ENTRY', payload: id }),
    addTestResult: (result) =>
      dispatch({ type: 'ADD_TEST_RESULT', payload: result }),
    resetAll: async () => {
      await clearAll();
      i18n.changeLanguage('de');
      dispatch({ type: 'RESET_ALL' });
    },
  };

  return (
    <AppContext.Provider value={{ state, ...actions }}>
      {children}
    </AppContext.Provider>
  );
}

export function useApp() {
  return useContext(AppContext);
}
