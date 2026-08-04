/*
 * This file is part of swirly-3d project
 * (https://github.com/mikrotron-zg/swirly-3d)
 * developed by Mikrotron d.o.o. (http://mikrotron.hr).
 * It's a 3D printable version of Swirly Aluminum Mounting Grid PCB
 * developed by Adafruit (https://github.com/adafruit/Adafruit-Swirly-Grid-PCB).
 * This file contains basic building blocks.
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

// Constants
inch = 25.4;
tolerance = 0.1; // adjust if needed
$fn = 50;
ex = 0.001; // need this for preview of holes

// Dimensions
base_width = 0.6*inch;
base_height = 2.4;
base_hole_dia = 0.1*inch + tolerance;
base_slot_length = 0.2*inch + tolerance;
base_slot_width = 0.1*inch + tolerance;
base_slot_offset = 0.2*inch + tolerance;

// Uncomment to draw the base:
//base();
//rounded_corner();

module base() {
    difference() {
        square(base_width, true);
        circle(d = base_hole_dia);
        for (i=[0 : 90 : 270]) rotate(i) translate([0, base_slot_offset, 0]) slot_hull();
    }
}

module slot_hull (dia = base_hole_dia) {
    hull() {
        circle(d = dia);
        translate([base_slot_length, 0, 0]) circle(d = dia);
    }
}

// Common modules and functions

// Rounded corner (chamfer) negative part
module rounded_corner(corner_radius = 1) {
    radius = corner_radius;
    difference() {
        square(radius);
        translate([radius, radius, 0]) circle(radius);
    }
}

// Move to -ex on z axis
function zex() = [0, 0, -ex];