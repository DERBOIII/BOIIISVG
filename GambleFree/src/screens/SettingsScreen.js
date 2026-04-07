import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';

export default function SettingsScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { state, setLanguage, resetAll } = useApp();

  const handleReset = () => {
    Alert.alert(
      t('settings.resetData'),
      t('settings.resetConfirm'),
      [
        { text: t('common.cancel'), style: 'cancel' },
        { text: t('common.yes'), onPress: resetAll, style: 'destructive' },
      ]
    );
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
    section: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      marginBottom: theme.spacing.md,
      shadowColor: '#000',
      shadowOffset: { width: 0, height: 1 },
      shadowOpacity: 0.05,
      shadowRadius: 4,
      elevation: 2,
    },
    row: {
      flexDirection: 'row',
      justifyContent: 'space-between',
      alignItems: 'center',
      padding: theme.spacing.lg,
      borderBottomWidth: 1,
      borderBottomColor: theme.colors.border,
    },
    lastRow: {
      borderBottomWidth: 0,
    },
    rowLabel: {
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
    },
    rowValue: {
      fontSize: theme.fontSize.md,
      color: theme.colors.primary,
      fontWeight: '600',
    },
    langRow: {
      flexDirection: 'row',
      gap: theme.spacing.sm,
    },
    langButton: {
      paddingHorizontal: theme.spacing.md,
      paddingVertical: theme.spacing.sm,
      borderRadius: theme.borderRadius.sm,
      borderWidth: 2,
    },
    langText: {
      fontSize: theme.fontSize.sm,
      fontWeight: '600',
    },
    premiumRow: {
      flexDirection: 'row',
      justifyContent: 'space-between',
      alignItems: 'center',
      padding: theme.spacing.lg,
    },
    premiumBadge: {
      backgroundColor: state.isPremium ? theme.colors.secondary + '20' : theme.colors.border,
      paddingHorizontal: theme.spacing.md,
      paddingVertical: theme.spacing.xs,
      borderRadius: theme.borderRadius.round,
    },
    premiumBadgeText: {
      fontSize: theme.fontSize.sm,
      fontWeight: '600',
      color: state.isPremium ? theme.colors.secondary : theme.colors.textLight,
    },
    navRow: {
      padding: theme.spacing.lg,
      borderBottomWidth: 1,
      borderBottomColor: theme.colors.border,
    },
    navText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.primary,
    },
    dangerButton: {
      backgroundColor: theme.colors.danger + '10',
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginTop: theme.spacing.md,
    },
    dangerText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.danger,
      fontWeight: '600',
    },
    aboutCard: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.lg,
      marginTop: theme.spacing.md,
    },
    aboutTitle: {
      fontSize: theme.fontSize.md,
      fontWeight: 'bold',
      color: theme.colors.text,
      marginBottom: theme.spacing.sm,
    },
    aboutText: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
      lineHeight: 20,
    },
  });

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.title}>{t('settings.title')}</Text>

        <View style={styles.section}>
          <View style={styles.row}>
            <Text style={styles.rowLabel}>{t('settings.language')}</Text>
            <View style={styles.langRow}>
              <TouchableOpacity
                style={[
                  styles.langButton,
                  {
                    backgroundColor: state.language === 'de' ? theme.colors.primary + '20' : 'transparent',
                    borderColor: state.language === 'de' ? theme.colors.primary : theme.colors.border,
                  },
                ]}
                onPress={() => setLanguage('de')}
              >
                <Text
                  style={[styles.langText, { color: state.language === 'de' ? theme.colors.primary : theme.colors.text }]}
                >
                  DE
                </Text>
              </TouchableOpacity>
              <TouchableOpacity
                style={[
                  styles.langButton,
                  {
                    backgroundColor: state.language === 'en' ? theme.colors.primary + '20' : 'transparent',
                    borderColor: state.language === 'en' ? theme.colors.primary : theme.colors.border,
                  },
                ]}
                onPress={() => setLanguage('en')}
              >
                <Text
                  style={[styles.langText, { color: state.language === 'en' ? theme.colors.primary : theme.colors.text }]}
                >
                  EN
                </Text>
              </TouchableOpacity>
            </View>
          </View>

          <View style={[styles.premiumRow, styles.lastRow]}>
            <Text style={styles.rowLabel}>{t('settings.premiumStatus')}</Text>
            <View style={styles.premiumBadge}>
              <Text style={styles.premiumBadgeText}>
                {state.isPremium ? t('premium.active') : t('common.free')}
              </Text>
            </View>
          </View>
        </View>

        <View style={styles.section}>
          <TouchableOpacity style={styles.navRow} onPress={() => navigation.navigate('Premium')}>
            <Text style={styles.navText}>{t('premium.title')}</Text>
          </TouchableOpacity>
          <TouchableOpacity
            style={[styles.navRow, styles.lastRow]}
            onPress={() => navigation.navigate('HelplinesDirect')}
          >
            <Text style={styles.navText}>{t('helplines.title')}</Text>
          </TouchableOpacity>
        </View>

        <TouchableOpacity style={styles.dangerButton} onPress={handleReset}>
          <Text style={styles.dangerText}>{t('settings.resetData')}</Text>
        </TouchableOpacity>

        <View style={styles.aboutCard}>
          <Text style={styles.aboutTitle}>{t('settings.about')}</Text>
          <Text style={styles.aboutText}>{t('settings.aboutDesc')}</Text>
          <Text style={[styles.aboutText, { marginTop: 8 }]}>{t('settings.version')} 1.0.0</Text>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}
