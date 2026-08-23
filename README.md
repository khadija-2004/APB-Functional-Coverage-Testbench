# APB Bus Transaction Coverage

This project implements a simple **APB slave** and verifies it using random APB transactions with functional coverage.

## Lab Objective

The objective of this lab is to add **coverage groups** to an APB transaction testbench, generate random transactions, and observe the coverage of different scenarios.

## Design

The APB slave contains a simple memory with 256 locations. It supports:

* Write operations
* Read operations
* APB ready signal (`PREADY`)
* Reset using `PRESETn`

## Testbench

The testbench generates **50 random APB transactions**.

The coverage group includes:

* **PWRITE coverage** – checks read and write operations
* **PADDR coverage** – divides addresses into low, middle, and high ranges
* **PWDATA coverage** – divides write data into low, middle, and high ranges
* **Cross coverage** – checks combinations of address and write data ranges

The coverage is sampled after each completed transaction, and the current coverage percentage is displayed. The final coverage percentage is also printed at the end of the simulation.
