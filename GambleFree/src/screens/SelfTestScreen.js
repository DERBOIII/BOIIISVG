import React, { useState } from 'react';
import { View, Text, StyleSheet, TouchableOpacity, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../context/ThemeContext';
import { useApp } from '../context/AppContext';
import { selfTestQuestions, evaluateTest } from '../data/selfTestQuestions';
import { todayString, generateId } from '../utils/dateUtils';

export default function SelfTestScreen({ navigation }) {
  const { t } = useTranslation();
  const theme = useTheme();
  const { addTestResult } = useApp();
  const [started, setStarted] = useState(false);
  const [currentQ, setCurrentQ] = useState(0);
  const [answers, setAnswers] = useState(Array(selfTestQuestions.length).fill(null));

  const handleAnswer = (value) => {
    const newAnswers = [...answers];
    newAnswers[currentQ] = value;
    setAnswers(newAnswers);
  };

  const handleNext = () => {
    if (currentQ < selfTestQuestions.length - 1) {
      setCurrentQ(currentQ + 1);
    } else {
      const result = evaluateTest(answers);
      addTestResult({ id: generateId(), date: todayString(), ...result });
      navigation.navigate('TestResult', { result });
      setStarted(false);
      setCurrentQ(0);
      setAnswers(Array(selfTestQuestions.length).fill(null));
    }
  };

  const isLastQuestion = currentQ === selfTestQuestions.length - 1;

  const styles = StyleSheet.create({
    container: { flex: 1, backgroundColor: theme.colors.background },
    content: { padding: theme.spacing.lg, flex: 1 },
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
      marginBottom: theme.spacing.xl,
    },
    startButton: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginTop: theme.spacing.lg,
    },
    startText: {
      fontSize: theme.fontSize.lg,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
    progress: {
      fontSize: theme.fontSize.sm,
      color: theme.colors.textLight,
      marginBottom: theme.spacing.md,
    },
    progressBar: {
      height: 6,
      backgroundColor: theme.colors.border,
      borderRadius: 3,
      marginBottom: theme.spacing.xl,
    },
    progressFill: {
      height: 6,
      backgroundColor: theme.colors.primary,
      borderRadius: 3,
    },
    questionText: {
      fontSize: theme.fontSize.lg,
      color: theme.colors.text,
      lineHeight: 28,
      marginBottom: theme.spacing.xl,
    },
    answerButton: {
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginBottom: theme.spacing.md,
      borderWidth: 2,
    },
    answerText: {
      fontSize: theme.fontSize.md,
      fontWeight: '600',
    },
    nextButton: {
      backgroundColor: theme.colors.primary,
      borderRadius: theme.borderRadius.xl,
      padding: theme.spacing.md,
      alignItems: 'center',
      marginTop: theme.spacing.lg,
    },
    nextText: {
      fontSize: theme.fontSize.md,
      fontWeight: 'bold',
      color: theme.colors.textWhite,
    },
    disabledButton: { opacity: 0.5 },
    infoButton: {
      backgroundColor: theme.colors.card,
      borderRadius: theme.borderRadius.md,
      padding: theme.spacing.lg,
      alignItems: 'center',
      marginTop: theme.spacing.md,
      borderWidth: 1,
      borderColor: theme.colors.border,
    },
    infoButtonText: {
      fontSize: theme.fontSize.md,
      color: theme.colors.primary,
      fontWeight: '600',
    },
  });

  if (!started) {
    return (
      <SafeAreaView style={styles.container}>
        <ScrollView contentContainerStyle={styles.content}>
          <Text style={styles.title}>{t('selfTest.title')}</Text>
          <Text style={styles.subtitle}>{t('selfTest.subtitle')}</Text>

          <TouchableOpacity style={styles.startButton} onPress={() => setStarted(true)}>
            <Text style={styles.startText}>{t('selfTest.startTest')}</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.infoButton}
            onPress={() => navigation.navigate('Info')}
          >
            <Text style={styles.infoButtonText}>{t('info.title')}</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.infoButton}
            onPress={() => navigation.navigate('Helplines')}
          >
            <Text style={styles.infoButtonText}>{t('helplines.title')}</Text>
          </TouchableOpacity>
        </ScrollView>
      </SafeAreaView>
    );
  }

  const q = selfTestQuestions[currentQ];

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.content}>
        <Text style={styles.progress}>
          {t('selfTest.question', { current: currentQ + 1, total: selfTestQuestions.length })}
        </Text>
        <View style={styles.progressBar}>
          <View
            style={[
              styles.progressFill,
              { width: `${((currentQ + 1) / selfTestQuestions.length) * 100}%` },
            ]}
          />
        </View>

        <Text style={styles.questionText}>{t(q.key)}</Text>

        <TouchableOpacity
          style={[
            styles.answerButton,
            {
              backgroundColor: answers[currentQ] === true ? theme.colors.danger + '20' : theme.colors.card,
              borderColor: answers[currentQ] === true ? theme.colors.danger : theme.colors.border,
            },
          ]}
          onPress={() => handleAnswer(true)}
        >
          <Text
            style={[
              styles.answerText,
              { color: answers[currentQ] === true ? theme.colors.danger : theme.colors.text },
            ]}
          >
            {t('common.yes')}
          </Text>
        </TouchableOpacity>

        <TouchableOpacity
          style={[
            styles.answerButton,
            {
              backgroundColor: answers[currentQ] === false ? theme.colors.secondary + '20' : theme.colors.card,
              borderColor: answers[currentQ] === false ? theme.colors.secondary : theme.colors.border,
            },
          ]}
          onPress={() => handleAnswer(false)}
        >
          <Text
            style={[
              styles.answerText,
              { color: answers[currentQ] === false ? theme.colors.secondary : theme.colors.text },
            ]}
          >
            {t('common.no')}
          </Text>
        </TouchableOpacity>

        <TouchableOpacity
          style={[styles.nextButton, answers[currentQ] === null && styles.disabledButton]}
          onPress={handleNext}
          disabled={answers[currentQ] === null}
        >
          <Text style={styles.nextText}>
            {isLastQuestion ? t('selfTest.showResult') : t('selfTest.nextQuestion')}
          </Text>
        </TouchableOpacity>
      </View>
    </SafeAreaView>
  );
}
