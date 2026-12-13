/*
 * This file is part of swirly-3d project
 * (https://github.com/mikrotron-zg/swirly-3d)
 * developed by Mikrotron d.o.o. (https://mikrotron.hr).
 * It's a 3D printable version of Swirly Aluminum Mounting Grid PCB
 * developed by Adafruit (https://github.com/adafruit/Adafruit-Swirly-Grid-PCB).
 * This file contains angled (vertical) mount add-on model.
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

// Dimensions
mount_angle = 60; // in degrees, set to 90 for vertical mount
mount_hole_dia = 3;
mount_slit_dia = 3;
mount_slit_length = 5;
mount_slit_offset = 3;
mount_thickness = 2.4;
mount_clearance = 2; // how much space to leave to the edge and inbetween elements

// Calculated values
mount_height = mount_hole_dia + mount_slit_dia + 3*mount_clearance;

// Control variables
create_mirrored = false; // set to true to generate the mirrored version

// Entry point
if (create_mirrored) {
    mirror([0, 1, 0]) angled_mount();
} else {
    angled_mount();
}

module angled_mount() {
    translate([0, 0, mount_height]) rotate([-90, 0, 0]) {
    mount_foot();
    translate([0, mount_height/2 - mount_clearance/2, 0]) mount_point();
    }
}

module mount_point() {
    rotate([0, -mount_angle, 0]) difference() {
        cube([mount_thickness + mount_hole_dia + 3*mount_clearance,
              mount_hole_dia + 2*mount_clearance, mount_thickness]);
        translate([mount_thickness + 2*mount_clearance + mount_hole_dia/2,
                   mount_hole_dia/2 + mount_clearance, -ex])
            cylinder(d = mount_hole_dia, h = mount_thickness + 2*ex);
    }
}

module mount_foot() {
    mount_foot_length = mount_slit_length + mount_slit_offset + 2*mount_clearance;
    difference() {
        cube([mount_foot_length, mount_height, mount_thickness]);
        translate([mount_slit_offset + mount_slit_dia/2 + mount_clearance, 
                   mount_slit_dia/2 + mount_clearance, -ex]) mount_slit();
    }
}

module mount_slit() {
    linear_extrude(mount_thickness + 2*ex) hull() {
        circle(d = mount_slit_dia);
        translate([mount_slit_length - mount_slit_dia, 0, 0]) circle(d = mount_slit_dia);
    }
}