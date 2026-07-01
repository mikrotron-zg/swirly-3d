/*
 * This file is part of swirly-3d project
 * (https://github.com/mikrotron-zg/swirly-3d)
 * developed by Mikrotron d.o.o. (https://mikrotron.hr).
 * It's a 3D printable version of Swirly Aluminum Mounting Grid PCB
 * developed by Adafruit (https://github.com/adafruit/Adafruit-Swirly-Grid-PCB).
 * This file contains standoff model.
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version. See the LICENSE file at the 
 * top-level directory of this distribution for details 
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

// Includes
include <swirly3d-base.scad>;

// Dimensions in mm - change as needed
height = 2;
inner_diameter = 2.7; // should be 0.2 mm bigger than screw diameter, e.g. 2.2 for M2 screw
wall_thickkness = 1; // should be at least 1 mm
fn = 120; // setting this value to 6 will produce hexagonal standoffs, set to 120 for cylinders

// Array settings
num_x = 5; // number of standoffs in x direction
num_y = 5; // number of standoffs in y direction

// Custom brim settings
xy_offset = 5; // offset (spacing) between standoffs
brim_thickness = 0.2; // should be the same as the first layer thickness setting in your slicer

standoffs();

module standoffs() {
    draw_brim();
    xy_step = xy_offset + inner_diameter + 2*wall_thickkness;
    translate([xy_step/2, xy_step/2, brim_thickness]) {
        for(x = [0 : num_x - 1]) {
            translate([x*xy_step, 0, 0]) {
                for(y = [0 : num_y -1]) translate([0, y*xy_step, 0]) single_standoff();
            }
        }
    }
}

module single_standoff() {
    difference() {
        cylinder(h = height, d =  inner_diameter + 2*wall_thickkness, $fn = fn);
        translate(zex()) cylinder(h = height + 2*ex, d = inner_diameter);
    }
}

module draw_brim() {
    radius = inner_diameter/2 + wall_thickkness;
    translate([radius, radius, 0])
        linear_extrude(brim_thickness) {
            offset(radius)
                square([num_x*(xy_offset + inner_diameter + 2*wall_thickkness) - 2*radius,
                        num_y*(xy_offset + inner_diameter + 2*wall_thickkness) - 2*radius]);
        }
}