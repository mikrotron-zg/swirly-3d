/*
 * This file is part of swirly-3d project
 * (https://github.com/mikrotron-zg/swirly-3d)
 * developed by Mikrotron d.o.o. (http://mikrotron.hr).
 * It's a 3D printable version of Swirly Aluminum Mounting Grid PCB
 * developed by Adafruit (https://github.com/adafruit/Adafruit-Swirly-Grid-PCB).
 * This file contains swirly board generation logic.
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

// Features
ROUNDED_CORNERS = true; // set to true to avoid corner warping
BUMPER_FEET = true; // keeps the board a little bit above the table top

// Board dimensions in base units
board_x = 5;
board_y = 5;

board();

module board() {
    linear_extrude(base_height) difference(){
        for(x = [0 : 1 : board_x-1]) {
            for(y = [0 : 1 : board_y - 1]) {
                translate([x*base_width, y*base_width, 0]) base();
            }
        }
        if (ROUNDED_CORNERS) rounded_corners();
    }
    if (BUMPER_FEET) bumper_feet();
}

module rounded_corners() {
    start_point = [-base_width/2, -base_width/2, 0];
    translate(start_point) {
        rounded_corner();
        translate([board_x*base_width, 0, 0]) rotate(90) rounded_corner();
        translate([board_x*base_width, board_y*base_width, 0]) rotate(180) rounded_corner();
        translate([0, board_y*base_width, 0]) rotate(-90) rounded_corner();
    }
}

module bumper_feet(feet_height = 2.5) {
    feet_offset = [0.19*inch, 0.22*inch];
    translate([-base_width/2 + feet_offset[0],
               -base_width/2 + feet_offset[1], 
                base_height]) foot(feet_height);
    translate([(board_x - 0.5)*base_width - feet_offset[1],
               -base_width/2 + feet_offset[0], 
                base_height]) foot(feet_height);
    translate([(board_x - 0.5)*base_width - feet_offset[0],
               (board_y - 0.5)*base_width - feet_offset[1], 
                base_height]) foot(feet_height);
    translate([-base_width/2 + feet_offset[1],
                (board_y - 0.5)*base_width - feet_offset[0], 
                base_height]) foot(feet_height);
}

module foot(foot_height) {
    cylinder(d = 3, h = foot_height);
}