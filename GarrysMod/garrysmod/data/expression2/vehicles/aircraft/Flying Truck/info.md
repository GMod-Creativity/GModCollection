# Expression 2 - Flying Truck

## Details

### Author

- Author: Bernie

### Publication Info

- Title: Flying Truck
- Date (dd-mm-yyyy): 25-01-2011
- Source: https://web.archive.org/web/20110128203718/http://www.wiremod.com:80/forum/finished-contraptions/24550-flying-truck.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: How to use it:
>
> - Put the chip on the container
> - Wire the front thruster to `ThrF`, the two at the back to `ThrL` and `ThrR`, the sideways one to `ThrY`, the booster to `ThrB` and the hydraulics to `Hyd`
> - `8` and `2`: forward and back
> - `4` and `6`: turn
> - `+` and `-`: up and down
>
> The dupe and the pictures of the author are lost. The page only says "3 Days Ago" for the date, so the date is counted back from the day that the page was archived.

Based on the concept of disequilibrium to make it moving like an unstable chopper fly, I proudly present you: the E2 "**Kenny's Truck**"!

The Truck will fly with only 3 Thrusters + 1 for Yaw + (1 for boost, not necessary but kewl ^^)

### Objects

- one container: cargocontainer01b.mdl weighted 5000
- a cabin "welded" with the axis tool, rotating along the X axis in front, weighted around 1000 (fine tune the weight of the cabin elements if the Truck is not well balanced after tuning the final expression)

### Wire

- 6 numpad entries: 2 4 6 8 + -
- 3 AfterBurner1.mdl thrusters, force multiplier 1, unidirectional, pushing down (0,0,-1)
- 1 Canister02a.mdl thruster, force multiplier 1, bidirectional, pushing horizontal (1,0,0)
- 1 Thruster.mdl thruster, force multiplier 1, unidirectional, pushing back and down (0,-1,-1)
- 2 Hydraulics welded between the cabin and container

The expression will be made that way:

### Hovering stabilisation

Objects: 3 one-way thrusters (one front and 2 for rear)

```plaintext
Ang=entity():angles()
Pitch=Ang:pitch()
Yaw=Ang:yaw()
Roll=Ang:roll()

Pos=entity():pos()
Z=Pos:z()
```

Thruster = Altitude power + Roll stab power + Pitch stab power (no roll stab necessary for front one)

**Altitude power**

One input for desired altitude "Elev" - the actual Z position of the Truck "Z", applied on the 3 thrusters

```plaintext
Elev = Elev + NumP - NumM
Alt = Elev - (coef*Z+coef*$Z)
```

**Angles stab power**

This is a classic delta stabilisation apart from the fact we have only one thruster for the front and 2 for the back

```plaintext
(coefficient*angle+coefficient*$angle)
```

So for Pitch I have stabilised the Truck by a bigger coef for the only one thruster in front

### Speed stabilisation

To make the truck not moving on the X,Y plane

```plaintext
Vel=entity():velL() #note the VelL function, L stands for local not world
SX=Vel:x()
SY=Vel:y()
SZ=Vel:z()

left power = coef*speedX+coef*$speedX + coef*speedY+coef*$speedY
right power = -(coef*speedX+coef*$speedX)+ coef*speedY+coef*$speedY
```

And again we have one front thruster for 2 for the rear, we will have to compensate with coef

```plaintext
front power = - (coef*speedY+coef*$speedY)
```

### Yaw stabilisation

To make the truck not turning around the Z axis

Objects: one horizontal 2 ways thruster

```plaintext
Avel=entity():angVel()
VYaw=Avel:yaw()

Yaw power = coef*VYaw+coef*$VYaw
```

### Adding numkey controls

Inputs: NumP NumM Num2 Num6 Num4 Num8, just adding them to the constants we already have

I just added a few conditions to make the stabilisations working or not when a key is pressed or not (if not, the truck will try to compensate the new thrust balance to keep the horizontal speed at zero. As I want the thing to move by disequilibrating it, I need to annihilate the X Y speed compensation when pressing keys)

### Extras

One rear booster at 45° to gain bigger Y speed (ThrB) and 2 Hydraulics making the cabin horizontal when the truck gains Pitch angle (Hyd)

### Notes

If you want to remove some zeros increase the thruster force multiplier... (personally I prefer controlling all the things inside the expression)

Well, the thing flies like a charm, it can fly with over 15K more weight charge

I didn't find the way to automate the checking of altitude/gravity (even getting Zloc or gravity()...). I don't get the point... maybe an elevation of the map itself, but I don't know how to get it...

The dupe is working fine on the flatgrass map, but Elev needs to be changed to like -40000 on a big city map :S (check the output of the thrusters when spawning, if you get enormous values decrease Elev, and enormous negative increase Elev)
