import processing.serial.*; 
Serial myPort; 
String data = "";
int iAngle, iDistance;
int motorState = 0;

// Console readout timer
int lastPrintTime = 0;
int printInterval = 150;

// List to store detections with a time-based decay
ArrayList<ObjectDetection> detections = new ArrayList<ObjectDetection>();

void setup() {
  size(1280, 720); 
  smooth();
  try {
    // Ensure "COM7" matches your Arduino port
    myPort = new Serial(this, "COM7", 9600); 
    myPort.bufferUntil('.'); 
  } catch (Exception e) {
    println("Serial Error: Could not find COM7.");
  }
}

void draw() {
  noStroke();
  fill(0, 30); // Trail effect for the background
  rect(0, 0, width, height * 0.9); 
  
  drawRadar(); 
  drawLine();
  drawPersistentObjects(); 
  drawText();
}

void serialEvent(Serial myPort) { 
  try {
    data = myPort.readStringUntil('.');
    if (data != null && data.length() > 1) { 
      data = data.substring(0, data.length() - 1);
      String[] parts = split(data, ',');
      
      if (parts.length >= 2) {
        iAngle = int(trim(parts[0]));
        iDistance = int(trim(parts[1]));
        if (parts.length >= 3) {
          motorState = int(trim(parts[2]));
        }
        
        // Print direct distance readout to Processing's console
        if (millis() - lastPrintTime >= printInterval) {
          lastPrintTime = millis();
          String distText = (iDistance > 1 && iDistance < 400) ? (iDistance + " cm") : "Out of range";
          String motorText = (motorState == 1) ? " [MOTOR ON]" : "";
          println("Angle: " + iAngle + "° | Distance: " + distText + motorText);
        }

        // Max detection range: 50 cm
        if (iDistance < 50 && iDistance > 1) {
          detections.add(new ObjectDetection(iAngle, iDistance));
        }
      }
    }
  } catch (Exception e) {
    println("Parsing Error: " + e.getMessage());
  }
}

void drawPersistentObjects() {
  pushMatrix();
  translate(width/2, height * 0.85); 
  strokeWeight(10);
  
  for (int i = detections.size() - 1; i >= 0; i--) {
    ObjectDetection d = detections.get(i);
    
    // DECAY LOGIC: Fades over time
    d.life -= 1.5; 

    if (d.life <= 0) {
      detections.remove(i);
    } else {
      stroke(255, 10, 10, d.life); 
      float pixDist = d.distance * ((height * 0.375) / 50.0);
      
      line(pixDist * cos(radians(d.angle)), -pixDist * sin(radians(d.angle)), 
           (height * 0.375) * cos(radians(d.angle)), -(height * 0.375) * sin(radians(d.angle)));
    }
  }
  popMatrix();
}

void drawRadar() {
  pushMatrix();
  translate(width/2, height * 0.85); 
  noFill();
  strokeWeight(2);
  stroke(98, 245, 31);
  float radarMax = height * 0.75; 
  for (float i = 0.25; i <= 1.0; i += 0.25) {
    arc(0, 0, radarMax * i, radarMax * i, PI, TWO_PI);
  }
  
  // Angle lines
  for (int a = 30; a <= 150; a += 30) {
    line(0, 0, (-radarMax/2) * cos(radians(a)), (-radarMax/2) * sin(radians(a)));
  }
  popMatrix();
}

void drawLine() {
  pushMatrix();
  strokeWeight(6);
  stroke(30, 250, 60);
  translate(width/2, height * 0.85); 
  line(0, 0, (height * 0.375) * cos(radians(iAngle)), -(height * 0.375) * sin(radians(iAngle))); 
  popMatrix();
}

void drawText() { 
  pushMatrix();
  fill(0); 
  noStroke();
  rect(0, height * 0.88, width, height);
  
  fill(98, 245, 31); 
  textSize(28);
  text("Radar System (50cm)", width * 0.04, height * 0.95); 
  text("Angle: " + iAngle + "°", width * 0.34, height * 0.95);
  text("Distance: " + ((iDistance > 1 && iDistance < 50) ? iDistance + " cm" : "Out of Range"), width * 0.52, height * 0.95);
  
  if (motorState == 1) {
    fill(255, 50, 50);
    text("[MOTOR ON]", width * 0.82, height * 0.95);
  }
  popMatrix(); 
}

class ObjectDetection {
  int angle, distance;
  float life;
  ObjectDetection(int a, int d) {
    angle = a;
    distance = d;
    life = 148.0; 
  }
}
