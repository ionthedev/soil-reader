#include <Arduino.h>

namespace {
constexpr unsigned long kBlinkIntervalMs = 500;

#if defined(LED_BUILTIN)
constexpr int kStatusLed = LED_BUILTIN;
#else
constexpr int kStatusLed = 2;
#endif
}  // namespace

void setup() {
  pinMode(kStatusLed, OUTPUT);
  Serial.begin(115200);

  while (!Serial && millis() < 2000) {
  }

#if defined(TARGET_ESP32)
  Serial.println("PlatformIO ESP32 template");
#elif defined(TARGET_STM32)
  Serial.println("PlatformIO STM32 template");
#else
  Serial.println("PlatformIO embedded template");
#endif
}

void loop() {
  static bool enabled = false;
  enabled = !enabled;

  digitalWrite(kStatusLed, enabled ? HIGH : LOW);
  Serial.println(enabled ? "led:on" : "led:off");
  delay(kBlinkIntervalMs);
}
