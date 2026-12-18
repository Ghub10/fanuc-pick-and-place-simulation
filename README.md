# FANUC Pick-and-Place Robot Cell – Interactive Simulation

> Interactive simulation · built with AI as a study project

A FANUC teach pendant (TP) program that picks blocks from an infeed table and stacks six of them on a pallet, three across and two high. It uses one taught place position and calculated offsets. The simulation runs the program line by line, so you can watch the robot and the pendant cursor move together.

![Pick-and-place simulation](thumbnail.jpg)

**Try it live:** [www.sirnetz.com/projects/fanuc-pick-place](https://www.sirnetz.com/projects/fanuc-pick-place/)  
**Demo video:** [pick-place-demo.mp4](pick-place-demo.mp4)

## Run it

Open `index.html` in any browser. No install, no build step.

- **Cycle start / Hold / Step one line / Reset** work like the pendant controls
- **10% / 50% / 100%** sets the speed override
- **Remove the WAIT after the gripper closes** shows the most common pick-and-place bug: the part slips out, and the count still goes up

## How it works

| Piece | What it does |
|---|---|
| User frame 1 | Taught on the table (3-point method), so positions follow the table |
| Tool frame 1 | Taught on the gripper (6-point method), so the TCP sits between the fingers |
| `R[1:Count]` | Counts parts, ends the loop at 6 |
| `CALC_OFFSET` | Turns the count into a column (`MOD 3`) and a layer (`DIV 3`) and writes them to `PR[2]` |
| `Offset,PR[2]` | Shifts the one taught place point to each of the 6 pallet spots |
| `WAIT .50(sec)` | Lets the gripper close before the robot lifts |

### I/O

| Signal | Name | Device |
|---|---|---|
| `RO[1]` | Gripper | Air solenoid, ON closes the fingers |
| `DI[101]` | Part present | Photo-eye on the infeed table |
| `UI[1]` | *IMSTP | Cell E-stop chain |

## Files

| File | What it is |
|---|---|
| `index.html` | The interactive simulation and write-up (one self-contained file) |
| `PICK_PLACE.LS` | Main TP program in FANUC text format |
| `CALC_OFFSET.LS` | Sub-program that sets the pallet offset |
| `fanuc-tp-program.pdf` | One-page program sheet with a comment on every line |
| `pick-place-demo.mp4` | 45-second demo, recorded from the simulation |
| `thumbnail.jpg`, `video-poster.jpg`, `tp-program-print.png` | Images used by the page and this README |

The `.LS` files are study listings in FANUC's text format. Their positions come from the simulation, and they have not been loaded on a real controller.

## Safety practices for this cell

- Teach points in T1 mode (250 mm/s limit) with the deadman switch held
- Run the first cycles at 10% override with the cell gate closed
- Test the E-stop and the gate switch before each session

## Next

Teach and run a pick-and-place program on a real FANUC robot in the Robotics and Automation Technology program at Davis Technical College. After that: a gripper sensor to confirm the part is held, and a PLC handshake that tells the robot when to start.

---

**Modeled on:** FANUC LR Mate 200iD · R-30iB Mate Plus  
**Built with:** HTML, CSS, JavaScript + AI  
**Author:** Alejandro Abonnanzieri
