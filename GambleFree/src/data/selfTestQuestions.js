// Questions based on DSM-5 criteria for gambling disorder
export const selfTestQuestions = [
  { id: 1, key: 'selfTest.q1' },
  { id: 2, key: 'selfTest.q2' },
  { id: 3, key: 'selfTest.q3' },
  { id: 4, key: 'selfTest.q4' },
  { id: 5, key: 'selfTest.q5' },
  { id: 6, key: 'selfTest.q6' },
  { id: 7, key: 'selfTest.q7' },
  { id: 8, key: 'selfTest.q8' },
  { id: 9, key: 'selfTest.q9' },
  { id: 10, key: 'selfTest.q10' },
];

export function evaluateTest(answers) {
  const score = answers.filter(Boolean).length;
  let risk;
  if (score <= 2) risk = 'low';
  else if (score <= 5) risk = 'medium';
  else risk = 'high';
  return { score, total: selfTestQuestions.length, risk };
}
