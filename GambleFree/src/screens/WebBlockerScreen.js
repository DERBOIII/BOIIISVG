import React, { useState } from 'react';
import { View, Text, StyleSheet, TextInput, TouchableOpacity, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';
import { isBlockedSite } from '../data/blockedSites';

export default function WebBlockerScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { state } = useApp();
  const [url, setUrl] = useState('');
  const [checkResult, setCheckResult] = useState(null); // null, 'blocked', 'safe'

  // Redirect to Premium if not premium
  if (!state.isPremium) {
    return (
      <SafeAreaView style={{ flex: 1, backgroundColor: theme.colors.background }}>
        <View style={{ flex: 1, justifyContent: 'center', alignItems: 'center', padding: 32 }}>
          <Text style={{ fontSize: 40, marginBottom: 16 }}>*</Text>
          <Text style={{ fontSize: 20, fontWeight: 'bold', color: theme.colors.text, textAlign: 'center', marginBottom: 8 }}>
            {t('premium.locked')}
          </Text>
          <Text style={{ fontSize: 16, color: theme.colors.textLight, textAlign: 'center', marginBottom: 24 }}>
            {t('premium.feature1Desc')}
          </Text>
          <TouchableOpacity
            style={{ backgroundColor: theme.colors.premium, borderRadius: 24, paddingHorizontal: 32, paddingVertical: 16 }}
            onPress={() => navigation.navigate('Premium')}
          >
            <Text style={{ fontSize: 16, fontWeight: 'bold', color: '#333' }}>{t('premium.upgrade')}</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  const handleCheck = () => {
    if (!url.trim()) return;
    const blocked = isBlockedSite(url.trim());
    setCheckResult(blocked ? 'blocked' : 'safe');
  };

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg },
    backButton: { marginBottom: theme.spacing.md },
    backText: { color: theme.colors.primary, fontSize: theme.fontSize.md },
    title: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: theme.colors.text,
      marginBottom: theme.spacing.xs,
    },
    subtitle: {
      fontSize: theme.fontSize.md,
      color: theme.colors.textLight,
      marginBottom: theme.spacing.lg,
    },
    inputRow: {
      flexDirection: 'row',
      marginBottom: theme.spacing.lg,
      gap: theme.spacing.sm,
    },
    input: {
      flex: 1,
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.md,
      fontSize: theme.fontSize.md,
      color: theme.colors.text,
      borderWidth: 1,
      borderColor: theme.colors.border,
    },
    goButton: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.md,
      paddingHorizontal: theme.spacing.lg,
      justifyContent: 'center',
    },
    goText: {
      fontSize: theme.fontSize.md,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
    resultCard: {
      borderRadius: theme.borderRadius.lg,
      padding: theme.spacing.xl,
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
    },
    resultIcon: {
      fontSize: 48,
      marginBottom: theme.spacing.md,
    },
    resultTitle: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      marginBottom: theme.spacing.sm,
    },
    resultDesc: {
      fontSize: theme.fontSize.md,
      textAlign: 'center',
      lineHeight: 22,
    },
    safetyButton: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.md,
      alignItems: 'center',
      marginTop: theme.spacing.md,
    },
    safetyText: {
      fontSize: theme.fontSize.md,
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

        <Text style={styles.title}>{t('blocker.title')}</Text>
        <Text style={styles.subtitle}>{t('blocker.subtitle')}</Text>

        <View style={styles.inputRow}>
          <TextInput
            style={styles.input}
            placeholder={t('blocker.urlPlaceholder')}
            placeholderTextColor={theme.colors.textLight}
            value={url}
            onChangeText={(text) => { setUrl(text); setCheckResult(null); }}
            autoCapitalize="none"
            autoCorrect={false}
            keyboardType="url"
          />
          <TouchableOpacity style={styles.goButton} onPress={handleCheck}>
            <Text style={styles.goText}>{t('blocker.go')}</Text>
          </TouchableOpacity>
        </View>

        {checkResult === 'blocked' && (
          <View style={[styles.resultCard, { backgroundColor: theme.colors.danger + '15' }]}>
            <Text style={styles.resultIcon}>X</Text>
            <Text style={[styles.resultTitle, { color: theme.colors.danger }]}>
              {t('blocker.blocked')}
            </Text>
            <Text style={[styles.resultDesc, { color: theme.colors.text }]}>
              {t('blocker.blockedDesc')}
            </Text>
            <TouchableOpacity
              style={styles.safetyButton}
              onPress={() => { setUrl(''); setCheckResult(null); }}
            >
              <Text style={styles.safetyText}>{t('blocker.backToSafety')}</Text>
            </TouchableOpacity>
          </View>
        )}

        {checkResult === 'safe' && (
          <View style={[styles.resultCard, { backgroundColor: theme.colors.secondary + '15' }]}>
            <Text style={styles.resultIcon}>OK</Text>
            <Text style={[styles.resultTitle, { color: theme.colors.secondary }]}>
              {t('blocker.safesite')}
            </Text>
          </View>
        )}
      </ScrollView>
    </SafeAreaView>
  );
}
