
# Forest Fire Simulation Using Cellular Automata

## Project Description

This project demonstrates how forest fires spread using a simple Cellular Automata model developed in MATLAB.

The forest is represented by a 50 × 50 grid. Each cell represents a tree that can be healthy, burning, or burnt.

## Objectives

- Create a forest grid in MATLAB.
- Simulate the spread of fire.
- Display the forest fire animation.
- Analyse changes in tree states.

## Technologies Used

- MATLAB
- GitHub

## Cell States

| Value | State | Colour |
|---|---|---|
| 0 | Healthy | Green |
| 1 | Burning | Red |
| 2 | Burnt | Dark grey |

## How the Simulation Works

1. A forest grid is created.
2. A fire starts at the centre.
3. Fire spreads to healthy neighbouring trees.
4. Burning trees become burnt.
5. The simulation displays the changes over time.
6. A graph shows the number of trees in each state.

## Project Files

- forest_fire_simulation.m - Main MATLAB simulation.
- Results - Simulation graphs and screenshots.
- Report - Project report.

## Limitations

- Wind is not included.
- Rainfall and humidity are not considered.
- All trees are assumed to have the same fire-spreading behaviour.

## Conclusion

This project demonstrates how Cellular Automata can be used to simulate forest fire spread using MATLAB.
