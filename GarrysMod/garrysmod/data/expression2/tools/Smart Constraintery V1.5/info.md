# Expression 2 - [E2] Smart Constraintery V1.5

## Details

### Author

- Author: Ludsoe

### Publication Info

- Title: [E2] Smart Constraintery V1.5
- Date (dd-mm-yyyy): 05-09-2013
- Source: https://web.archive.org/web/20150304043609/http://www.wiremod.com:80/forum/finished-contraptions/32195-e2-smart-constraintery-v1-5-a.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: It removes the old constraints first, and then welds, nocollides and parents the props.

As a builder, I've run into problems where contraptions just don't want to work unless you spam constraints all over the thing. As an administrator, I've watched people's contraptions melt down from a missing nocollide/no parenting. And as a server owner I've had people's contraptions spaz out ruining it for other people connected.

So I designed an expression 2 that will hopefully fix some of these problems. ("At Least for me and other Space Builders.")

As a quick note, this e2 was designed on a SpaceBuild server, for contraptions that don't include moving parts. That said it won't magically make any contraption work. But it should help if you're having wobble/spaz problems.

### Requires

- PropCore enabled.
- Constraint Core (Or anything with `E:weldto(E,N)`)

### Usage

To use this e2 you place it on your decided parent. (That has all the other props constrained to it.)

It should color your parent green, and all the connected props red as it constrains them. When it's done your contraption should be its starter color. You can also change the interval to run the chip faster, but I don't recommend it. As it can cause some server lag.
