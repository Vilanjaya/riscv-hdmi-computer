# Programs

From simple to complex. Run one from the project folder with:

    pwsh tools/run.ps1 programs/01_hello.s -Port COM5

Add `-Play` for the programs that use keys. Running from source needs Python 3. The files
in `prebuilt/programs` do not.

| | Program | What it does | Keys | What it shows how to do |
|---|---|---|---|---|
| 1 | [Hello](01_hello.s) | Writes a message | | Text on the screen and over USB |
| 2 | [LEDs](02_leds.s) | Moves a light along the board | | Tables, timing, LEDs |
| 3 | [Colours](03_colours.s) | Shows every character and colour | | Loops, working out addresses |
| 4 | [Typewriter](04_typewriter.s) | Shows what you type | Any, Enter, Backspace | Keys, a cursor, scrolling |
| 5 | [Stopwatch](05_stopwatch.s) | Large digits | Space, R | The timer, drawing shapes from bits |
| 6 | [Calculator](06_calculator.s) | Works out sums such as `12*34+5` | Digits, `+ - * /`, Enter | Reading text, multiplying and dividing |
| 7 | [Bounce](07_bounce.s) | A ball that changes colour | | Animation |
| 8 | [Primes](08_primes.s) | Finds prime numbers for ever | | A longer calculation with a live display |
| 9 | [Mandelbrot](09_mandelbrot.s) | Draws the fractal | Any: new colours | Fractions without a floating point unit |
| 10 | [Game of Life](10_life.s) | Conway's cells, with a glider gun | Space, N, R, G | Two dimensional data |
| 11 | [Snake](11_snake.s) | The classic game | Arrows or W A S D | A complete game: random numbers, speed, scores |

The calculator works from left to right, so `1+2*3` is 9. Primes start again after 999,999.

## Writing your own

Copy `01_hello.s`, change it and run it. The board does not need to be rebuilt.

    .include "hardware.s"          # addresses of the devices, at the top

    start:
        li   a2, 0x0F00            # white on black
        call clear_screen
        li   a0, SCREEN + 5 * ROW + 4 * 10     # row 5, column 10
        la   a1, message
        call put_string
    stop:
        j    stop

    message: .asciz "My first program"

    .include "lib.s"               # ready made routines, at the end

- `hardware.s` explains the devices and the colours.
- `lib.s` has routines for text, numbers, keys, waiting, multiplying and dividing.
  They may change any `t` or `a` register, so keep your own values in `s` registers.
- If a routine calls another routine, save `ra` first. To use the stack, begin with
  `li sp, 0x8000`.
- See the screen without a board: `python tools/preview.py my_program.s picture.png`
- The processor stops at a mistake such as an unknown instruction, and LED 5 lights.
  Just load another program.
