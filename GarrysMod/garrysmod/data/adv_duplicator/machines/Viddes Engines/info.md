# Advanced Duplicator - Viddes engines

## Details

### Author

- Author: Vidar
- Aliases: [H-TeaM] ViddeSWE

### Publication Info

- Title: Viddes engines
- Date (dd-mm-yyyy): 20-04-2009
- Source: https://gmods.org/view/57126
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

> GModCollection Comment: The expressions were damaged on garrysmod.org. The ones below come from the dupes.

One 4 slapper engine + 3 gears transmission  
and one 2 cylinder engine + 3 gears transmission

### You need

- Adv Duplicator: http://garrysmod.org/downloads/?a=view&id=60129
- Weight: http://garrysmod.org/downloads/?a=view&id=19331
- Phx3: http://garrysmod.org/downloads/?a=view&id=66569
- Wiremod: I think you have it
- Smart Constraint: http://garrysmod.org/downloads/?a=view&id=22203

### Gears

- gear 1 = 1
- gear 2 = 2
- gear 3 = 3
- Speed up = +
- Speed down = -

### Wire I use

- Engine: Expression, Gyroscope, Adv. Input, Thrusters
- Gearbox: Weld Latch, Numpad Input

### Expression to 4 slapper engine

Inputs: `Adv Roll`  
Outputs: `T1 T2 T3 T4`

```
T1=(Roll > 0 & Roll <90 ? 1:0) * Adv
T2=(Roll > 90 & Roll <180 ? 1:0) * Adv
T3=(Roll > 180 & Roll <270 ? 1:0) * Adv
T4=(Roll > 270 & Roll <360 ? 1:0) * Adv
```

### Expression to 2 cylinder engine

Inputs: `Adv Roll`  
Outputs: `T1 T2`

```
T1=(Roll > 0 & Roll <180 ? 1:0) * Adv
T2=(Roll > 180 & Roll <360 ? 1:0) * Adv
```
