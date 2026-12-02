# iTranslate


An iOS application that converts speech to text and translates it into different languages.

## Features

* **Speech-to-Text:** Real-time audio capture and transcription using Apple's Speech framework..
* **Language Translation:** Translates transcribed text into target languages using Apple's on-device **Translation** framework.
* **On-Device Intelligence:** Uses Apple's **FoundationModels** framework to work with the on-device language model.
* **Native iOS Interface:** Built using Xcode (`iTranslate.xcodeproj`).

## Frameworks Used

* **Speech**: Captures and transcribes spoken audio into text in real time.
- **Translation:** Handles translating the transcribed text from the source language into the selected target language.
* **FoundationModels:** Provides access to Apple's on-device foundation language model, used for language-related processing in the app.

## Requirements

* iOS [26.0+]
* Xcode [Xcode Version, 26.0+]
* A device with Apple Intelligence available and enabled (required by the FoundationModels framework)

## Installation

1. Clone the repository locally:
   ```bash
   git clone git@github.com:ilanchezhiank/iTranslate.git
   ```
2. Open `iTranslate.xcodeproj` in Xcode.
3. Configure any required permissions (e.g., `NSMicrophoneUsageDescription` and `NSSpeechRecognitionUsageDescription` in `Info.plist`).
4. Build and run the project on a simulator or physical iOS device.
   * Note: FoundationModels availability depends on the device and its Apple Intelligence status.
   * Translation language models may need to be downloaded on first use.

## Usage

1. Launch the app and grant microphone and speech recognition permissions.
2. Select your source and target languages.
3. Tap the record button, speak clearly, and view the live transcription and translation.

## Recording

https://github.com/user-attachments/assets/5b07b036-41bd-4fe0-a59f-f193d02a8dea
