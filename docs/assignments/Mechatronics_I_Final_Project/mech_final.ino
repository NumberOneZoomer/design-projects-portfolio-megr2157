#include <Servo.h>

const int trigPin = 10;
const int echoPin = 11;

// H-Bridge Motor Pins
const int enA = 5;  
const int in1 = 7;  
const int in2 = 8;  

Servo myServo;

float servoPos = 15.0;
float searchStep = 1.25;   // slower search
float trackStep  = 2.5;    // fast tracking
float sweepDir = searchStep;

long duration;
int distance;

int target = 15;
int tolerance = 2;
int triggerDistance = 15;  
int motorSpeed = 200;      
bool motorActive = false;

bool locked = false;

int centerAngle;
int minAngle;
int maxAngle;

int detectCount = 0;
int lostCount = 0;

void setup() {
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);

  pinMode(enA, OUTPUT);
  pinMode(in1, OUTPUT);
  pinMode(in2, OUTPUT);
  motorOff();

  Serial.begin(9600);

  myServo.attach(12);
  myServo.write((int)servoPos);
}

void loop() {
  distance = getDistance();

  // ---------- MOTOR CONTROL ----------
  if (distance > 0 && distance <= triggerDistance) {
    motorOn(motorSpeed);
    motorActive = true;
  } else {
    motorOff();
    motorActive = false;
  }

  // ---------- PROCESSING SERIAL OUTPUT ----------
  Serial.print((int)servoPos);
  Serial.print(",");
  Serial.print(distance);
  Serial.print(",");
  Serial.print(motorActive ? 1 : 0);
  Serial.print(".");

  // ---------- SEARCH MODE ----------
  if (!locked) {
    servoPos += sweepDir;

    if (servoPos >= 165 || servoPos <= 15) {
      sweepDir *= -1;
    }

    if (distance >= target - tolerance && distance <= target + tolerance) {
      detectCount++;
    } else {
      detectCount = 0;
    }

    if (detectCount > 3) {
      locked = true;
      centerAngle = (int)servoPos;
      minAngle = constrain(centerAngle - 15, 15, 165);
      maxAngle = constrain(centerAngle + 15, 15, 165);
      sweepDir = trackStep;
    }
  }
  // ---------- TRACKING MODE ----------
  else {
    servoPos += sweepDir;

    if (servoPos >= maxAngle || servoPos <= minAngle) {
      sweepDir *= -1;
    }

    if (distance >= target - tolerance && distance <= target + tolerance) {
      lostCount = 0;
    } else {
      lostCount++;
    }

    if (lostCount > 10) {
      locked = false;
      detectCount = 0;
      sweepDir = searchStep;
    }
  }

  servoPos = constrain(servoPos, 15, 165);
  myServo.write((int)servoPos);

  delay(10);
}

void motorOn(int speed) {
  digitalWrite(in1, HIGH);
  digitalWrite(in2, LOW);
  analogWrite(enA, speed);
}

void motorOff() {
  digitalWrite(in1, LOW);
  digitalWrite(in2, LOW);
  analogWrite(enA, 0);
}

int getDistance() {
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);

  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);

  duration = pulseIn(echoPin, HIGH, 30000);

  if (duration == 0) return 400;

  return duration * 0.034 / 2;
}