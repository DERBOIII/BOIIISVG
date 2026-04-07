import React from 'react';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { useTranslation } from 'react-i18next';
import { Text } from 'react-native';
import { useTheme } from '../context/ThemeContext';

import HomeScreen from '../screens/HomeScreen';
import PanicScreen from '../screens/PanicScreen';
import SelfTestScreen from '../screens/SelfTestScreen';
import TestResultScreen from '../screens/TestResultScreen';
import InfoScreen from '../screens/InfoScreen';
import HelplineScreen from '../screens/HelplineScreen';
import TrackerScreen from '../screens/TrackerScreen';
import DiaryScreen from '../screens/DiaryScreen';
import DiaryEntryScreen from '../screens/DiaryEntryScreen';
import SettingsScreen from '../screens/SettingsScreen';
import PremiumScreen from '../screens/PremiumScreen';
import WebBlockerScreen from '../screens/WebBlockerScreen';

const Tab = createBottomTabNavigator();
const Stack = createNativeStackNavigator();

function TabIcon({ label, focused, color }) {
  const icons = {
    Home: focused ? '●' : '○',
    'Test & Info': focused ? '◆' : '◇',
    Tracker: focused ? '▲' : '△',
    Diary: focused ? '■' : '□',
    More: focused ? '★' : '☆',
  };
  return <Text style={{ fontSize: 20, color }}>{icons[label] || '○'}</Text>;
}

function HomeStack() {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      <Stack.Screen name="HomeMain" component={HomeScreen} />
      <Stack.Screen name="Panic" component={PanicScreen} />
    </Stack.Navigator>
  );
}

function TestInfoStack() {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      <Stack.Screen name="SelfTest" component={SelfTestScreen} />
      <Stack.Screen name="TestResult" component={TestResultScreen} />
      <Stack.Screen name="Info" component={InfoScreen} />
      <Stack.Screen name="Helplines" component={HelplineScreen} />
    </Stack.Navigator>
  );
}

function TrackerStack() {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      <Stack.Screen name="TrackerMain" component={TrackerScreen} />
    </Stack.Navigator>
  );
}

function DiaryStack() {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      <Stack.Screen name="DiaryMain" component={DiaryScreen} />
      <Stack.Screen name="DiaryEntry" component={DiaryEntryScreen} />
    </Stack.Navigator>
  );
}

function MoreStack() {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      <Stack.Screen name="Settings" component={SettingsScreen} />
      <Stack.Screen name="Premium" component={PremiumScreen} />
      <Stack.Screen name="WebBlocker" component={WebBlockerScreen} />
      <Stack.Screen name="HelplinesDirect" component={HelplineScreen} />
    </Stack.Navigator>
  );
}

export default function MainNavigator() {
  const { t } = useTranslation();
  const theme = useTheme();

  return (
    <Tab.Navigator
      screenOptions={({ route }) => ({
        headerShown: false,
        tabBarIcon: ({ focused, color }) => (
          <TabIcon label={route.name} focused={focused} color={color} />
        ),
        tabBarActiveTintColor: theme.colors.primary,
        tabBarInactiveTintColor: theme.colors.textLight,
        tabBarStyle: {
          backgroundColor: theme.colors.card,
          borderTopColor: theme.colors.border,
          paddingBottom: 4,
          height: 60,
        },
        tabBarLabelStyle: {
          fontSize: theme.fontSize.xs,
          fontWeight: '600',
        },
      })}
    >
      <Tab.Screen name="Home" component={HomeStack} options={{ tabBarLabel: t('tabs.home') }} />
      <Tab.Screen name="Test & Info" component={TestInfoStack} options={{ tabBarLabel: t('tabs.test') }} />
      <Tab.Screen name="Tracker" component={TrackerStack} options={{ tabBarLabel: t('tabs.tracker') }} />
      <Tab.Screen name="Diary" component={DiaryStack} options={{ tabBarLabel: t('tabs.diary') }} />
      <Tab.Screen name="More" component={MoreStack} options={{ tabBarLabel: t('tabs.more') }} />
    </Tab.Navigator>
  );
}
