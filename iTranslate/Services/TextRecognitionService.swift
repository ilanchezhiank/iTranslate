//
//  TextRecognitionService.swift
//  iTranslate
//
//  Created by Ilanchezhian Kuppusamy on 14/12/26.
//


import Vision

nonisolated protocol TextRecognizing {
    func recognizeText(in imageData: Data) async throws -> String
}

/// On-device OCR using Vision's Swift-native RecognizeTextRequest.
nonisolated struct TextRecognitionService: TextRecognizing {
    func recognizeText(in imageData: Data) async throws -> String {
        var request = RecognizeTextRequest()
        request.recognitionLevel = .accurate
        request.usesLanguageCorrection = true
        request.automaticallyDetectsLanguage = true

        let observations = try await request.perform(on: imageData)
        return observations
            .compactMap { $0.topCandidates(1).first?.string }
            .joined(separator: "\n")
    }
}
