const Map<String, String> quoteData = {
  'Very Sad': "The wound is the place where the light enters you. - Rumi",
  'Sad': "Tears are words that need to be written. - Paulo Coelho",
  'Angry': "For every minute you remain angry, you give up sixty seconds of peace of mind. - Ralph Waldo Emerson",
  'Happy': "Happiness is not something ready made. It comes from your own actions. - Dalai Lama",
  'Default': "The journey of a thousand miles begins with a single step. - Lao Tzu",
};

String getQuoteForMood(String? moodLabel) {
  if (moodLabel == null) return quoteData['Default']!;
  return quoteData[moodLabel] ?? quoteData['Default']!;
}