import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';
import { daysBetween, todayString, getDaysInMonth, getFirstDayOfMonth } from '../utils/dateUtils';

export default function TrackerScreen() {
  const { t } = useTranslation();
  const theme = useTheme();
  const { state } = useApp();

  const today = new Date();
  const [viewMonth, setViewMonth] = useState(today.getMonth());
  const [viewYear, setViewYear] = useState(today.getFullYear());

  const currentStreak = state.streakStartDate
    ? daysBetween(state.streakStartDate, todayString())
    : 0;

  const longestStreak = Math.max(state.longestStreak, currentStreak);
  const moneySaved = state.dailyBudget > 0 ? (currentStreak * state.dailyBudget).toFixed(2) : null;

  // Build calendar grid
  const daysInMonth = getDaysInMonth(viewYear, viewMonth);
  const firstDay = getFirstDayOfMonth(viewYear, viewMonth);
  // Adjust for Monday start (0=Mon, 6=Sun)
  const startOffset = firstDay === 0 ? 6 : firstDay - 1;

  const streakStart = state.streakStartDate ? new Date(state.streakStartDate) : null;

  const isGambleFreeDay = (day) => {
    if (!streakStart) return false;
    const date = new Date(viewYear, viewMonth, day);
    return date >= streakStart && date <= today;
  };

  const monthNames = {
    de: ['Januar', 'Februar', 'März', 'April', 'Mai', 'Juni', 'Juli', 'August', 'September', 'Oktober', 'November', 'Dezember'],
    en: ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
  };

  const dayLabels = {
    de: ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'],
    en: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
  };

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg },
    title: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: theme.colors.text,
      marginBottom: theme.spacing.lg,
    },
    statsRow: {
      flexDirection: 'row',
      marginBottom: theme.spacing.lg,
      gap: theme.spacing.sm,
    },
    statCard: {
      flex: 1,
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.md,
      alignItems: 'center',
      shadowColor: '#000',
      shadowOffset: { width: 0, height: 1 },
      shadowOpacity: 0.05,
      shadowRadius: 4,
      elevation: 2,
    },
    statNumber: {
      fontSize: theme.fontSize.xxl,
      fontWeight: 'bold',
      color: theme.colors.primary,
    },
    statLabel: {
      fontSize: theme.fontSize.xs,
      color: theme.colors.textLight,
      marginTop: theme.spacing.xs,
      textAlign: 'center',
    },
    moneyCard: {
      backgroundColor: theme.colors.secondary + '15',
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
    },
    moneyAmount: {
      fontSize: theme.fontSize.xxl,
      fontWeight: 'bold',
      color: theme.colors.secondary,
    },
    moneyLabel: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
      marginTop: theme.spacing.xs,
    },
    calendarCard: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.lg,
      shadowColor: '#000',
      shadowOffset: { width: 0, height: 1 },
      shadowOpacity: 0.05,
      shadowRadius: 4,
      elevation: 2,
    },
    calendarHeader: {
      flexDirection: 'row',
      justifyContent: 'space-between',
      alignItems: 'center',
      marginBottom: theme.spacing.md,
    },
    monthText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.text,
    },
    navButton: {
      padding: theme.spacing.sm,
    },
    navText: {
      fontSize: theme.fontSize.lg,
      color: theme.colors.primary,
      fontWeight: 'bold',
    },
    dayLabelsRow: {
      flexDirection: 'row',
      marginBottom: theme.spacing.sm,
    },
    dayLabel: {
      flex: 1,
      textAlign: 'center',
      fontSize: theme.fontSize.xs,
      color: theme.colors.textLight,
      fontWeight: '600',
    },
    calendarGrid: {
      flexDirection: 'row',
      flexWrap: 'wrap',
    },
    dayCell: {
      width: '14.28%',
      aspectRatio: 1,
      justifyContent: 'center',
      alignItems: 'center',
    },
    dayText: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.text,
    },
    dayFree: {
      backgroundColor: theme.colors.secondary + '30',
      borderRadius: 999,
    },
    dayFreeText: {
      color: theme.colors.secondary,
      fontWeight: 'bold',
    },
    dayToday: {
      backgroundColor: theme.colors.primary,
      borderRadius: 999,
    },
    dayTodayText: {
      color: theme.colors.textWhite,
      fontWeight: 'bold',
    },
    noBudget: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
      textAlign: 'center',
      fontStyle: 'italic',
      marginBottom: theme.spacing.lg,
    },
  });

  const prevMonth = () => {
    if (viewMonth === 0) { setViewMonth(11); setViewYear(viewYear - 1); }
    else { setViewMonth(viewMonth - 1); }
  };

  const nextMonth = () => {
    if (viewMonth === 11) { setViewMonth(0); setViewYear(viewYear + 1); }
    else { setViewMonth(viewMonth + 1); }
  };

  const isToday = (day) => {
    return day === today.getDate() && viewMonth === today.getMonth() && viewYear === today.getFullYear();
  };

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.title}>{t('tracker.title')}</Text>

        <View style={styles.statsRow}>
          <View style={styles.statCard}>
            <Text style={styles.statNumber}>{currentStreak}</Text>
            <Text style={styles.statLabel}>{t('tracker.currentStreak')}</Text>
          </View>
          <View style={styles.statCard}>
            <Text style={styles.statNumber}>{longestStreak}</Text>
            <Text style={styles.statLabel}>{t('tracker.longestStreak')}</Text>
          </View>
        </View>

        {moneySaved ? (
          <View style={styles.moneyCard}>
            <Text style={styles.moneyAmount}>{moneySaved}€</Text>
            <Text style={styles.moneyLabel}>
              {t('tracker.moneySavedDesc', { budget: state.dailyBudget })}
            </Text>
          </View>
        ) : (
          <Text style={styles.noBudget}>{t('tracker.noBudgetSet')}</Text>
        )}

        <View style={styles.calendarCard}>
          <View style={styles.calendarHeader}>
            <Text style={styles.navButton} onPress={prevMonth}>
              <Text style={styles.navText}>{'<'}</Text>
            </Text>
            <Text style={styles.monthText}>
              {(monthNames[state.language] || monthNames.de)[viewMonth]} {viewYear}
            </Text>
            <Text style={styles.navButton} onPress={nextMonth}>
              <Text style={styles.navText}>{'>'}</Text>
            </Text>
          </View>

          <View style={styles.dayLabelsRow}>
            {(dayLabels[state.language] || dayLabels.de).map((d) => (
              <Text key={d} style={styles.dayLabel}>{d}</Text>
            ))}
          </View>

          <View style={styles.calendarGrid}>
            {Array.from({ length: startOffset }).map((_, i) => (
              <View key={`empty-${i}`} style={styles.dayCell} />
            ))}
            {Array.from({ length: daysInMonth }).map((_, i) => {
              const day = i + 1;
              const isTodayDay = isToday(day);
              const isFree = isGambleFreeDay(day);
              return (
                <View
                  key={day}
                  style={[
                    styles.dayCell,
                    isTodayDay && styles.dayToday,
                    !isTodayDay && isFree && styles.dayFree,
                  ]}
                >
                  <Text
                    style={[
                      styles.dayText,
                      isTodayDay && styles.dayTodayText,
                      !isTodayDay && isFree && styles.dayFreeText,
                    ]}
                  >
                    {day}
                  </Text>
                </View>
              );
            })}
          </View>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}
