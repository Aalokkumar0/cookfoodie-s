import '../models/recipe.dart';

// ─── Chefs ───────────────────────────────────────────────────────────────────

const Chef chefSophia = Chef(
  id: 'chef_1',
  name: 'Sophia Rossi',
  avatarUrl:
      'https://images.unsplash.com/photo-1607631568010-a87245c0daf8?w=200&h=200&fit=crop&crop=face',
  followers: 142000,
  recipeCount: 87,
  specialty: 'Italian Cuisine',
);

const Chef chefMarco = Chef(
  id: 'chef_2',
  name: 'Marco Chen',
  avatarUrl:
      'https://images.unsplash.com/photo-1583394293214-c2e6a7b659b3?w=200&h=200&fit=crop&crop=face',
  followers: 98500,
  recipeCount: 64,
  specialty: 'Asian Fusion',
);

const Chef chefAmina = Chef(
  id: 'chef_3',
  name: 'Amina Osei',
  avatarUrl:
      'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=200&h=200&fit=crop&crop=face',
  followers: 76300,
  recipeCount: 52,
  specialty: 'Vegan & Plant-Based',
);

const Chef chefLuca = Chef(
  id: 'chef_4',
  name: 'Luca Bianchi',
  avatarUrl:
      'https://images.unsplash.com/photo-1552058544-f2b08422138a?w=200&h=200&fit=crop&crop=face',
  followers: 210000,
  recipeCount: 120,
  specialty: 'Desserts & Pastry',
);

const Chef chefPriya = Chef(
  id: 'chef_5',
  name: 'Priya Nair',
  avatarUrl:
      'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=200&h=200&fit=crop&crop=face',
  followers: 88400,
  recipeCount: 71,
  specialty: 'Indian & Spices',
);

// ─── Categories ──────────────────────────────────────────────────────────────

const List<FoodCategory> allCategories = [
  FoodCategory(id: 'all', name: 'All', emoji: '🍽️'),
  FoodCategory(id: 'breakfast', name: 'Breakfast', emoji: '🥞'),
  FoodCategory(id: 'lunch', name: 'Lunch', emoji: '🥗'),
  FoodCategory(id: 'dinner', name: 'Dinner', emoji: '🍝'),
  FoodCategory(id: 'dessert', name: 'Desserts', emoji: '🍰'),
  FoodCategory(id: 'vegan', name: 'Vegan', emoji: '🥦'),
  FoodCategory(id: 'quick', name: 'Quick & Easy', emoji: '⚡'),
  FoodCategory(id: 'italian', name: 'Italian', emoji: '🇮🇹'),
  FoodCategory(id: 'asian', name: 'Asian', emoji: '🍜'),
];

// ─── Recipes ─────────────────────────────────────────────────────────────────

const List<Recipe> allRecipes = [
  Recipe(
    id: 'r1',
    title: 'Creamy Tuscan Salmon',
    description:
        'Pan-seared salmon fillet in a rich, velvety sun-dried tomato cream sauce with fresh spinach and aromatic garlic. A restaurant-worthy dish in just 25 minutes.',
    imageUrl:
        'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?w=800&h=600&fit=crop',
    categoryId: 'dinner',
    categoryName: 'Dinner',
    cookTimeMinutes: 25,
    servings: 2,
    difficulty: 'Easy',
    rating: 4.9,
    reviewCount: 2341,
    calories: 520,
    isFeatured: true,
    isTrending: true,
    tags: ['Seafood', 'Creamy', 'Quick'],
    chef: chefSophia,
    ingredients: [
      Ingredient(name: 'Salmon fillets', amount: '2', unit: 'pieces'),
      Ingredient(name: 'Sun-dried tomatoes', amount: '80', unit: 'g'),
      Ingredient(name: 'Fresh spinach', amount: '100', unit: 'g'),
      Ingredient(name: 'Heavy cream', amount: '200', unit: 'ml'),
      Ingredient(name: 'Garlic cloves', amount: '4', unit: ''),
      Ingredient(name: 'Parmesan cheese', amount: '50', unit: 'g'),
      Ingredient(name: 'Olive oil', amount: '2', unit: 'tbsp'),
      Ingredient(name: 'Italian seasoning', amount: '1', unit: 'tsp'),
      Ingredient(name: 'Salt & pepper', amount: '', unit: 'to taste'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Season salmon on both sides with salt, pepper, and Italian seasoning.',
        tip: 'Pat salmon dry first for a better sear.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Heat olive oil in a large skillet over medium-high heat. Sear salmon 4 minutes per side until golden. Remove and set aside.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'In the same pan, sauté minced garlic for 1 minute until fragrant.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Add sun-dried tomatoes and cook for 2 minutes. Pour in heavy cream and bring to a simmer.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Stir in Parmesan cheese and spinach until wilted. Season to taste.',
      ),
      RecipeStep(
        stepNumber: 6,
        instruction:
            'Return salmon to the pan. Spoon sauce over and cook 2 more minutes. Serve immediately.',
        tip: 'Garnish with fresh basil for extra flavor.',
      ),
    ],
  ),

  Recipe(
    id: 'r2',
    title: 'Japanese Ramen Bowl',
    description:
        'Silky tonkotsu broth simmered for hours, topped with chashu pork, a soft-boiled marinated egg, bamboo shoots, and nori. Pure umami perfection.',
    imageUrl:
        'https://images.unsplash.com/photo-1557872943-16a5ac26437e?w=800&h=600&fit=crop',
    categoryId: 'asian',
    categoryName: 'Asian',
    cookTimeMinutes: 180,
    servings: 4,
    difficulty: 'Hard',
    rating: 4.8,
    reviewCount: 1876,
    calories: 680,
    isTrending: true,
    tags: ['Japanese', 'Noodles', 'Comfort Food'],
    chef: chefMarco,
    ingredients: [
      Ingredient(name: 'Ramen noodles', amount: '400', unit: 'g'),
      Ingredient(name: 'Pork belly', amount: '500', unit: 'g'),
      Ingredient(name: 'Chicken stock', amount: '2', unit: 'L'),
      Ingredient(name: 'Soy sauce', amount: '4', unit: 'tbsp'),
      Ingredient(name: 'Mirin', amount: '2', unit: 'tbsp'),
      Ingredient(name: 'Soft-boiled eggs', amount: '4', unit: ''),
      Ingredient(name: 'Bamboo shoots', amount: '100', unit: 'g'),
      Ingredient(name: 'Nori sheets', amount: '4', unit: ''),
      Ingredient(name: 'Green onions', amount: '4', unit: 'stalks'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Simmer pork bones and chicken stock for 3 hours to build a rich broth.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Season broth with soy sauce, mirin, and salt. Strain until clear.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Roll and tie pork belly. Braise in soy sauce, mirin, and sugar for 90 minutes.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Soft-boil eggs for 6 minutes, then marinate in soy sauce for at least 4 hours.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Cook ramen noodles. Assemble bowls with hot broth, noodles, sliced chashu, egg, and toppings.',
      ),
    ],
  ),

  Recipe(
    id: 'r3',
    title: 'Avocado Toast Supreme',
    description:
        'Thick sourdough toast loaded with smashed avocado, cherry tomatoes, poached egg, microgreens, and a drizzle of chili oil. The ultimate brunch staple.',
    imageUrl:
        'https://images.unsplash.com/photo-1541519227354-08fa5d50c820?w=800&h=600&fit=crop',
    categoryId: 'breakfast',
    categoryName: 'Breakfast',
    cookTimeMinutes: 15,
    servings: 2,
    difficulty: 'Easy',
    rating: 4.7,
    reviewCount: 3204,
    calories: 380,
    isTrending: true,
    tags: ['Brunch', 'Healthy', 'Vegetarian'],
    chef: chefAmina,
    ingredients: [
      Ingredient(name: 'Sourdough bread', amount: '2', unit: 'thick slices'),
      Ingredient(name: 'Ripe avocados', amount: '2', unit: ''),
      Ingredient(name: 'Cherry tomatoes', amount: '100', unit: 'g'),
      Ingredient(name: 'Eggs', amount: '2', unit: ''),
      Ingredient(name: 'Lemon juice', amount: '1', unit: 'tbsp'),
      Ingredient(name: 'Chili oil', amount: '1', unit: 'tsp'),
      Ingredient(name: 'Microgreens', amount: '30', unit: 'g'),
      Ingredient(name: 'Flaky sea salt', amount: '', unit: 'pinch'),
      Ingredient(name: 'Everything bagel seasoning', amount: '1', unit: 'tsp'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction: 'Toast sourdough until golden and crispy on both sides.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Mash avocados with lemon juice, salt. Keep slightly chunky.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Poach eggs in gently simmering water with vinegar for 3-4 minutes.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Spread avocado on toast. Top with halved tomatoes and poached egg.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Drizzle with chili oil, scatter microgreens, and finish with flaky salt and bagel seasoning.',
      ),
    ],
  ),

  Recipe(
    id: 'r4',
    title: 'Chocolate Lava Cake',
    description:
        'Warm, rich chocolate cakes with a molten, gooey center. Dusted with powdered sugar and served with a scoop of vanilla ice cream. Pure indulgence.',
    imageUrl:
        'https://images.unsplash.com/photo-1624353365286-3f8d62daad51?w=800&h=600&fit=crop',
    categoryId: 'dessert',
    categoryName: 'Desserts',
    cookTimeMinutes: 20,
    servings: 4,
    difficulty: 'Medium',
    rating: 4.9,
    reviewCount: 4521,
    calories: 440,
    isFeatured: true,
    isTrending: true,
    tags: ['Chocolate', 'Dessert', 'French'],
    chef: chefLuca,
    ingredients: [
      Ingredient(name: 'Dark chocolate (70%)', amount: '200', unit: 'g'),
      Ingredient(name: 'Unsalted butter', amount: '120', unit: 'g'),
      Ingredient(name: 'Eggs', amount: '4', unit: ''),
      Ingredient(name: 'Egg yolks', amount: '4', unit: ''),
      Ingredient(name: 'Caster sugar', amount: '100', unit: 'g'),
      Ingredient(name: 'Plain flour', amount: '40', unit: 'g'),
      Ingredient(name: 'Cocoa powder', amount: '1', unit: 'tbsp'),
      Ingredient(name: 'Vanilla extract', amount: '1', unit: 'tsp'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Preheat oven to 200°C. Butter and dust 4 ramekins with cocoa powder.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Melt chocolate and butter together over a bain-marie until smooth.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction: 'Whisk eggs, yolks, and sugar until pale and ribbon-like.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Fold chocolate mixture into eggs, then sift in flour and fold gently.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Fill ramekins ¾ full. Bake 10-12 minutes until edges are set but center jiggles.',
        tip: 'Can be refrigerated for up to 24 hours before baking.',
      ),
      RecipeStep(
        stepNumber: 6,
        instruction:
            'Rest 1 minute, then invert onto plates. Dust with powdered sugar and serve immediately with ice cream.',
      ),
    ],
  ),

  Recipe(
    id: 'r5',
    title: 'Mango Coconut Buddha Bowl',
    description:
        'Vibrant and nourishing vegan bowl with brown rice, roasted chickpeas, fresh mango, edamame, and a silky coconut-lime dressing.',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&h=600&fit=crop',
    categoryId: 'vegan',
    categoryName: 'Vegan',
    cookTimeMinutes: 30,
    servings: 2,
    difficulty: 'Easy',
    rating: 4.6,
    reviewCount: 1987,
    calories: 420,
    tags: ['Vegan', 'Bowl', 'Healthy', 'Tropical'],
    chef: chefAmina,
    ingredients: [
      Ingredient(name: 'Brown rice', amount: '200', unit: 'g'),
      Ingredient(name: 'Chickpeas', amount: '400', unit: 'g can'),
      Ingredient(name: 'Mango', amount: '1', unit: 'large'),
      Ingredient(name: 'Edamame', amount: '100', unit: 'g'),
      Ingredient(name: 'Avocado', amount: '1', unit: ''),
      Ingredient(name: 'Coconut milk', amount: '120', unit: 'ml'),
      Ingredient(name: 'Lime juice', amount: '2', unit: 'tbsp'),
      Ingredient(name: 'Maple syrup', amount: '1', unit: 'tbsp'),
      Ingredient(name: 'Sriracha', amount: '1', unit: 'tsp'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction: 'Cook brown rice according to package instructions.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Drain and dry chickpeas. Toss with olive oil, cumin, paprika. Roast at 200°C for 25 minutes.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Whisk coconut milk, lime juice, maple syrup, and sriracha for dressing.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction: 'Cube mango and avocado. Thaw edamame.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Assemble bowls with rice, then arrange toppings in sections. Drizzle with dressing.',
      ),
    ],
  ),

  Recipe(
    id: 'r6',
    title: 'Classic Eggs Benedict',
    description:
        'Toasted English muffins topped with Canadian bacon, perfectly poached eggs, and a velvety lemony hollandaise sauce. Brunch royalty.',
    imageUrl:
        'https://images.unsplash.com/photo-1608039829572-78524f79c4c7?w=800&h=600&fit=crop',
    categoryId: 'breakfast',
    categoryName: 'Breakfast',
    cookTimeMinutes: 30,
    servings: 2,
    difficulty: 'Medium',
    rating: 4.7,
    reviewCount: 2104,
    calories: 490,
    tags: ['Brunch', 'Eggs', 'Classic', 'American'],
    chef: chefSophia,
    ingredients: [
      Ingredient(name: 'English muffins', amount: '2', unit: ''),
      Ingredient(name: 'Canadian bacon', amount: '4', unit: 'slices'),
      Ingredient(name: 'Eggs', amount: '4', unit: ''),
      Ingredient(name: 'Egg yolks', amount: '3', unit: ''),
      Ingredient(name: 'Unsalted butter', amount: '115', unit: 'g'),
      Ingredient(name: 'Lemon juice', amount: '1', unit: 'tbsp'),
      Ingredient(name: 'White vinegar', amount: '1', unit: 'tbsp'),
      Ingredient(name: 'Paprika', amount: '', unit: 'pinch'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Make hollandaise: whisk yolks over bain-marie, slowly add melted butter, finish with lemon juice.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Toast English muffins until golden. Warm Canadian bacon in a pan.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction: 'Poach eggs in water with vinegar for 3 minutes.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Assemble: muffin, bacon, egg, hollandaise. Dust with paprika and fresh chives.',
      ),
    ],
  ),

  Recipe(
    id: 'r7',
    title: 'Thai Green Curry',
    description:
        'Fragrant and creamy Thai green curry with tender chicken, eggplant, and Thai basil simmered in rich coconut milk. Serve with jasmine rice.',
    imageUrl:
        'https://images.unsplash.com/photo-1455619452474-d2be8b1e70cd?w=800&h=600&fit=crop',
    categoryId: 'asian',
    categoryName: 'Asian',
    cookTimeMinutes: 35,
    servings: 4,
    difficulty: 'Medium',
    rating: 4.8,
    reviewCount: 3102,
    calories: 560,
    tags: ['Thai', 'Curry', 'Spicy'],
    chef: chefMarco,
    ingredients: [
      Ingredient(name: 'Chicken thighs', amount: '600', unit: 'g'),
      Ingredient(name: 'Coconut milk', amount: '400', unit: 'ml'),
      Ingredient(name: 'Green curry paste', amount: '3', unit: 'tbsp'),
      Ingredient(name: 'Thai eggplant', amount: '200', unit: 'g'),
      Ingredient(name: 'Thai basil', amount: '30', unit: 'g'),
      Ingredient(name: 'Fish sauce', amount: '2', unit: 'tbsp'),
      Ingredient(name: 'Palm sugar', amount: '1', unit: 'tbsp'),
      Ingredient(name: 'Kaffir lime leaves', amount: '4', unit: ''),
      Ingredient(name: 'Jasmine rice', amount: '300', unit: 'g'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Heat oil in a wok. Fry green curry paste for 1-2 minutes until fragrant.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction: 'Add chicken and cook until lightly browned.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Pour in coconut milk. Add eggplant and kaffir lime leaves. Simmer 15 minutes.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Season with fish sauce and palm sugar. Fold in Thai basil.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Serve over steamed jasmine rice with extra basil and sliced chili.',
      ),
    ],
  ),

  Recipe(
    id: 'r8',
    title: 'Spaghetti Carbonara',
    description:
        'Authentic Roman carbonara made with guanciale, egg yolks, Pecorino Romano, and Parmesan. No cream — just pure, creamy egg-based perfection.',
    imageUrl:
        'https://images.unsplash.com/photo-1612874742237-6526221588e3?w=800&h=600&fit=crop',
    categoryId: 'italian',
    categoryName: 'Italian',
    cookTimeMinutes: 25,
    servings: 4,
    difficulty: 'Medium',
    rating: 4.9,
    reviewCount: 5678,
    calories: 620,
    tags: ['Italian', 'Pasta', 'Classic', 'Roman'],
    chef: chefSophia,
    ingredients: [
      Ingredient(name: 'Spaghetti', amount: '400', unit: 'g'),
      Ingredient(name: 'Guanciale (or pancetta)', amount: '200', unit: 'g'),
      Ingredient(name: 'Egg yolks', amount: '6', unit: ''),
      Ingredient(name: 'Whole egg', amount: '2', unit: ''),
      Ingredient(name: 'Pecorino Romano', amount: '80', unit: 'g'),
      Ingredient(name: 'Parmesan', amount: '40', unit: 'g'),
      Ingredient(name: 'Black pepper', amount: '', unit: 'generous amount'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Cook spaghetti in heavily salted boiling water until al dente. Reserve 1 cup pasta water.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction: 'Fry guanciale until crispy. Remove from heat.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Whisk egg yolks, whole eggs, and grated cheeses with lots of black pepper.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Add drained pasta to pan with guanciale. Remove from heat.',
        tip:
            'Heat off is crucial — the residual heat cooks the eggs without scrambling.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Pour egg mixture over pasta. Toss vigorously, adding pasta water bit by bit until glossy and creamy.',
      ),
    ],
  ),

  Recipe(
    id: 'r9',
    title: 'Strawberry Pancakes Stack',
    description:
        'Fluffy buttermilk pancakes stacked high with fresh strawberries, whipped cream, and a drizzle of warm maple syrup. Weekend morning bliss.',
    imageUrl:
        'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=800&h=600&fit=crop',
    categoryId: 'breakfast',
    categoryName: 'Breakfast',
    cookTimeMinutes: 25,
    servings: 4,
    difficulty: 'Easy',
    rating: 4.6,
    reviewCount: 2876,
    calories: 410,
    tags: ['Breakfast', 'Pancakes', 'Sweet'],
    chef: chefLuca,
    ingredients: [
      Ingredient(name: 'All-purpose flour', amount: '200', unit: 'g'),
      Ingredient(name: 'Buttermilk', amount: '300', unit: 'ml'),
      Ingredient(name: 'Eggs', amount: '2', unit: ''),
      Ingredient(name: 'Baking powder', amount: '2', unit: 'tsp'),
      Ingredient(name: 'Sugar', amount: '2', unit: 'tbsp'),
      Ingredient(name: 'Fresh strawberries', amount: '300', unit: 'g'),
      Ingredient(name: 'Maple syrup', amount: '3', unit: 'tbsp'),
      Ingredient(name: 'Whipped cream', amount: '100', unit: 'ml'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction: 'Whisk flour, baking powder, sugar, and a pinch of salt.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'In another bowl, beat eggs and buttermilk. Combine with dry ingredients — do not overmix.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Cook pancakes on a lightly buttered griddle over medium heat until bubbles form, then flip.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction: 'Macerate sliced strawberries with a pinch of sugar.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Stack pancakes, layer with strawberries, whipped cream, and drizzle with warmed maple syrup.',
      ),
    ],
  ),

  Recipe(
    id: 'r10',
    title: 'Kale & Quinoa Power Salad',
    description:
        'A nutrient-dense salad with massaged kale, fluffy quinoa, roasted sweet potato, cranberries, toasted almonds, and a tangy lemon-tahini dressing.',
    imageUrl:
        'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=800&h=600&fit=crop',
    categoryId: 'vegan',
    categoryName: 'Vegan',
    cookTimeMinutes: 35,
    servings: 3,
    difficulty: 'Easy',
    rating: 4.5,
    reviewCount: 1432,
    calories: 350,
    tags: ['Vegan', 'Salad', 'Healthy', 'Gluten-Free'],
    chef: chefAmina,
    ingredients: [
      Ingredient(name: 'Kale', amount: '200', unit: 'g'),
      Ingredient(name: 'Quinoa', amount: '150', unit: 'g'),
      Ingredient(name: 'Sweet potato', amount: '300', unit: 'g'),
      Ingredient(name: 'Dried cranberries', amount: '60', unit: 'g'),
      Ingredient(name: 'Toasted almonds', amount: '50', unit: 'g'),
      Ingredient(name: 'Tahini', amount: '3', unit: 'tbsp'),
      Ingredient(name: 'Lemon juice', amount: '2', unit: 'tbsp'),
      Ingredient(name: 'Maple syrup', amount: '1', unit: 'tsp'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Cook quinoa and let cool. Cube and roast sweet potato at 200°C for 25 mins.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Massage kale with a pinch of salt and olive oil until tender, about 2 minutes.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Whisk tahini, lemon juice, maple syrup, garlic, and water into a smooth dressing.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Combine kale, quinoa, sweet potato. Top with cranberries and almonds.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Drizzle with tahini dressing and toss gently before serving.',
      ),
    ],
  ),

  Recipe(
    id: 'r11',
    title: 'Spiced Lamb Biriyani',
    description:
        'Layered basmati rice and slow-cooked spiced lamb with saffron, fried onions, mint, and dried fruits. A celebration feast in one pot.',
    imageUrl:
        'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=800&h=600&fit=crop',
    categoryId: 'dinner',
    categoryName: 'Dinner',
    cookTimeMinutes: 120,
    servings: 6,
    difficulty: 'Hard',
    rating: 4.8,
    reviewCount: 1654,
    calories: 720,
    tags: ['Indian', 'Rice', 'Festive', 'Spiced'],
    chef: chefPriya,
    ingredients: [
      Ingredient(name: 'Basmati rice', amount: '500', unit: 'g'),
      Ingredient(name: 'Lamb shoulder', amount: '800', unit: 'g'),
      Ingredient(name: 'Yogurt', amount: '200', unit: 'ml'),
      Ingredient(name: 'Onions', amount: '3', unit: 'large'),
      Ingredient(name: 'Saffron strands', amount: '', unit: 'pinch'),
      Ingredient(name: 'Biriyani masala', amount: '2', unit: 'tbsp'),
      Ingredient(name: 'Ghee', amount: '4', unit: 'tbsp'),
      Ingredient(name: 'Fresh mint', amount: '30', unit: 'g'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Marinate lamb in yogurt, spices, and ginger-garlic paste for 2 hours.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Fry sliced onions in ghee until golden and crispy. Set aside half for topping.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Cook marinated lamb with onions until almost done, about 45 minutes.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Par-cook basmati rice in spiced water until 70% done. Drain.',
      ),
      RecipeStep(
        stepNumber: 5,
        instruction:
            'Layer rice over lamb. Sprinkle saffron milk, fried onions, and mint. Seal and steam (dum) for 30 minutes.',
      ),
    ],
  ),

  Recipe(
    id: 'r12',
    title: 'Grilled Mediterranean Chicken',
    description:
        'Juicy chicken thighs marinated with lemon, garlic, oregano, and olive oil, then grilled to perfection. Served with tzatziki and warm pita.',
    imageUrl:
        'https://images.unsplash.com/photo-1598103442097-8b74394b95c3?w=800&h=600&fit=crop',
    categoryId: 'quick',
    categoryName: 'Quick & Easy',
    cookTimeMinutes: 30,
    servings: 4,
    difficulty: 'Easy',
    rating: 4.7,
    reviewCount: 2890,
    calories: 450,
    tags: ['Mediterranean', 'Grilled', 'Healthy', 'Quick'],
    chef: chefSophia,
    ingredients: [
      Ingredient(name: 'Chicken thighs', amount: '8', unit: ''),
      Ingredient(name: 'Olive oil', amount: '4', unit: 'tbsp'),
      Ingredient(name: 'Lemon', amount: '2', unit: ''),
      Ingredient(name: 'Garlic', amount: '6', unit: 'cloves'),
      Ingredient(name: 'Dried oregano', amount: '2', unit: 'tsp'),
      Ingredient(name: 'Greek yogurt', amount: '200', unit: 'g'),
      Ingredient(name: 'Cucumber', amount: '1', unit: ''),
      Ingredient(name: 'Fresh dill', amount: '20', unit: 'g'),
    ],
    steps: [
      RecipeStep(
        stepNumber: 1,
        instruction:
            'Marinate chicken in olive oil, lemon zest and juice, minced garlic, and oregano for 1 hour minimum.',
      ),
      RecipeStep(
        stepNumber: 2,
        instruction:
            'Make tzatziki: grate and drain cucumber, mix with yogurt, garlic, and dill.',
      ),
      RecipeStep(
        stepNumber: 3,
        instruction:
            'Grill chicken on high heat 6-7 minutes per side until charred and cooked through.',
      ),
      RecipeStep(
        stepNumber: 4,
        instruction:
            'Rest for 5 minutes. Serve with tzatziki, warm pita, and fresh salad.',
      ),
    ],
  ),
];

// Helpers
List<Recipe> getByCategory(String categoryId) {
  if (categoryId == 'all') return allRecipes;
  return allRecipes.where((r) => r.categoryId == categoryId).toList();
}

List<Recipe> get featuredRecipes =>
    allRecipes.where((r) => r.isFeatured).toList();

List<Recipe> get trendingRecipes =>
    allRecipes.where((r) => r.isTrending).toList();

List<Chef> get popularChefs => [
  chefSophia,
  chefMarco,
  chefAmina,
  chefLuca,
  chefPriya,
];
