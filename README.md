# iTranslate

An iOS app that captures text by typing, speaking, or scanning a photo, translates it into a language of your choice, and uses Apple's on-device language model to check the quality of the translation. Everything runs on-device.

## Features

* **Multiple ways to enter text:**
  * **Type** directly into the text field.
  * **Speech-to-text:** real-time dictation using Apple's **Speech** framework.
  * **Image-to-text:** pick a photo from the library or capture one with the camera (single image). Text is extracted with the **Vision** framework's `RecognizeTextRequest` and filled into the text field, where you can edit it before translating.
* **Language Translation:** translates the text into your selected target language using Apple's on-device **Translation** framework. The source language is detected automatically.
* **Target language picker:** choose any language supported by the Translation framework. Your choice is remembered between launches.
* **AI Validation:** the translation is reviewed by Apple's on-device **FoundationModels** language model, which returns a structured verdict: whether the translation looks accurate, a 1-10 score, short feedback, and a suggested correction when needed. If Apple Intelligence is unavailable, you still get the translation, with a note that validation was skipped.
* **History tab:** a list of your translations in the current session, with scores. Swipe to delete or clear all. History is held in memory and is not saved across launches.
* **Native iOS Interface:** built with SwiftUI using Xcode (`iTranslate.xcodeproj`).

## Frameworks Used

* **SwiftUI:** the view layer (including `PhotosPicker` for the photo library).
* **Speech** and **AVFoundation:** capture and transcribe spoken audio in real time.
* **Vision:** on-device text recognition (OCR) from images.
* **Translation:** translates the text into the selected target language.
* **FoundationModels:** access to Apple's on-device foundation model, used to validate translations.

## Architecture

The app follows MVVM, with a service layer wrapping the Apple frameworks. Services sit behind protocols so they can be swapped for mocks in tests.

* **Views:** `RootTabView`, `TranslateView` (with `ResultCard`), `HistoryView`, `CameraPicker`
* **ViewModels:** `TranslateViewModel` (tracks the flow idle → translating → validating → done or failed, and owns mic, OCR and language state), `HistoryViewModel` (shared across tabs via the SwiftUI environment)
* **Services:** `TranslationService`, `ValidationService`, `SpeechRecognitionService`, `TextRecognitionService`, `LanguageService`
* **Models:** `TranslationRecord`, `ValidationResult` (a `@Generable` type for structured model output), `AppLanguage`, `AppError`

## Requirements

* iOS 26.0+
* Xcode 26.0+
* A device with Apple Intelligence available and enabled (required for AI validation; translation and text recognition work without it)
* A physical device is recommended: speech recognition and Apple Intelligence are unreliable in the Simulator, and the Simulator has no camera

## Installation

1. Clone the repository locally:
   ```bash
   git clone git@github.com:ilanchezhiank/iTranslate.git
   ```
2. Open `iTranslate.xcodeproj` in Xcode.
3. Make sure these permission strings are set in the target's Info settings (`Info.plist`):
   * `NSMicrophoneUsageDescription`
   * `NSSpeechRecognitionUsageDescription`
   * `NSCameraUsageDescription`
4. Build and run the project on a physical iOS device.
   * Note: FoundationModels availability depends on the device and its Apple Intelligence status.
   * Translation language models may need to be downloaded the first time a language is used.

## Usage

1. Launch the app and choose a **target language** from the picker at the top of the Translate tab.
2. Enter your text in one of three ways:
   * Type it in.
   * Tap the **mic** icon, grant microphone and speech recognition permissions, and speak. The live transcription fills the text field.
   * Tap the **photo** icon to choose an image, or the **camera** icon to take one. The recognized text fills the text field.
3. Review or edit the text if needed, then tap **Translate**.
4. Read the translation and the AI validation (accuracy verdict, score, feedback and any suggested correction).
5. Open the **History** tab to see earlier translations.

## Known Limitations

* Dictation currently recognizes **English** only.
* The text from a photo or the camera replaces whatever is currently in the text field.
* If the source and target languages are the same, the Translation framework returns an error.
* History is not persisted between launches.

## Recording

https://github.com/user-attachments/assets/5b07b036-41bd-4fe0-a59f-f193d02a8dea
