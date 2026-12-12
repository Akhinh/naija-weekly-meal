/// Ingredients for every dish.
///
/// Rules:
///  * The key must match the dish name in food_pool.dart exactly.
///  * One ingredient per line, as plain text with no quantities.
///  * The shopping list merges duplicates by name (ignoring capital letters),
///    so spell shared items the same way every time: always "Palm oil",
///    never "Red oil" in one dish and "Palm oil" in another.
///  * To add a dish: add it to food_pool.dart, add its entry here, and add a
///    photo to assets/foods/. The tests fail if an entry is missing or misspelt.
const Map<String, List<String>> ingredients = {
  // ───────── Morning ─────────
  'Akara and Pap': [
    'Beans', 'Onions', 'Scotch bonnet pepper', 'Salt', 'Vegetable oil',
    'Ogi (pap)', 'Sugar', 'Milk',
  ],
  'Moi Moi and Pap': [
    'Beans', 'Red bell pepper (tatashe)', 'Scotch bonnet pepper', 'Onions',
    'Vegetable oil', 'Crayfish', 'Seasoning cubes', 'Salt', 'Eggs',
    'Ogi (pap)', 'Sugar',
  ],
  'Yam and Egg Sauce': [
    'Yam', 'Eggs', 'Tomatoes', 'Onions', 'Scotch bonnet pepper',
    'Vegetable oil', 'Seasoning cubes', 'Salt',
  ],
  'Bread and Egg': [
    'Bread', 'Eggs', 'Onions', 'Tomatoes', 'Vegetable oil', 'Salt', 'Butter',
  ],
  'Fried Plantain and Egg': [
    'Ripe plantain', 'Eggs', 'Onions', 'Scotch bonnet pepper',
    'Vegetable oil', 'Salt',
  ],
  'Yam and Fish Stew': [
    'Yam', 'Fresh fish', 'Tomatoes', 'Red bell pepper (tatashe)',
    'Scotch bonnet pepper', 'Onions', 'Vegetable oil', 'Thyme',
    'Seasoning cubes', 'Salt',
  ],
  'Beans and Plantain': [
    'Beans', 'Ripe plantain', 'Palm oil', 'Onions', 'Crayfish',
    'Scotch bonnet pepper', 'Seasoning cubes', 'Salt', 'Vegetable oil',
  ],
  'Nigerian Pancakes': [
    'Flour', 'Eggs', 'Milk', 'Sugar', 'Butter', 'Nutmeg', 'Salt',
    'Vegetable oil',
  ],
  'Boli and Groundnut': [
    'Ripe plantain', 'Groundnuts', 'Scotch bonnet pepper', 'Salt',
  ],
  'Ogi and Akara': [
    'Ogi (pap)', 'Sugar', 'Milk', 'Beans', 'Onions', 'Scotch bonnet pepper',
    'Salt', 'Vegetable oil',
  ],
  'Sweet Potato and Egg': [
    'Sweet potatoes', 'Eggs', 'Onions', 'Tomatoes', 'Scotch bonnet pepper',
    'Vegetable oil', 'Seasoning cubes', 'Salt',
  ],
  'Masa': [
    'Rice', 'Yeast', 'Sugar', 'Salt', 'Vegetable oil', 'Yaji (suya spice)',
  ],

  // ───────── Afternoon ─────────
  'Jollof Rice and Chicken': [
    'Long grain parboiled rice', 'Chicken', 'Tomatoes',
    'Red bell pepper (tatashe)', 'Scotch bonnet pepper', 'Onions',
    'Tomato paste', 'Vegetable oil', 'Curry powder', 'Thyme', 'Bay leaves',
    'Seasoning cubes', 'Salt',
  ],
  'Fried Rice and Plantain': [
    'Long grain parboiled rice', 'Carrots', 'Green peas', 'Green beans',
    'Spring onions', 'Onions', 'Curry powder', 'Thyme', 'Seasoning cubes',
    'Salt', 'Vegetable oil', 'Ripe plantain',
  ],
  'Egusi Soup and Pounded Yam': [
    'Egusi (ground melon seeds)', 'Spinach (efo soko or ugwu or  green vegetable)', 'Palm oil', 'Onions',
    'Crayfish', 'Stockfish', 'Assorted meat', 'Scotch bonnet pepper',
    'Locust beans (iru)', 'Seasoning cubes', 'Salt', 'Yam',
  ],
  'Efo Riro and Eba': [
    'Spinach (efo soko or ugwu or  green vegetable)', 'Palm oil', 'Tomatoes', 'Red bell pepper (tatashe)',
    'Scotch bonnet pepper', 'Onions', 'Locust beans (iru)', 'Crayfish',
    'Assorted meat', 'Stockfish', 'Seasoning cubes', 'Salt', 'Garri',
  ],
  'Okra Soup and Amala': [
    'Okra', 'Palm oil', 'Onions', 'Crayfish', 'Assorted meat', 'Stockfish',
    'Scotch bonnet pepper', 'Locust beans (iru)', 'Seasoning cubes', 'Salt',
    'Yam flour (elubo)',
  ],
  'Ogbono Soup and Fufu': [
    'Ogbono (ground)', 'Palm oil', 'Onions', 'Crayfish', 'Assorted meat',
    'Stockfish', 'Pumpkin leaves (ugu)', 'Scotch bonnet pepper',
    'Seasoning cubes', 'Salt', 'Fufu flour (cassava)',
  ],
  'Banga Soup and Starch': [
    'Palm fruit concentrate (banga)', 'Banga spice mix', 'Fresh fish',
    'Onions', 'Scotch bonnet pepper', 'Crayfish', 'Seasoning cubes', 'Salt',
    'Starch (usi)',
  ],
  'Ofada Rice and Sauce': [
    'Ofada rice', 'Red bell pepper (tatashe)', 'Scotch bonnet pepper',
    'Onions', 'Palm oil', 'Locust beans (iru)', 'Assorted meat', 'Eggs',
    'Seasoning cubes', 'Salt',
  ],
  'White Rice and Stew': [
    'Long grain parboiled rice', 'Tomatoes', 'Red bell pepper (tatashe)',
    'Scotch bonnet pepper', 'Onions', 'Tomato paste', 'Vegetable oil',
    'Beef', 'Thyme', 'Curry powder', 'Seasoning cubes', 'Salt',
  ],
  'Afang Soup and Semo': [
    'Afang leaves', 'Waterleaf', 'Palm oil', 'Assorted meat', 'Stockfish',
    'Dried fish', 'Crayfish', 'Onions', 'Scotch bonnet pepper',
    'Seasoning cubes', 'Salt', 'Semolina (semo)',
  ],
  'Oha Soup and Pounded Yam': [
    'Oha leaves', 'Cocoyam', 'Palm oil', 'Assorted meat', 'Stockfish',
    'Crayfish', 'Ogiri', 'Onions', 'Scotch bonnet pepper', 'Seasoning cubes',
    'Salt', 'Yam',
  ],
  'Native Jollof Rice': [
    'Long grain parboiled rice', 'Palm oil', 'Red bell pepper (tatashe)',
    'Scotch bonnet pepper', 'Onions', 'Smoked fish', 'Crayfish',
    'Locust beans (iru)', 'Assorted meat', 'Seasoning cubes', 'Salt',
  ],

  // ───────── Night ─────────
  'Ewedu, Gbegiri and Amala': [
    'Ewedu leaves (jute)', 'Beans', 'Palm oil', 'Onions',
    'Scotch bonnet pepper', 'Locust beans (iru)', 'Tomatoes',
    'Red bell pepper (tatashe)', 'Assorted meat', 'Seasoning cubes', 'Salt',
    'Yam flour (elubo)',
  ],
  'Vegetable Soup and Eba': [
    'Pumpkin leaves (ugu)', 'Palm oil', 'Assorted meat', 'Stockfish',
    'Dried fish', 'Crayfish', 'Onions', 'Scotch bonnet pepper',
    'Locust beans (iru)', 'Seasoning cubes', 'Salt', 'Garri',
  ],
  'Egusi Soup and Semovita': [
    'Egusi (ground melon seeds)', 'Spinach (efo soko or ugwu or  green vegetable)', 'Palm oil', 'Onions',
    'Crayfish', 'Stockfish', 'Assorted meat', 'Scotch bonnet pepper',
    'Seasoning cubes', 'Salt', 'Semovita',
  ],
  'Catfish Pepper Soup': [
    'Fresh catfish', 'Pepper soup spice', 'Scotch bonnet pepper', 'Onions',
    'Scent leaves', 'Seasoning cubes', 'Salt',
  ],
  'Yam Porridge': [
    'Yam', 'Palm oil', 'Tomatoes', 'Red bell pepper (tatashe)',
    'Scotch bonnet pepper', 'Onions', 'Crayfish', 'Smoked fish', 'Spinach (efo soko or ugwu or  green vegetable)',
    'Seasoning cubes', 'Salt',
  ],
  'Ofe Onugbu and Fufu': [
    'Bitterleaf', 'Cocoyam', 'Palm oil', 'Assorted meat', 'Stockfish',
    'Dried fish', 'Crayfish', 'Ogiri', 'Onions', 'Scotch bonnet pepper',
    'Seasoning cubes', 'Salt', 'Fufu flour (cassava)',
  ],
  'Ewa Agoyin and Bread': [
    'Beans', 'Palm oil', 'Dried pepper (ata gungun)', 'Onions',
    'Scotch bonnet pepper', 'Salt', 'Seasoning cubes', 'Bread',
  ],
  'Miyan Kuka and Tuwo Shinkafa': [
    'Baobab leaf powder (kuka)', 'Dried fish', 'Assorted meat',
    'Locust beans (iru)', 'Onions', 'Scotch bonnet pepper', 'Groundnut oil',
    'Seasoning cubes', 'Salt', 'Rice',
  ],
  'Edikang Ikong and Garri': [
    'Pumpkin leaves (ugu)', 'Waterleaf', 'Palm oil', 'Assorted meat',
    'Stockfish', 'Dried fish', 'Crayfish', 'Onions', 'Scotch bonnet pepper',
    'Seasoning cubes', 'Salt', 'Garri',
  ],
  'Okro Soup and Semo': [
    'Okra', 'Palm oil', 'Onions', 'Crayfish', 'Assorted meat', 'Stockfish',
    'Scotch bonnet pepper', 'Locust beans (iru)', 'Seasoning cubes', 'Salt',
    'Semolina (semo)',
  ],
  'Nkwobi': [
    'Cow foot', 'Palm oil', 'Edible potash (akanwu)', 'Utazi leaves',
    'Ehuru (calabash nutmeg)', 'Onions', 'Scotch bonnet pepper', 'Crayfish',
    'Seasoning cubes', 'Salt',
  ],
  'Pounded Yam and Efo Elegusi': [
    'Yam', 'Spinach (efo soko or ugwu or  green vegetable)', 'Egusi (ground melon seeds)', 'Palm oil', 'Onions',
    'Crayfish', 'Assorted meat', 'Stockfish', 'Scotch bonnet pepper',
    'Locust beans (iru)', 'Seasoning cubes', 'Salt',
  ],
};

/// The ingredient list for [dish], or null if none has been written yet.
List<String>? ingredientsFor(String dish) => ingredients[dish];
