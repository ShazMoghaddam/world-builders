<a href="https://play.google.com/store/apps/details?id=com.shazmoghaddam.worldbuilders"><img src="assets/readme/banner.png" alt="World Builders. Build your town. Learn as you grow. Ages 5 to 10. Free on Google Play." width="100%"></a>

[![Check](https://github.com/ShazMoghaddam/world-builders/actions/workflows/check.yml/badge.svg)](https://github.com/ShazMoghaddam/world-builders/actions/workflows/check.yml)
[![Licence: MIT](https://img.shields.io/badge/licence-MIT-ff7a2f)](LICENSE)
[![Google Play](https://img.shields.io/badge/Google_Play-free-34A853?logo=googleplay&logoColor=white)](https://play.google.com/store/apps/details?id=com.shazmoghaddam.worldbuilders)
[![Flutter](https://img.shields.io/badge/Flutter-3-02569B?logo=flutter&logoColor=white)](https://flutter.dev)

# World Builders

A learning game for children aged 5 to 10. Every correct answer earns bricks, and bricks unlock new buildings, so the more they learn, the bigger their town grows. It covers maths, reading, science and life skills. It's free, works offline, and has no ads, no in-app purchases and no accounts.

<a href="https://play.google.com/store/apps/details?id=com.shazmoghaddam.worldbuilders"><img src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" alt="Get it on Google Play" height="80"></a>

## Learning zones

| Zone | Subject | What's covered |
| --- | --- | --- |
| Number District | Maths | Adding, taking away, times tables, shapes and counting |
| Story Street | Reading and writing | Spelling, grammar, rhyming, punctuation and vocabulary |
| Discovery Park | Science and nature | Plants, animals, space, weather and the human body |
| Life Lane | Life skills | Healthy eating, safety, manners, empathy and feelings |

Each zone has over 100 questions in three difficulty tiers worth 1, 2 or 3 bricks, which is 420 questions in all.

## Features

- **Build your town:** spend bricks to unlock new buildings
- **Daily Bingo:** a fresh 5×5 board every day, with bonus bricks for completing lines
- **Daily streaks** to build a learning habit
- **Hints** so children are never stuck for long
- **Your own player:** pick an avatar and a name
- Animations, sound effects and haptic feedback on every answer
- **Works offline:** no internet needed after install

## How it's built

[Flutter](https://flutter.dev) 3 (Dart), with [Provider](https://pub.dev/packages/provider) for state, `shared_preferences` for saving progress and `audioplayers` for sound.

```
lib/
├── main.dart              App start, bottom navigation
├── core/                  Theme, shared widgets, audio service
├── data/                  Question and zone models, question repository
├── providers/             App state: bricks, streak, avatar, unlocked buildings
└── features/
    ├── town/              Town screen and building cards
    ├── play/              Zone picker and question screen
    ├── bingo/             Daily Bingo board
    ├── profile/           Profile and achievements
    └── onboarding/        First-run welcome screens
assets/
├── questions/             420 questions as JSON, one file per zone
└── audio/                 Sound effects
test/                      Checks every question file is valid
docs/, store/              Play Store listing, signing guide and store images
```

### Adding questions

Questions live in `assets/questions/<zone>.json`. Each one looks like this:

```json
{
  "id": "nd_001",
  "zone": "number_district",
  "prompt": "What is 3 + 4?",
  "choices": ["5", "6", "7", "8"],
  "answer": 2,
  "bricksReward": 1,
  "bingoTag": "math-add"
}
```

- `answer` is the position of the right choice, **counting from 0**, so `2` means `"7"`.
- `bricksReward` is the difficulty tier: 1, 2 or 3.
- `id` must be unique across all zones, and `zone` must match the file name.

`flutter test` checks all of these rules, and CI runs it on every push.

## Run it locally

You'll need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x).

```bash
git clone https://github.com/ShazMoghaddam/world-builders.git
cd world-builders
flutter pub get
flutter run
flutter test
```

**Release build for Google Play:**

```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

This needs your signing key in `android/key.properties`. That file and the keystore are ignored by git, so they never reach the repo. See [docs/signing-guide.docx](docs/signing-guide.docx).

## Privacy

World Builders keeps everything on the device. There are no accounts, analytics, ads or tracking, and nothing is sent to a server. See the [privacy policy](privacy-policy.html).

## Licence

[MIT](LICENSE). See [CHANGELOG.md](CHANGELOG.md) for what's changed.

---

Created by **Shaz Moghaddam** · London\
[Website](https://shazmoghaddam.github.io/) · [LinkedIn](https://www.linkedin.com/in/shazmoghaddam/)
