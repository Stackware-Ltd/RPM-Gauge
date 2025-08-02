#include <Arduino.h>

#define RXD2 16 // GPIO16 for RX
#define TXD2 17 // GPIO17 for TX

HardwareSerial SerialPort2(2);

int rpm = 0;
bool accelerating = true;

void setup() {
  Serial.begin(9600);
  SerialPort2.begin(9600, SERIAL_8N1, RXD2, TXD2);
}

void loop() {
  // Simulate real-life RPM change
  if (accelerating) {
    rpm += random(100, 300); // Increase gradually
    if (rpm >= 11000) {
      rpm = 11000;
      accelerating = false;
    }
  } else {
    rpm -= random(100, 300); // Decrease gradually
    if (rpm <= 0) {
      rpm = 0;
      accelerating = true;
    }
  }

  //Serial.print("Sending RPM: ");
  //Serial.println(rpm);

  SerialPort2.println(rpm); // Send RPM value to Serial2

  delay(50); // Delay to simulate time between RPM readings
}
