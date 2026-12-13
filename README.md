# Swirly3D

A 3D printable version of Adafruit's [Swirly Aluminum Mounting Grid](https://www.adafruit.com/product/5774) design with some upgrades and add-ons.

![swirly-3d boards](img/s01.jpg)

## Introduction

If you've worked on some DIY electronics project, sooner or later you've ended up with a mess on your desk. [Adafruit](https://www.adafruit.com/) made a simple design called Swirly that solves this problem. Up to a point, that is. There are only a few board dimensions available, the board material is conductive (which can be a bit of a problem in electronics ;-) ) and there are no distancers or bumpers in the design itself. And no add-ons really. So we decided to make our own version of the board with these main goals:

* make it customizable (3D printable)
* make it as simple as it can be
* make it expandable
* make it open source
* just make it :-)

## Models

First of all, the tool of choice for modelling was [OpenSCAD](https://github.com/openscad/openscad) - it's just simple text files describing the geometry, it's open source, it's mathematical, it's more like coding than modelling, Git likes it, we like it and even LLM's like it (we're looking at you, the lazy one!).

![swirly-3d board model](img/swirly3d-board-render.png)

The file system is quite easy: __swirly3d-base.scad__ is a base file, it defines the basic constants, dimensions, modules and functions shared across all the other model files. If you're creating your own add-on, you'll need to include this one to stay compatible. The other important file is __swirly3d-board.scad__, this one generates the board model itself, you can define the dimensions and additional board features here, and that's the one you'll end up 3D printing.

__standoffs.scad__ is another important file, as you need to leave some space between the PCB and the Swirly board. Which leads us to:

## Dimensions

Believe it or not, there was some thought put into this too. Of course, we preserved the original Swirly board basic square dimensions (1" x 1"), hence the definiton of __inch (25.4 mm)__ in the base file. Overall board dimensions can be calculated from the single 1 x 1 square - 5 x 7 board is 127.0 x 177.8 mm. It works the other way too, if you need 100 x 150 mm board, it's roughly 4 x 6 squares board.

Now, the thickness of the board itself came easily: most PCB boards are 1.6 mm thick, so making the Swirly board 2.4 mm thick not only adds to 4 mm total, but it plays well with the 3D printing process - default layer height is __0.2 mm__ (12 layers), for faster prints you can choose __0.3 mm__ (8 layers), and to be super fast, __0.4 mm__ is an option too (6 layers).

Back to that 4 mm total, if you add a 4 mm standoff (which should be enough for most boards), and count in the ~2 mm nut thickness, you get to 10 mm bolt length, which is very common and easy to obtain. Speaking of bolts, Swirly has 0.1 inch diameter slits and holes, which works best with __M2.5__ bolts, also the most common mounting holes for PCBs. __M2__ and __M3__ will work too, you can even thread M3 bolts directly into the Swirly board with no need for nuts.

## Add-ons

Using the basic model files, you can easily create add-ons you need for your project. We started with these:

* __swirly3d-connector__ - lets you connect two or more boards together
* __angled-mount__ - lets you mount components vertically or at an angle (great for displays and cameras)

Feel free to add your own and share it with the community!

## 3D Print

Just a few general tips:

* boards are best printed in __PLA or PLA+__, it makes them more rigid
* __go slow with the first layer__ and make sure it sticks, this is very important for the successfull print of this kind of geometry
* __board connectors__ are best printed in __PETG, ABS or ASA__ - PLA will break
* standoffs are modelled as an __array with brim__ as it's the best way to print and store them - you basically get a blister of standoffs from which you can just break them free when you need them, using just your fingers

Any 3D printer will do the job, even the big __10 x 10__ board fits on _Prusa Mini_ or _BambuLab A1 Mini_ buildplate.

## Examples

So, here are some examples to give you the general idea:

* simple project
![example #1](img/s02.jpg)

* using board connectors
![example #2](img/s03.jpg)

* swirly on the wheels!
![example #3](img/s04.jpg)

* zip ties are an option too!
![example #4](img/s05.jpg)

* use angled mount to go 3D!
![example #5](img/s06.jpg)

## License

This project is licensed under GPL 3, please see the LICENSE file for details. A big thanks to [Adafruit](https://www.adafruit.com/) for permission to publish this project.
