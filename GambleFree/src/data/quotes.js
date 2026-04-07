export const quotes = {
  de: [
    'Jeder Tag ohne Spiel ist ein gewonnener Tag.',
    'Du bist stärker als jeder Drang.',
    'Freiheit beginnt dort, wo die Sucht endet.',
    'Ein Schritt nach dem anderen – du bist auf dem richtigen Weg.',
    'Dein Wert wird nicht durch Gewinne oder Verluste bestimmt.',
    'Heute ist ein guter Tag, um frei zu sein.',
    'Mut ist nicht die Abwesenheit von Angst, sondern die Entscheidung weiterzumachen.',
    'Jede Reise beginnt mit einem einzigen Schritt.',
    'Du verdienst ein Leben ohne Spielsucht.',
    'Rückschläge sind keine Niederlagen – sie sind Lektionen.',
  ],
  en: [
    'Every day without gambling is a day won.',
    'You are stronger than any urge.',
    'Freedom begins where addiction ends.',
    'One step at a time – you are on the right path.',
    'Your worth is not defined by wins or losses.',
    'Today is a good day to be free.',
    'Courage is not the absence of fear, but the decision to keep going.',
    'Every journey begins with a single step.',
    'You deserve a life free from gambling addiction.',
    'Setbacks are not defeats – they are lessons.',
  ],
};

export function getRandomQuote(language) {
  const list = quotes[language] || quotes.de;
  return list[Math.floor(Math.random() * list.length)];
}
