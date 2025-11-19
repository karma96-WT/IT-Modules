#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>

#define SCREEN_WIDTH 128
#define SCREEN_HEIGHT 64
#define OLED_ADDR 0x3C  // The I2C address for the OLED

Adafruit_SSD1306 display(SCREEN_WIDTH, SCREEN_HEIGHT, &Wire, -1);

int tempsensor = 0;

void setup() {
  pinMode(A0, INPUT);
  Serial.begin(9600);
  pinMode(6, OUTPUT);
  pinMode(8, OUTPUT);
  
  // Initialize OLED display
  if (!display.begin(SSD1306_SWITCHCAPVCC, OLED_ADDR)) {
    Serial.println(F("SSD1306 allocation failed"));
    while (true);
  }

  display.clearDisplay();
  display.setTextSize(1);  // Set text size
  display.setTextColor(SSD1306_WHITE);
  display.setCursor(0, 0);  // Set the cursor to top-left of screen
  display.print("Temperature Monitor");
  display.display();  // Update OLED screen with initial message
}

void loop() {
  tempsensor = map(((analogRead(A0) - 20) + 3.04), 0, 1023, -20, 120);
  Serial.println(tempsensor);
  
  // Turn on LED if temperature is above 35°C
  if (tempsensor > 35) {
    digitalWrite(6, HIGH);
  } else {
    digitalWrite(6, LOW);
  }

  // Play tone if temperature is below 25°C
  if (tempsensor < 25) {
    tone(8, 523, 100);  // Play tone (C5 = 523 Hz)
  } else {
    digitalWrite(8, LOW);
  }

  // Clear the previous display and show the new temperature
  display.clearDisplay();
  display.setCursor(0, 0);  // Reset cursor to top
  display.print("Temperature Monitor");
  
  display.setCursor(0, 20);  // Set cursor to second row
  display.print("Temp: ");
  display.print(tempsensor);
  display.print(" C");

  display.display();  // Update OLED display

  delay(1000);  // Delay to allow the display to update
}