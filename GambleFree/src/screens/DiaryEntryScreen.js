import React, { useState } from 'react';
import { View, Text, StyleSheet, TouchableOpacity, TextInput, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';
import { todayString, generateId } from '../utils/dateUtils';

export default function DiaryEntryScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { addDiaryEntry } = useApp();
  const [mood, setMood] = useState(null);
  const [trigger, setTrigger] = useState('');
  const [entry, setEntry] = useState('');

  const moods = [
    { key: 'good', label: t('diary.moodGood'), color: theme.colors.moodGood, icon: '+' },
    { key: 'neutral', label: t('diary.moodNeutral'), color: theme.colors.moodNeutral, icon: '~' },
    { key: 'bad', label: t('diary.moodBad'), color: theme.colors.moodBad, icon: '-' },
  ];

  const handleSave = () => {
    if (!mood || !entry.trim()) return;

    addDiaryEntry({
      id: generateId(),
      date: todayString(),
      mood,
      trigger: trigger.trim(),
      entry: entry.trim(),
      createdAt: Date.now(),
    });

    Alert.alert(t('diary.savedSuccess'));
    navigation.goBack();
  };

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg, flex: 1 },
    header: {
      flexDirection: 'row',
      justifyContent: 'space-between',
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
    },
    backText: { color: theme.colors.primary, fontSize: theme.fontSize.md },
    title: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: theme.colors.text,
    },
    saveButton: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.sm,
      paddingHorizontal: theme.spacing.lg,
      paddingVertical: theme.spacing.sm,
    },
    saveText: {
      fontSize: theme.fontSize.md,
      fontWeight: '600',
      color: theme.colors.textWhite,
    },
    label: {
      fontSize: theme.fontSize.md,
      fontWeight: '600',
      color: theme.colors.text,
      marginBottom: theme.spacing.sm,
      marginTop: theme.spacing.md,
    },
    moodRow: {
      flexDirection: 'row',
      gap: theme.spacing.sm,
    },
    moodButton: {
      flex: 1,
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.md,
      alignItems: 'center',
      borderWidth: 2,
    },
    moodIcon: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      marginBottom: theme.spacing.xs,
    },
    moodLabel: {
      fontSize: theme.fontSize.sm,
      fontWeight: '600',
    },
    input: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.md,
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      borderWidth: 1,
      borderColor: theme.colors.border,
    },
    textArea: {
      minHeight: 150,
      textAlignVertical: 'top',
    },
    disabledSave: { opacity: 0.5 },
  });

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.content}>
        <View style={styles.header}>
          <TouchableOpacity onPress={() => navigation.goBack()}>
            <Text style={styles.backText}>{t('common.cancel')}</Text>
          </TouchableOpacity>
          <Text style={styles.title}>{t('diary.entryTitle')}</Text>
          <TouchableOpacity
            style={[styles.saveButton, (!mood || !entry.trim()) && styles.disabledSave]}
            onPress={handleSave}
            disabled={!mood || !entry.trim()}
          >
            <Text style={styles.saveText}>{t('common.save')}</Text>
          </TouchableOpacity>
        </View>

        <Text style={styles.label}>{t('diary.mood')}</Text>
        <View style={styles.moodRow}>
          {moods.map((m) => (
            <TouchableOpacity
              key={m.key}
              style={[
                styles.moodButton,
                {
                  backgroundColor: mood === m.key ? m.color + '20' : theme.colors.card,
                  borderColor: mood === m.key ? m.color : theme.colors.border,
                },
              ]}
              onPress={() => setMood(m.key)}
            >
              <Text style={[styles.moodIcon, { color: m.color }]}>{m.icon}</Text>
              <Text style={[styles.moodLabel, { color: mood === m.key ? m.color : theme.colors.text }]}>
                {m.label}
              </Text>
            </TouchableOpacity>
          ))}
        </View>

        <Text style={styles.label}>{t('diary.trigger')}</Text>
        <TextInput
          style={styles.input}
          placeholder={t('diary.triggerPlaceholder')}
          placeholderTextColor={theme.colors.textLight}
          value={trigger}
          onChangeText={setTrigger}
        />

        <Text style={styles.label}>{t('diary.entryTitle')}</Text>
        <TextInput
          style={[styles.input, styles.textArea]}
          placeholder={t('diary.entryPlaceholder')}
          placeholderTextColor={theme.colors.textLight}
          value={entry}
          onChangeText={setEntry}
          multiline
        />
      </View>
    </SafeAreaView>
  );
}
