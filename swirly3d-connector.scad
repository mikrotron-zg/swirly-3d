/*
 * This file is part of swirly-3d project
 * (https://github.com/mikrotron-zg/swirly-3d)
 * developed by Mikrotron d.o.o. (https://mikrotron.hr).
 * It's a 3D printable version of Swirly Aluminum Mounting Grid PCB
 * developed by Adafruit (https://github.com/adafruit/Adafruit-Swirly-Grid-PCB).
 * This file contains plate connector model.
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

// Connector dimensions
connector_base_height = 2;

// Dimension overrides
base_hole_dia = 0.1*inch - tolerance;
base_slot_width = 0.1*inch - tolerance;
base_slot_length = 0.2*inch - tolerance;

connector();

module connector() {
    for (i=[0 : 90 : 90]) rotate(i) translate([0, base_slot_offset, 0]) connector_body();
    linear_extrude(connector_base_height) {
        radius = 1;
        translate([-base_slot_offset - 1, -1, 0]) 
            offset(radius) square([base_slot_width, 1.5*base_slot_length]);
        translate([-4, base_slot_offset - 1.15, 0]) 
            offset(radius) square([1.5*base_slot_length + 2.5, base_slot_width]);
    }
}

module connector_body() {
    connector_height = base_height;
    translate([0, 0, connector_base_height]) difference() {
        union() {
            linear_extrude(connector_height) slot_hull();
            translate([0, 0, connector_height]) linear_extrude(1) {
                translate([-base_slot_width/15, 0, 0]) slot_hull();
                translate([base_slot_width/15, 0, 0]) slot_hull();
            }
        }
        translate([base_slot_length/2, 0, connector_height*1.25]) 
            cube([0.8, base_slot_width + 1, connector_height + 1 + 2*ex], true);
    }
}
