import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';

export default function PremiumScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { state, togglePremium } = useApp();

  const features = [
    { title: t('premium.feature1'), desc: t('premium.feature1Desc'), icon: '[ ]' },
    { title: t('premium.feature2'), desc: t('premium.feature2Desc'), icon: '#' },
    { title: t('premium.feature3'), desc: t('premium.feature3Desc'), icon: '!' },
  ];

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg },
    backButton: { marginBottom: theme.spacing.md },
    backText: { color: theme.colors.primary, fontSize: theme.fontSize.md },
    headerCard: {
      backgroundColor: state.isPremium ? theme.colors.premium + '20' : theme.colors.primary + '15',
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.xl,
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
      borderWidth: state.isPremium ? 2 : 0,
      borderColor: theme.colors.premium,
    },
    crownText: {
      fontSize: 40,
      marginBottom: theme.spacing.sm,
    },
    title: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: state.isPremium ? theme.colors.premiumDark : theme.colors.text,
    },
    subtitle: {
      fontSize: theme.fontSize.md,
      color: theme.colors.textLight,
      marginTop: theme.spacing.xs,
    },
    activeText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.secondary,
      marginTop: theme.spacing.md,
    },
    featureCard: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.lg,
      marginBottom: theme.spacing.md,
      flexDirection: 'row',
      alignItems: 'center',
      shadowColor: '#000',
      shadowOffset: { width: 0, height: 1 },
      shadowOpacity: 0.05,
      shadowRadius: 4,
      elevation: 2,
    },
    featureIcon: {
      width: 50,
      height: 50,
      borderRadius: 25,
      backgroundColor: theme.colors.primary + '15',
      justifyContent: 'center',
      alignItems: 'center',
      marginRight: theme.spacing.md,
    },
    featureIconText: {
      fontSize: theme.fontSize.lg,
      color: theme.colors.primary,
    },
    featureContent: { flex: 1 },
    featureTitle: {
      fontSize: theme.fontSize.md,
      fontWeight: 'bold',
      color: theme.colors.text,
      marginBottom: theme.spacing.xs,
    },
    featureDesc: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
      lineHeight: 20,
    },
    upgradeButton: {
      backgroundColor: theme.colors.premium,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginTop: theme.spacing.md,
      shadowColor: theme.colors.premium,
      shadowOffset: { width: 0, height: 4 },
      shadowOpacity: 0.3,
      shadowRadius: 8,
      elevation: 5,
    },
    upgradeText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: '#333',
    },
    blockerButton: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginTop: theme.spacing.md,
    },
    blockerText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
  });

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <TouchableOpacity style={styles.backButton} onPress={() => navigation.goBack()}>
          <Text style={styles.backText}>{t('common.back')}</Text>
        </TouchableOpacity>

        <View style={styles.headerCard}>
          <Text style={styles.crownText}>*</Text>
          <Text style={styles.title}>{t('premium.title')}</Text>
          <Text style={styles.subtitle}>{t('premium.subtitle')}</Text>
          {state.isPremium && (
            <Text style={styles.activeText}>{t('premium.active')}</Text>
          )}
        </View>

        {features.map((f, i) => (
          <View key={i} style={styles.featureCard}>
            <View style={styles.featureIcon}>
              <Text style={styles.featureIconText}>{f.icon}</Text>
            </View>
            <View style={styles.featureContent}>
              <Text style={styles.featureTitle}>{f.title}</Text>
              <Text style={styles.featureDesc}>{f.desc}</Text>
            </View>
          </View>
        ))}

        {!state.isPremium ? (
          <TouchableOpacity style={styles.upgradeButton} onPress={togglePremium}>
            <Text style={styles.upgradeText}>{t('premium.upgrade')}</Text>
          </TouchableOpacity>
        ) : (
          <TouchableOpacity
            style={styles.blockerButton}
            onPress={() => navigation.navigate('WebBlocker')}
          >
            <Text style={styles.blockerText}>{t('premium.feature1')}</Text>
          </TouchableOpacity>
        )}
      </ScrollView>
    </SafeAreaView>
  );
}
