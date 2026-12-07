const dayNames = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
const dayLetters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
const monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
const slots = ['Morning', 'Afternoon', 'Night'];

/// Each slot needs at least 9 foods: 7 for the week + 2 alternatives.
const Map<String, List<String>> pool = {
  'Morning': [
    'Akara and Pap', 'Moi Moi and Pap', 'Yam and Egg Sauce', 'Bread and Egg',
    'Fried Plantain and Egg', 'Yam and Fish Stew', 'Beans and Plantain',
    'Nigerian Pancakes', 'Boli and Groundnut', 'Ogi and Akara',
    'Sweet Potato and Egg', 'Masa',
  ],
  'Afternoon': [
    'Jollof Rice and Chicken', 'Fried Rice and Plantain', 'Egusi Soup and Pounded Yam',
    'Efo Riro and Eba', 'Okra Soup and Amala', 'Ogbono Soup and Fufu',
    'Banga Soup and Starch', 'Ofada Rice and Sauce', 'White Rice and Stew',
    'Afang Soup and Semo', 'Oha Soup and Pounded Yam', 'Native Jollof Rice',
  ],
  'Night': [
    'Ewedu, Gbegiri and Amala', 'Vegetable Soup and Eba', 'Egusi Soup and Semovita',
    'Catfish Pepper Soup', 'Yam Porridge', 'Ofe Onugbu and Fufu',
    'Ewa Agoyin and Bread', 'Miyan Kuka and Tuwo Shinkafa', 'Edikang Ikong and Garri',
    'Okro Soup and Semo', 'Nkwobi', 'Pounded Yam and Efo Elegusi',
  ],
};
