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

## Circuit Diagram

![](mech_4.png)

## System Diagram

![](MECH_5.png)

## Code
Here is the code of both the radar system and the arduino.

- [Arduino Code](Arduino_Code.txt)
- [Radar Code (Processing 4)](Radar_Code.txt)

## Final Video

<iframe width="560" height="315" src="https://www.youtube.com/embed/ssDoaV2ijIs" frameborder="0" allowfullscreen></iframe>

## Reflection and Future Improvements

### What Went Well 
Overall I was able to get my MVP done in a timely manner and I was also even able to get my stretch goals done. While it's not perfect it actually works which is a lot more that I though I could do, plus I found the radar code to go along with the servo tracking to provide a nice visual of the servo actually sweeping and then locking onto an object.

### What I Learnt 
I learnt a lot about how sensors and actuators work together to form one product. Such as the ultrasonic sensor controlling when the motor/LED will turn on, or how the servo and ultrasonic sensor work together to sweep then lock onto objects. While a bulk of the tracking and locking code was found online, I had to modify much of it to work with a motor and h-bridge, and I modified some of the radar code to provide a few visual improvements.

### What Was Difficult
Firstly I got really sick with a very high fever in the middle of doing this project so I wasn't really able to keep the schedule I set myself at the start of doing this, however I was still able to complete everything I wanted to complete. Secondly, while the project does work as intended, it is quick finicky and the mounting of the ultrasonic sensor and motor to the servo is very fragile. The motor also only sweeps and then locks onto a stationary target rather than track and actively moving one as that was too complex for the amount of time I had and the parts I had on hand. 

### Improvements
The first improvement would be for better mounting of the parts onto the servo motor as they are very fragile and would fall apart quite often during testing. The second improvement would be to use two ultrasonic sensors to have a wider range of tracking, along with helping making it more reliably lock onto objects. Thirdly I would switch out ultrasonic sensors for something like a Lidar or an infrared sensor as they are much more accurate. 


## SOURCES/DOWNLOADS

https://time.com/collections/best-inventions-2025/7318409/dreo-turbopoly-fan-707s/

- [Raw PDF)](MECH_PDF)
- [Arduino File](mech_final.ino)
- [Processing File (Radar GUI)](Mech_Final_Radar.pde)
