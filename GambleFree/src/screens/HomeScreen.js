import React, { useState, useEffect } from 'react';
import {
  View, Text, StyleSheet, TouchableOpacity, ScrollView, Alert, TextInput, Modal,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';
import { daysBetween, todayString } from '../utils/dateUtils';
import { getRandomQuote } from '../data/quotes';

export default function HomeScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { state, startStreak, resetStreak, setDailyBudget } = useApp();
  const [quote, setQuote] = useState('');
  const [budgetModal, setBudgetModal] = useState(false);
  const [budgetInput, setBudgetInput] = useState('');

  useEffect(() => {
    setQuote(getRandomQuote(state.language));
  }, [state.language]);

  const currentStreak = state.streakStartDate
    ? daysBetween(state.streakStartDate, todayString())
    : 0;

  const moneySaved = state.dailyBudget > 0 ? (currentStreak * state.dailyBudget).toFixed(2) : null;

  const handleResetStreak = () => {
    Alert.alert(
      t('home.resetStreak'),
      t('home.resetConfirm'),
      [
        { text: t('common.cancel'), style: 'cancel' },
        { text: t('common.yes'), onPress: resetStreak, style: 'destructive' },
      ]
    );
  };

  const handleSaveBudget = () => {
    setDailyBudget(budgetInput);
    setBudgetModal(false);
    setBudgetInput('');
  };

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg },
    header: {
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
    },
    title: {
      fontSize: theme.fontSize.xxl,
      fontWeight: 'bold',
      color: theme.colors.primary,
    },
    subtitle: {
      fontSize: theme.fontSize.md,
      color: theme.colors.textLight,
      marginTop: theme.spacing.xs,
    },
    streakCard: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.xl,
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
      shadowColor: '#000',
      shadowOffset: { width: 0, height: 2 },
      shadowOpacity: 0.1,
      shadowRadius: 8,
      elevation: 3,
    },
    streakNumber: {
      fontSize: theme.fontSize.hero,
      fontWeight: 'bold',
      color: theme.colors.primary,
    },
    streakLabel: {
      fontSize: theme.fontSize.lg,
      color: theme.colors.text,
      marginTop: theme.spacing.xs,
    },
    longestStreak: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
      marginTop: theme.spacing.sm,
    },
    moneySaved: {
      fontSize: theme.fontSize.lg,
      color: theme.colors.secondary,
      fontWeight: '600',
      marginTop: theme.spacing.md,
    },
    quoteCard: {
      backgroundColor: theme.colors.primary + '15',
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.lg,
      marginBottom: theme.spacing.lg,
      borderLeftWidth: 4,
      borderLeftColor: theme.colors.primary,
    },
    quoteText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      fontStyle: 'italic',
      lineHeight: 24,
    },
    panicButton: {
      backgroundColor: theme.colors.danger,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginBottom: theme.spacing.md,
      shadowColor: theme.colors.danger,
      shadowOffset: { width: 0, height: 4 },
      shadowOpacity: 0.3,
      shadowRadius: 8,
      elevation: 5,
    },
    panicText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
    startButton: {
      backgroundColor: theme.colors.secondary,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginBottom: theme.spacing.md,
    },
    startButtonText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
    row: {
      flexDirection: 'row',
      justifyContent: 'space-between',
      gap: theme.spacing.sm,
    },
    smallButton: {
      flex: 1,
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.md,
      alignItems: 'center',
      borderWidth: 1,
      borderColor: theme.colors.border,
    },
    smallButtonText: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.primary,
      fontWeight: '600',
    },
    welcomeText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      textAlign: 'center',
      marginBottom: theme.spacing.lg,
      lineHeight: 24,
    },
    modalOverlay: {
      flex: 1,
      backgroundColor: theme.colors.overlay,
      justifyContent: 'center',
      alignItems: 'center',
    },
    modalContent: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.xl,
      width: '80%',
    },
    modalTitle: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.text,
      marginBottom: theme.spacing.md,
    },
    input: {
      borderWidth: 1,
      borderColor: theme.colors.border,
      borderRadius: theme.borderRadius.sm,
      padding: theme.spacing.md,
      fontSize: theme.fontSize.md,
      marginBottom: theme.spacing.md,
    },
    modalButtons: {
      flexDirection: 'row',
      justifyContent: 'flex-end',
      gap: theme.spacing.sm,
    },
    modalBtn: {
      paddingHorizontal: theme.spacing.lg,
      paddingVertical: theme.spacing.sm,
      borderRadius: theme.borderRadius.sm,
    },
  });

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.header}>
          <Text style={styles.title}>{t('home.title')}</Text>
          <Text style={styles.subtitle}>{t('home.subtitle')}</Text>
        </View>

        {state.streakStartDate ? (
          <>
            <View style={styles.streakCard}>
              <Text style={styles.streakNumber}>{currentStreak}</Text>
              <Text style={styles.streakLabel}>{t('home.streakTitle')}</Text>
              {state.longestStreak > 0 && (
                <Text style={styles.longestStreak}>
                  {t('home.longestStreak', { count: Math.max(state.longestStreak, currentStreak) })}
                </Text>
              )}
              {moneySaved && (
                <Text style={styles.moneySaved}>
                  {t('home.moneySaved')}: {moneySaved}€
                </Text>
              )}
            </View>

            <View style={styles.row}>
              <TouchableOpacity style={styles.smallButton} onPress={handleResetStreak}>
                <Text style={styles.smallButtonText}>{t('home.resetStreak')}</Text>
              </TouchableOpacity>
              <TouchableOpacity style={styles.smallButton} onPress={() => setBudgetModal(true)}>
                <Text style={styles.smallButtonText}>{t('home.setDailyBudget')}</Text>
              </TouchableOpacity>
            </View>
          </>
        ) : (
          <>
            <Text style={styles.welcomeText}>{t('home.welcomeMessage')}</Text>
            <TouchableOpacity style={styles.startButton} onPress={startStreak}>
              <Text style={styles.startButtonText}>{t('home.startStreak')}</Text>
            </TouchableOpacity>
          </>
        )}

        <View style={styles.quoteCard}>
          <Text style={styles.quoteText}>"{quote}"</Text>
        </View>

        <TouchableOpacity
          style={styles.panicButton}
          onPress={() => navigation.navigate('Panic')}
        >
          <Text style={styles.panicText}>{t('home.panicButton')}</Text>
        </TouchableOpacity>
      </ScrollView>

      <Modal visible={budgetModal} transparent animationType="fade">
        <View style={styles.modalOverlay}>
          <View style={styles.modalContent}>
            <Text style={styles.modalTitle}>{t('home.setDailyBudget')}</Text>
            <TextInput
              style={styles.input}
              placeholder={t('home.budgetPlaceholder')}
              keyboardType="numeric"
              value={budgetInput}
              onChangeText={setBudgetInput}
            />
            <View style={styles.modalButtons}>
              <TouchableOpacity
                style={[styles.modalBtn, { backgroundColor: theme.colors.border }]}
                onPress={() => setBudgetModal(false)}
              >
                <Text>{t('common.cancel')}</Text>
              </TouchableOpacity>
              <TouchableOpacity
                style={[styles.modalBtn, { backgroundColor: theme.colors.primary }]}
                onPress={handleSaveBudget}
              >
                <Text style={{ color: '#fff' }}>{t('common.save')}</Text>
              </TouchableOpacity>
            </View>
          </View>
        </View>
      </Modal>
    </SafeAreaView>
  );
}
