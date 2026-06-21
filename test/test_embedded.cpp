#include <Arduino.h>
#include <unity.h>

void test_runtime_is_alive() {
  TEST_ASSERT_GREATER_OR_EQUAL_UINT32(0, millis());
}

void setup() {
  delay(2000);
  UNITY_BEGIN();
  RUN_TEST(test_runtime_is_alive);
  UNITY_END();
}

void loop() {
}
