# Expression 2 - Predator Drone Project

## Details

### Author

- Author: Chrono101

### Publication Info

- Title: Predator Drone Project
- Date (dd-mm-yyyy): 12-08-2009
- Source: https://web.archive.org/web/20120202004552/http://www.wiremod.com:80/forum/finished-contraptions/13187-predator-drone-project.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

A Product of ChronoShift Industries Background Information:  
The Predator Mk.II Drone is latest UAV from ChronoShift Industries. The Predator is the culmination of several years of research into Anti-Gravity Technology, Plasma Thrusters, Adaptable Hunter-Killer AI, and Advanced Modular Weapon Systems (AMWS).  
The Predator is an aerial-class attack drone. It can perform aerial attack, point defense, and hunter-seeker sweeps completely autonomously. Using the advanced Anti-Gravity Stabilization System, the drone can find and maintain any desired altitude easily and quickly. It can also maintain proper attitude and keep it self level at all times, ready to fire on a moment's notice. Once a proper attack altitude has been reached, the drone quickly aligns itself with its target and begins pursuit. It keeps a steady distance to the target, which varies depending on what weapons PODS (Portable Ordinance Delivery System) are used. Construction  
The overall design of the Drone involves several plates and an armoured Hull, with two stubs near the rear that house the PODS connections. It stays airborne thanks to 5 hoverballs and 3 GPS receivers. The GPS receivers, being in separate corners of the bot, help keep it level (since each hoverball group is controlled by its nearby GPS reciever). There are no fussy Rangers, nor is there any math involved in trying to calculate the height of a certain map.  
Six thrusters (2 on the sides and 1 in the front in back) help the drone position itself and chase targets. It can move all directions, turn, and strafe.  
The wing stubs will soon have ports for connecting the Weapons PODS to, which will use a standardized protocol, allowing for a myriad of weapons to be used.  
The entire drone will be controlled by a set of 6 E2 chips (the current prototype uses 3), with each chip dedicated to a certain function of the bot. This provides some redundancy and removes a single point of failure for the bot. Coding:  
The entire bot runs by itself, as in it generally receives no input from a human operator (although it can be over-ridden by a ground controller). On boot-up, the drone hovers about 25 feet from the ground, waiting for orders. Once you press a key to tell it to go into attack mode, the drone heads for its attack altitude, and once there chases down the target to destroy. Once the target is gone, the drone can either hover at-altitude, waiting for hostiles, or it can return to standby, waiting for orders from the operator. Predator Drone Field Test 1 Video Predator Drone: Field Test 1  
Eventually the drone will have advanced Threat Detection and Target Acquisition Features. It will be able to differentiate between friends and foes, and will be able to prioritize certain targetsover your average NPC.  
Here's the code I've got so far for the three E2 chips (Propulsion, Targeting, and Control), feel free to critique it. I'm sure I'm going to need to optimize it later. Control E2:

File: `P-D Drone Control System (v.1).txt`

Targeting E2:

File: `P-D Drone Targeting Subsystem (v.1).txt`

Propulsion E2:

File: `P-D Drone Propulsion Subsystem (v.3).txt`
