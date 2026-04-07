import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';

export default function InfoScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg },
    backButton: { marginBottom: theme.spacing.md },
    backText: { color: theme.colors.primary, fontSize: theme.fontSize.md },
    title: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: theme.colors.text,
      marginBottom: theme.spacing.lg,
    },
    section: {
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
    sectionTitle: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.primary,
      marginBottom: theme.spacing.sm,
    },
    sectionText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      lineHeight: 24,
    },
    stageCard: {
      backgroundColor: theme.colors.background,
      borderRadius: theme.borderRadius.sm,
      padding: theme.spacing.md,
      marginTop: theme.spacing.sm,
      borderLeftWidth: 3,
    },
    stageText: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.text,
      lineHeight: 20,
    },
    tipItem: {
      flexDirection: 'row',
      marginTop: theme.spacing.sm,
    },
    tipBullet: {
      fontSize: theme.fontSize.md,
      color: theme.colors.secondary,
      marginRight: theme.spacing.sm,
      fontWeight: 'bold',
    },
    tipText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      flex: 1,
      lineHeight: 22,
    },
  });

  const tips = [
    t('info.tip1'), t('info.tip2'), t('info.tip3'),
    t('info.tip4'), t('info.tip5'), t('info.tip6'),
  ];

  const stages = [
    { text: t('info.stage1'), color: theme.colors.warning },
    { text: t('info.stage2'), color: '#E67E22' },
    { text: t('info.stage3'), color: theme.colors.danger },
  ];

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <TouchableOpacity style={styles.backButton} onPress={() => navigation.goBack()}>
          <Text style={styles.backText}>{t('common.back')}</Text>
        </TouchableOpacity>

        <Text style={styles.title}>{t('info.title')}</Text>

        <View style={styles.section}>
          <Text style={styles.sectionTitle}>{t('info.whatIs')}</Text>
          <Text style={styles.sectionText}>{t('info.whatIsDesc')}</Text>
        </View>

        <View style={styles.section}>
          <Text style={styles.sectionTitle}>{t('info.signs')}</Text>
          <Text style={styles.sectionText}>{t('info.signsDesc')}</Text>
        </View>

        <View style={styles.section}>
          <Text style={styles.sectionTitle}>{t('info.stages')}</Text>
          {stages.map((stage, i) => (
            <View key={i} style={[styles.stageCard, { borderLeftColor: stage.color }]}>
              <Text style={styles.stageText}>{stage.text}</Text>
            </View>
          ))}
        </View>

        <View style={styles.section}>
          <Text style={styles.sectionTitle}>{t('info.tips')}</Text>
          {tips.map((tip, i) => (
            <View key={i} style={styles.tipItem}>
              <Text style={styles.tipBullet}>{i + 1}.</Text>
              <Text style={styles.tipText}>{tip}</Text>
            </View>
          ))}
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}
