import AsyncStorage from '@react-native-async-storage/async-storage';

const KEYS = {
  SETTINGS: '@gamblefree_settings',
  STREAK: '@gamblefree_streak',
  DIARY: '@gamblefree_diary',
  TEST_RESULTS: '@gamblefree_test_results',
};

export async function loadData(key) {
  try {
    const json = await AsyncStorage.getItem(key);
    return json ? JSON.parse(json) : null;
  } catch {
    return null;
  }
}

export async function saveData(key, data) {
  try {
    await AsyncStorage.setItem(key, JSON.stringify(data));
  } catch {
    // silently fail
  }
}

export async function removeData(key) {
  try {
    await AsyncStorage.removeItem(key);
  } catch {
    // silently fail
  }
}

export async function clearAll() {
  try {
    await AsyncStorage.multiRemove(Object.values(KEYS));
  } catch {
    // silently fail
  }
}

export { KEYS };
