# Mechatronics I Final Project
(Please note the site is not final, and only the check-in will be done until the final submission where the whole site will be completed.)
## Project Description

Our original goal was to create a fan that cooled objects off when they are in certain range of an ultrasonic sensor. Our MVP was to have a fan turn on when they are within a certain range of an object, and our stretch goal was to have it on a servo and track an object or find the closest object to cool off. 

What we actually built was a motor/fan that would turn on when an object is within 15 cm of an object, along with a scanner that would lock on to an object when within 15 cm of the ultrasonic sensor. It works by sweeping the range of the servo motor, it keeps doing this until it finds and object to lock onto. Once locked on an object the motor will turn on and the servo will quickly sweep in a 15 degree range of motion, it will do this until the object isn't detected anymore.


## Check In 1

I did some research on a a commercial product from Dreo that does what I am trying to do. They use a millimeter wave sensor plus motion detectors to track objects in the room point a fan at them. The Dreo smart fan "has a millimeter-wave radar sensor built in that tracks where people are in a room, and “adjusts its airflow towards the individual,” says Joshua Gunn, vice president of Dreo." I am trying to achieve this but with an ultrasonic sensor, which differs in it's capabilities, the main one being that an ultrasonic sensor is less accurate and is a much lower frequency, which results in a much lower sampling rate. This can cause the tracking to "lag" behind the moving object. 

I did meet my goal of getting the ultrasonic sensor up and running and being able to use an LED to show that something is within range of it. Since I was able to complete this jumping to turning on a motor will be very easy. So by the next check in I can hopefully show progress on one of my stretch goals. I do not need pivot as my MVP is very achievable and doable.

Here are the photos and videos I have taken of my project's progress so far. 

(When the object is far away. LED OFF)

![](MECH_1.png)

(When the object is semi-close. LED OFF)

![](MECH_2.png)

(When the object is really close. LED ON)

![](MECH_3.png)

Video of the LED and the sensor.

<video controls width="100%">
  <source src="https://github.com/user-attachments/assets/df47cdf2-bc80-4ba3-9542-710a24b31a4f">
</video>

## Check In 2

I did not reach my goal of having everything done and starting with my stretch goals, this was due to having gotten food poisoning and then a very high fever directly afterwards. Due to both those illnesses little progress was made on the project…

## Code
Here is the code of both the radar system and the arduino.

# Arduino 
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


## Final Video

## SOURCES

https://time.com/collections/best-inventions-2025/7318409/dreo-turbopoly-fan-707s/
