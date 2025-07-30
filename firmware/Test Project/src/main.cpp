#include <Arduino.h>

#define RXD2 16 // Example: GPIO16 for RX
#define TXD2 17 // Example: GPIO17 for TX

HardwareSerial SerialPort2(2);

void setup() {
  Serial.begin(9600);
  SerialPort2.begin(9600, SERIAL_8N1, RXD2, TXD2);
}

void loop() {
    // int randomValue = random(3501);
    // String value = String(randomValue);

    if(SerialPort2.available()) {
      String data = SerialPort2.readStringUntil('\n');
      Serial.print("ACK:");
      Serial.println(data);
    }
    // Serial.println(value);
    // SerialPort2.println(value);
    // delay(1000);
}

