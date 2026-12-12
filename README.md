# Naija Meals
Try it on web: install as progressive web app(pwa) https://naijameals.vercel.app/
Try it on Android: download the APK from the https://github.com/Akhinh/naija-weekly-meal/releases

A Flutter app that takes the daily stress out of deciding what to cook. It generates a fresh weekly menu of Nigerian meals, with two alternatives for every dish, so you never have to wonder what's for dinner.

Add screenshots here once you have them:
<p align="center">
  <img src="docs/week.png" width="240" />
  <img src="docs/alternatives.png" width="240" />
  <img src="docs/favourites.png" width="240" />
  <img src="docs/saved.png" width="240" />
</p>


## The problem

"What should I cook today?" is a daily question in most Nigerian households. Naija Meals answers it for the whole week at once, with variety built in, so food choices are easy and meals don't repeat.

## Features

- **Weekly menu, Sunday to Saturday:** every day has morning, afternoon and night meals.
- **No repeats:** a dish never appears twice in the same week.
- **Two alternatives per meal:** don't like the suggestion? Tap an alternative to swap it in.
- **Wide range of Nigerian food:** soups, swallows, rice dishes, breakfast staples and more (egusi, efo riro, ofada rice, akara and pap, ewa agoyin, and others).
- **Bundled food photos:** images ship inside the app, so it works fully offline with no API key. Dishes without a photo show a leaf placeholder.
- **Favourites:** heart any dish and find it again in one place.
- **Saved plans:** name and save a week you like, then reload or delete it later.
- **Offline persistence:** your current week, favourites and saved plans stay on the device between sessions.
- **Fresh week automatically:** a new menu is generated when a new week (Sunday) begins.

## How the menu is generated

Each meal slot (morning, afternoon, night) has its own pool of dishes. For every slot the app:

1. Shuffles the pool.
2. Takes the first 7 dishes as the week's main meals, one per day, so none repeat.
3. Assigns two alternatives per day from the remaining dishes, so alternatives never clash with the week's menu or with each other.

Swapping a main with an alternative keeps both rules intact. See `generateWeek()` in `lib/services/meal_generator.dart`.

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter (Dart), Material 3 |
| State management | `ChangeNotifier` with `ListenableBuilder` |
| Local storage | `shared_preferences` (JSON-serialised state) |
| Images | Bundled assets looked up by dish name |

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- Android Studio or VS Code with the Flutter extension

### Run locally

```bash
git clone https://github.com/akhinh/naija-meals.git
cd naija-meals
flutter pub get
flutter run
```

No API keys or accounts are needed.

## Adding food photos

Photos live in `assets/foods/` and are matched to dishes by file name. The name is the dish in lowercase with spaces and punctuation replaced by underscores:

| Dish | File |
|---|---|
| Jollof Rice and Chicken | `assets/foods/jollof_rice_and_chicken.jpg` |
| Ewedu, Gbegiri and Amala | `assets/foods/ewedu_gbegiri_and_amala.jpg` |

`.jpg`, `.jpeg`, `.png` and `.webp` all work. A full list of expected file names is in [`docs/photo-checklist.md`](docs/photo-checklist.md).

Tips:

- Keep photos around 1000 px wide and under about 250 KB.
- After adding or renaming photos, stop the app and run it again. Hot reload does not pick up new assets.
- Only use photos you have the right to use, and credit the photographers below.

## Project structure

```
lib/
├── main.dart               # entry point
├── app.dart                # MaterialApp and theme wiring
├── data/food_pool.dart     # days, slots and the pool of dishes
├── models/                 # Meal, Week (JSON helpers), SavedPlan
├── services/
│   ├── meal_generator.dart # weekly menu rules
│   └── food_images.dart    # finds bundled photos by dish name
├── state/app_state.dart    # ChangeNotifier: week, favourites, saved plans, persistence
├── screens/                # Week, Favourites, Saved, bottom-nav shell
├── widgets/                # MealCard, DayChip, FoodImage, dialogs, shared UI
├── theme/app_theme.dart    # palette, Material 3 theme, card style
└── utils/date_helpers.dart # week and date helpers
assets/foods/               # bundled dish photos
docs/                       # screenshots and the photo checklist
test/                       # unit tests
```

Logic (models, services, state) is kept separate from UI (screens, widgets), which keeps the menu rules easy to test.

## Tests

```bash
flutter test
```

The generator tests run the menu rules across 50 random seeds: no repeated main per week, two distinct alternatives per meal, and no alternative that clashes with a main. Other tests cover the JSON round trip used for saved plans and the photo file-naming rule.

## Roadmap

- [x] Split code into layers (models, services, state, screens, widgets)
- [x] Bundled photos with placeholders for missing ones
- [x] Unit tests for the menu generator
- [x] Photos for every dish
- [x] Widget tests for the main screens
- [ ] "Cooked" tracking to avoid recently made dishes
- [ ] Filters by region or tribe (Yoruba, Igbo, Hausa, and others)
- [ ] Recipes and ingredient lists with a shopping list
- [ ] iOS build and store release

## Design notes

The interface uses a forest-green and cream palette to reflect the agricultural roots of the food, with ochre kept for small accents. The focus is on large photography, clear typography and generous spacing.

## Photo credits

List each photo you add here, for example:

| Dish | Photographer | Source |
|---|---|---|
| akara and Pap | Tochukwu Ekeh | [link](https://www.pexels.com/photo/delicious-fried-pastries-with-custard-dish-37324437/) |
| moi moi and pap | pinterest | [Link](https://www.pinterest.com/pin/1085649053904950384/) |
| yam and egg sauce | golden recipe pinterest | [Link](https://www.pinterest.com/pin/911416043364011474/) |
| bread and egg | bestyrecipes pinterest | [Link](https://www.pinterest.com/pin/1035194664366002603/) |
| fried_plantain_and_egg.jpg | joy pinterest | [Link](https://www.pinterest.com/pin/1019361696928439443/) |
| yam and fish sauce | pinterest | [Link](https://www.pinterest.com/pin/911416043364011474/) |
| Beans and Plantain | pinterest | [Link](https://www.pinterest.com/pin/1151866042187953160/) |
| nigerian pancake | awan pinterest | [Link](https://www.pinterest.com/pin/548242954661624431/) |
| boli and groundnut | sela pinterest | [Link](https://www.pinterest.com/pin/412501647096398496/) |
| ogi, akara, fried plantain and eggs | blue collection pinterest | [Link](https://www.pinterest.com/pin/872009546622617790/) |
| Sweet Potato and Egg  | simple meal pinterest | [Link](https://www.pinterest.com/pin/1061442205935365452/) |
| Masa | Emilyna Cullen pinterest | [Link](https://www.pinterest.com/pin/109704940917404406/) |
| Jollof Rice and Chicken | chichi's kitchen pinterest | [Link](https://www.pinterest.com/pin/1145040274142731409/) |
| Fried Rice and Plantain | Eden king pinterest | [Link](https://www.pinterest.com/pin/1086986060080850693/) |
| Egusi Soup and Pounded Yam  | golden kitchen pinterest | [Link](https://www.pinterest.com/pin/911416043367433685/) |
| Efo Riro and Eba | naija home food pinterest | [Link](https://www.pinterest.com/pin/1079667710682265918/) |
| Okra Soup and Amala | pinterest | [Link](https://www.pinterest.com/pin/1128996200373155802/) |
| Ogbono Soup and Fufu | youngjoyce pinterest | [Link](https://www.pinterest.com/pin/886224032935875626/) |
| Banga Soup and Starch | jayomas ete pinterest | [Link](https://www.pinterest.com/pin/1048705463223707446/) |
| Ofada Rice and Sauce | didinmaa pinterest | [Link](https://www.pinterest.com/pin/744008800975414037/) |
| White Rice and Stew | taiwo pinterest | [Link](https://www.pinterest.com/pin/489344315753919546/) |
| Afang Soup and Semo  | pinterest | [Link](https://www.pinterest.com/pin/656329345712660413/) |
| Oha Soup and Pounded Yam | kennyscakes pinterest | [Link](https://www.pinterest.com/pin/1108589264529949492/) |
| Native Jollof Rice | isioma pinterest | [Link](https://www.pinterest.com/pin/998321442414777329/) |
| Ewedu, Gbegiri and Amala | tasty_growth pinterest | [Link](https://www.pinterest.com/pin/1039346420271260582/) |
| Vegetable Soup and Eba | chef kay pinterest | [Link](https://www.pinterest.com/pin/736197870376372112/) |
| Egusi Soup and Semovita | golden kitchen pinterest | [Link](https://www.pinterest.com/pin/911416043366180200/) |
| Catfish Pepper Soup  | naija kitchen dairy pinterest | [Link](https://www.pinterest.com/pin/1123507438329935952/) |
| Yam Porridge | deborah pinterest | [Link](https://www.pinterest.com/pin/828662400222060818/) |
| Ofe Onugbu and Fufu | mo's pinterest | [Link](https://www.pinterest.com/pin/1056727500086565602/) |
| Ewa Agoyin and Bread | ike pinterest | [Link](https://www.pinterest.com/pin/347621664988263019/) |
| Miyan Kuka and Tuwo Shinkafa | the travel pinterest | [Link](https://www.pinterest.com/pin/613052568018712002/) |
| Edikang Ikong and Garri | pdanderson pinterest | [Link](https://www.pinterest.com/pin/844354630175147099/) |
| Okro Soup and Semo | guru pinterest | [Link](https://www.pinterest.com/pin/884816658067167164/) |
| Nkwobi | gbenga pinterest | [Link](https://www.pinterest.com/pin/1007610116625606784/) |
| Pounded Yam and Efo Elegusi | my diaspora kitchen pinterest | [Link](https://www.pinterest.com/pin/532550724686226253/) |


## Author

**[Oyeyinka Azeez Ibikunle]**
[GitHub](https://github.com/akhinh) · [LinkedIn](https://www.linkedin.com/in/azeez-oyeyinka-735529276/) · [Email](mailto:oyeyinka.azeez01@gmail.com)

## License

MIT. See [LICENSE](LICENSE) for details. Photos remain the property of their respective owners and are credited above.
