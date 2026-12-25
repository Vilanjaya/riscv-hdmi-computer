# Addresses of the devices. Put this at the top of a program with:
#   .include "hardware.s"

.equ UART,    0x10000000      # write: send a byte to the PC, read: 1 if busy
.equ KEYS,    0x10000004      # read: a byte from the PC + 256, or 0 if none
.equ LEDS,    0x20000000      # write: the three LEDs, one bit each
.equ SCREEN,  0x30000000      # write: 80 x 30 cells, one word each
.equ TOP_ROW, 0x40000000      # write: which row is shown at the top
.equ TIMER,   0x50000000      # read: milliseconds since the program started

.equ ROW,     4 * 80          # from one row to the next

# A cell is: background * 0x1000 + text colour * 0x100 + character.
# Adding 128 to the character swaps the two colours.
#
#   0 black  1 navy   2 green  3 teal   4 dark red  5 purple  6 brown   7 grey
#   8 dark   9 blue  10 lime  11 cyan  12 red      13 pink   14 yellow 15 white
