import React, { useState, useEffect, useRef } from 'react';
import { View, Text, StyleSheet, TouchableOpacity, ScrollView, Animated, Linking } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';

const BREATH_DURATION = 4000; // 4 seconds per phase

export default function PanicScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const [phase, setPhase] = useState('in'); // in, hold, out
  const scaleAnim = useRef(new Animated.Value(1)).current;
  const opacityAnim = useRef(new Animated.Value(0.6)).current;

  useEffect(() => {
    const breathCycle = () => {
      // Breathe in
      setPhase('in');
      Animated.parallel([
        Animated.timing(scaleAnim, { toValue: 1.5, duration: BREATH_DURATION, useNativeDriver: true }),
        Animated.timing(opacityAnim, { toValue: 1, duration: BREATH_DURATION, useNativeDriver: true }),
      ]).start(() => {
        // Hold
        setPhase('hold');
        setTimeout(() => {
          // Breathe out
          setPhase('out');
          Animated.parallel([
            Animated.timing(scaleAnim, { toValue: 1, duration: BREATH_DURATION, useNativeDriver: true }),
            Animated.timing(opacityAnim, { toValue: 0.6, duration: BREATH_DURATION, useNativeDriver: true }),
          ]).start(() => {
            breathCycle();
          });
        }, BREATH_DURATION);
      });
    };

    breathCycle();
    return () => {
      scaleAnim.stopAnimation();
      opacityAnim.stopAnimation();
    };
  }, []);

  const phaseText = {
    in: t('panic.breatheIn'),
    hold: t('panic.hold'),
    out: t('panic.breatheOut'),
  };

  const tips = [
    t('panic.tip1'),
    t('panic.tip2'),
    t('panic.tip3'),
    t('panic.tip4'),
    t('panic.tip5'),
    t('panic.tip6'),
  ];

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: '#1B2838' },
    content: { padding: theme.spacing.lg, alignItems: 'center' },
    backButton: {
      alignSelf: 'flex-start',
      padding: theme.spacing.sm,
      marginBottom: theme.spacing.md,
    },
    backText: { color: theme.colors.textWhite, fontSize: theme.fontSize.md },
    title: {
      fontSize: theme.fontSize.xxl,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
      textAlign: 'center',
    },
    subtitle: {
      fontSize: theme.fontSize.md,
      color: '#AAB8C2',
      textAlign: 'center',
      marginTop: theme.spacing.sm,
      marginBottom: theme.spacing.xl,
    },
    breathCircle: {
      width: 200,
      height: 200,
      borderRadius: 100,
      backgroundColor: theme.colors.primary,
      justifyContent: 'center',
      alignItems: 'center',
      marginBottom: theme.spacing.lg,
    },
    breathText: {
      fontSize: theme.fontSize.lg,
      color: theme.colors.textWhite,
      fontWeight: '600',
    },
    tipsTitle: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
      alignSelf: 'flex-start',
      marginTop: theme.spacing.xl,
      marginBottom: theme.spacing.md,
    },
    tipCard: {
      backgroundColor: 'rgba(255,255,255,0.1)',
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.md,
      marginBottom: theme.spacing.sm,
      width: '100%',
    },
    tipText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.textWhite,
      lineHeight: 22,
    },
    emergencyButton: {
      backgroundColor: theme.colors.danger,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.lg,
      alignItems: 'center',
      width: '100%',
      marginTop: theme.spacing.lg,
    },
    emergencyText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
    youGotThis: {
      fontSize: theme.fontSize.xl,
      fontWeight: 'bold',
      color: theme.colors.secondary,
      textAlign: 'center',
      marginTop: theme.spacing.xl,
      marginBottom: theme.spacing.lg,
    },
  });

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.content}>
        <TouchableOpacity style={styles.backButton} onPress={() => navigation.goBack()}>
          <Text style={styles.backText}>{t('common.close')}</Text>
        </TouchableOpacity>

        <Text style={styles.title}>{t('panic.title')}</Text>
        <Text style={styles.subtitle}>{t('panic.subtitle')}</Text>

        <Animated.View
          style={[
            styles.breathCircle,
            { transform: [{ scale: scaleAnim }], opacity: opacityAnim },
          ]}
        >
          <Text style={styles.breathText}>{phaseText[phase]}</Text>
        </Animated.View>

        <Text style={styles.tipsTitle}>{t('panic.tipsTitle')}</Text>
        {tips.map((tip, i) => (
          <View key={i} style={styles.tipCard}>
            <Text style={styles.tipText}>{tip}</Text>
          </View>
        ))}

        <Text style={styles.youGotThis}>{t('panic.youGotThis')}</Text>

        <TouchableOpacity
          style={styles.emergencyButton}
          onPress={() => Linking.openURL('tel:0800-1372700')}
        >
          <Text style={styles.emergencyText}>{t('panic.emergency')}</Text>
        </TouchableOpacity>
      </ScrollView>
    </SafeAreaView>
  );
}
