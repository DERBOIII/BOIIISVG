import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';

export default function TestResultScreen({ route, navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { result } = route.params;

  const riskConfig = {
    low: {
      color: theme.colors.secondary,
      title: t('testResult.lowRisk'),
      desc: t('testResult.lowRiskDesc'),
      icon: '✓',
    },
    medium: {
      color: theme.colors.warning,
      title: t('testResult.mediumRisk'),
      desc: t('testResult.mediumRiskDesc'),
      icon: '!',
    },
    high: {
      color: theme.colors.danger,
      title: t('testResult.highRisk'),
      desc: t('testResult.highRiskDesc'),
      icon: '!!',
    },
  };

  const config = riskConfig[result.risk];

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg },
    title: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: theme.colors.text,
      textAlign: 'center',
      marginBottom: theme.spacing.lg,
    },
    resultCard: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.xl,
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
      borderTopWidth: 4,
      borderTopColor: config.color,
      shadowColor: '#000',
      shadowOffset: { width: 0, height: 2 },
      shadowOpacity: 0.1,
      shadowRadius: 8,
      elevation: 3,
    },
    iconCircle: {
      width: 80,
      height: 80,
      borderRadius: 40,
      backgroundColor: config.color + '20',
      justifyContent: 'center',
      alignItems: 'center',
      marginBottom: theme.spacing.md,
    },
    iconText: {
      fontSize: theme.fontSize.xxl,
      fontWeight: 'bold',
      color: config.color,
    },
    riskTitle: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: config.color,
      marginBottom: theme.spacing.sm,
    },
    score: {
      fontSize: theme.fontSize.md,
      color: theme.colors.textLight,
      marginBottom: theme.spacing.md,
    },
    riskDesc: {
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      lineHeight: 24,
      textAlign: 'center',
    },
    button: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.md,
      alignItems: 'center',
      marginBottom: theme.spacing.md,
    },
    buttonText: {
      fontSize: theme.fontSize.md,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
    secondaryButton: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.md,
      alignItems: 'center',
      borderWidth: 1,
      borderColor: theme.colors.border,
      marginBottom: theme.spacing.md,
    },
    secondaryText: {
      fontSize: theme.fontSize.md,
      fontWeight: '600',
      color: theme.colors.primary,
    },
    disclaimer: {
      fontSize: theme.fontSize.xs,
      color: theme.colors.textLight,
      textAlign: 'center',
      marginTop: theme.spacing.lg,
      lineHeight: 18,
    },
  });

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.title}>{t('testResult.title')}</Text>

        <View style={styles.resultCard}>
          <View style={styles.iconCircle}>
            <Text style={styles.iconText}>{config.icon}</Text>
          </View>
          <Text style={styles.riskTitle}>{config.title}</Text>
          <Text style={styles.score}>
            {t('testResult.score', { score: result.score, total: result.total })}
          </Text>
          <Text style={styles.riskDesc}>{config.desc}</Text>
        </View>

        {(result.risk === 'medium' || result.risk === 'high') && (
          <TouchableOpacity
            style={styles.button}
            onPress={() => navigation.navigate('Helplines')}
          >
            <Text style={styles.buttonText}>{t('testResult.getHelp')}</Text>
          </TouchableOpacity>
        )}

        <TouchableOpacity
          style={styles.secondaryButton}
          onPress={() => navigation.navigate('SelfTest')}
        >
          <Text style={styles.secondaryText}>{t('testResult.retakeTest')}</Text>
        </TouchableOpacity>

        <Text style={styles.disclaimer}>{t('testResult.disclaimer')}</Text>
      </ScrollView>
    </SafeAreaView>
  );
}
