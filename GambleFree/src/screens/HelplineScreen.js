import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity, Linking } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { helplines } from '../data/helplines';

export default function HelplineScreen({ navigation }) {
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
      marginBottom: theme.spacing.sm,
    },
    subtitle: {
      fontSize: theme.fontSize.md,
      color: theme.colors.textLight,
      lineHeight: 22,
      marginBottom: theme.spacing.lg,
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
    cardName: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.text,
      marginBottom: theme.spacing.xs,
    },
    cardDesc: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
      lineHeight: 20,
      marginBottom: theme.spacing.sm,
    },
    cardHours: {
      fontSize: theme.fontSize.xs,
      color: theme.colors.primary,
      marginBottom: theme.spacing.md,
    },
    actionRow: {
      flexDirection: 'row',
      gap: theme.spacing.sm,
    },
    callButton: {
      flex: 1,
      backgroundColor: theme.colors.secondary,
      borderRadius: theme.borderRadius.sm,
      padding: theme.spacing.sm,
      alignItems: 'center',
    },
    callText: {
      fontSize: theme.fontSize.sm,
      fontWeight: '600',
      color: theme.colors.textWhite,
    },
    webButton: {
      flex: 1,
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.sm,
      padding: theme.spacing.sm,
      alignItems: 'center',
    },
    webText: {
      fontSize: theme.fontSize.sm,
      fontWeight: '600',
      color: theme.colors.textWhite,
    },
  });

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <TouchableOpacity style={styles.backButton} onPress={() => navigation.goBack()}>
          <Text style={styles.backText}>{t('common.back')}</Text>
        </TouchableOpacity>

        <Text style={styles.title}>{t('helplines.title')}</Text>
        <Text style={styles.subtitle}>{t('helplines.subtitle')}</Text>

        {helplines.map((hl) => (
          <View key={hl.id} style={styles.card}>
            <Text style={styles.cardName}>{t(hl.nameKey)}</Text>
            <Text style={styles.cardDesc}>{t(hl.descKey)}</Text>
            {hl.hoursKey && <Text style={styles.cardHours}>{t(hl.hoursKey)}</Text>}
            <View style={styles.actionRow}>
              {hl.phone && (
                <TouchableOpacity
                  style={styles.callButton}
                  onPress={() => Linking.openURL(`tel:${hl.phone.replace(/\s/g, '')}`)}
                >
                  <Text style={styles.callText}>{t('helplines.callNow')}</Text>
                </TouchableOpacity>
              )}
              {hl.website && (
                <TouchableOpacity
                  style={styles.webButton}
                  onPress={() => Linking.openURL(hl.website)}
                >
                  <Text style={styles.webText}>{t('helplines.visitWebsite')}</Text>
                </TouchableOpacity>
              )}
            </View>
          </View>
        ))}
      </ScrollView>
    </SafeAreaView>
  );
}
