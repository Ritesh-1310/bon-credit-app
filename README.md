# BON Credit App

A simple Flutter app built as part of the **Flutter Engineer (AI-Native)** interview task for **BON**.  
This app demonstrates listing credit cards, showing detailed views, and integrating an AI-powered chatbot to answer user queries about credit cards.

---
## 📂 Project Structure
```bash
lib/
├─ core/
│  ├─ utils/
│  │  └─ card_gradient.dart
│  ├─ app_router.dart
|  └─ theme.dart
|
├─ common/
│  └─ widgets/         
|     ├─ empty_state.dart  
|     └─ loading_overlay.dart
|
├─ features/
|  ├─ cards/
│  │  ├─ data/
│  │  │  └─ card_repository.dart  # MockCardRepository
│  │  ├─ domain/
│  │  │  └─ credit_card.dart
│  │  ├─ providers/
│  │  │  └─ cards_providers.dart
│  │  └─ presentation/
│  │     ├─ cards_screen.dart
│  │     ├─ card_detail_screen.dart
│  │     └─ widgets/
│  │        ├─ card_tile.dart
│  │        ├─ credit_card_widget.dart
|  │        ├─ detail_row.dart
|  │        ├─ details_card.dart
|  │        └─ reward_section.dart
|  └─ chat/
│     ├─ data/
│     │  └─ ai_repository.dart       # OpenAIApiRepository
│     ├─ domain/
│     │  └─ message.dart
│     ├─ providers/
│     │  └─ chat_providers.dart      # ChatController + typingProvider
│     └─ presentation/
|        ├─ chat_screen.dart
│        └─ widgets/                 
|           ├─ chat_bubble.dart
|           ├─ chat_hint.dart
|           ├─ chat_input_field.dart
|           └─ typing_indicator.dart
|
├─ app.dart
├─ main.dart
pubspec.yaml
README.md
```

---

## ✨ Features

- **Home Screen**  
  Displays a list of credit cards with:
  - Bank name
  - Masked card number
  - Cardholder name
  - Expiry date

- **Detail Screen**  
  Shows detailed information about the selected credit card, including:
  - Cardholder info
  - Interest rate
  - Annual fees
  - Rewards & Benefits

- **AI Chatbot**  
  - Chat with an AI assistant about credit cards  
  - Example queries:  
    - *"Which card is best for frequent flyers?"*  
    - *"Explain APR in simple terms."*  

- **State Management**  
  Implemented using **Riverpod** for a clean and reactive architecture.

- **Other Technicals**  
  - Clean & modular code structure  
  - Responsive UI for multiple screen sizes  
  - Error handling for API calls  
  - Smooth UI transitions & animations  

---

## 🛠️ Tech Stack

- **Flutter** (3.32.4)  
- **Dart**  (3.8.1)
- **Riverpod** (state management)  
- **Material 3 UI**  
- **OpenAI** (AI chatbot integration)  

---

## 🚀 Getting Started

### 1. Clone the repository
```bash
git clone git@github.com:Ritesh-1310/bon-credit-app.git
```

### 2. Change the directory
```bash
cd bon-credit-app
```

### 3. Install dependencies
```bash
flutter pub get
```

### 4. Run the app
```bash
flutter run --dart-define=OPENAI_API_KEY=<your_api_key_here>
```

----
## NOTE: Configure OpenAI API Key
This app uses the OpenAI API for chatbot responses.
You need to provide your own API key.
