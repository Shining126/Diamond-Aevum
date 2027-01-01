/// Who reads the receipts. The names are saved in the preferences.
enum ReceiptScanEngine {
  ocr,
  gemini,
  claude,
  chatgpt,

  /// A model run by the user, reached through its OpenAI-compatible API.
  local,
}
