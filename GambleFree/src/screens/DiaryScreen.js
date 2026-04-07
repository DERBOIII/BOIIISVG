import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';
import { formatDate } from '../utils/dateUtils';

const moodIcons = { good: '+', neutral: '~', bad: '-' };

export default function DiaryScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { state, deleteDiaryEntry } = useApp();

  const handleDelete = (id) => {
    Alert.alert(
      t('common.delete'),
      t('diary.deleteConfirm'),
      [
        { text: t('common.cancel'), style: 'cancel' },
        { text: t('common.delete'), onPress: () => deleteDiaryEntry(id), style: 'destructive' },
      ]
    );
  };

  const moodColors = {
    good: theme.colors.moodGood,
    neutral: theme.colors.moodNeutral,
    bad: theme.colors.moodBad,
  };

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg },
    header: {
      flexDirection: 'row',
      justifyContent: 'space-between',
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
    },
    title: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: theme.colors.text,
    },
    addButton: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.round,
      width: 44,
      height: 44,
      justifyContent: 'center',
      alignItems: 'center',
    },
    addText: {
      fontSize: theme.fontSize.xl,
      color: theme.colors.textWhite,
      fontWeight: 'bold',
    },
    emptyText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.textLight,
      textAlign: 'center',
      marginTop: theme.spacing.xxl,
      lineHeight: 24,
    },
    card: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.lg,
      marginBottom: theme.spacing.md,
      shadowColor: '#000',
      shadowOffset: { width: 0, height: 1 },
      shadowOpacity: 0.05,
      shadowRadius: 4,
      elevation: 2,
    },
    cardHeader: {
      flexDirection: 'row',
      justifyContent: 'space-between',
      alignItems: 'center',
      marginBottom: theme.spacing.sm,
    },
    dateText: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
    },
    moodBadge: {
      paddingHorizontal: theme.spacing.sm,
      paddingVertical: 2,
      borderRadius: theme.borderRadius.round,
    },
    moodText: {
      fontSize: theme.fontSize.xs,
      fontWeight: '600',
      color: theme.colors.textWhite,
    },
    triggerText: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.primary,
      marginBottom: theme.spacing.xs,
      fontStyle: 'italic',
    },
    entryText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      lineHeight: 22,
    },
    deleteButton: {
      marginTop: theme.spacing.sm,
      alignSelf: 'flex-end',
    },
    deleteText: {
      fontSize: theme.fontSize.xs,
      color: theme.colors.danger,
    },
  });

  const moodLabel = (mood) => {
    const labels = { good: t('diary.moodGood'), neutral: t('diary.moodNeutral'), bad: t('diary.moodBad') };
    return labels[mood] || '';
  };

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.header}>
          <Text style={styles.title}>{t('diary.title')}</Text>
          <TouchableOpacity
            style={styles.addButton}
            onPress={() => navigation.navigate('DiaryEntry')}
          >
            <Text style={styles.addText}>+</Text>
          </TouchableOpacity>
        </View>

        {state.diaryEntries.length === 0 ? (
          <Text style={styles.emptyText}>{t('diary.noEntries')}</Text>
        ) : (
          state.diaryEntries.map((entry) => (
            <View key={entry.id} style={styles.card}>
              <View style={styles.cardHeader}>
                <Text style={styles.dateText}>
                  {formatDate(entry.date, state.language)}
                </Text>
                <View style={[styles.moodBadge, { backgroundColor: moodColors[entry.mood] }]}>
                  <Text style={styles.moodText}>
                    {moodIcons[entry.mood]} {moodLabel(entry.mood)}
                  </Text>
                </View>
              </View>
              {entry.trigger ? (
                <Text style={styles.triggerText}>{entry.trigger}</Text>
              ) : null}
              <Text style={styles.entryText} numberOfLines={4}>
                {entry.entry}
              </Text>
              <TouchableOpacity
                style={styles.deleteButton}
                onPress={() => handleDelete(entry.id)}
              >
                <Text style={styles.deleteText}>{t('common.delete')}</Text>
              </TouchableOpacity>
            </View>
          ))
        )}
      </ScrollView>
    </SafeAreaView>
  );
}
