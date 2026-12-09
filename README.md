# Advanced Retail Super Shop Management System

[![CI](https://github.com/SameeulKhondokerJisan/retail-super-shop-management-system/actions/workflows/ci.yml/badge.svg)](https://github.com/SameeulKhondokerJisan/retail-super-shop-management-system/actions/workflows/ci.yml)

## Overview
The Advanced Retail Super Shop Management System is a console-based application written in C that simulates the operations of a retail store or supermarket. The system allows administrators to manage products, process sales transactions, track inventory levels, and analyze sales performance.

It also includes authentication, activity logging, and file-based data storage to maintain persistent retail records.

## Features

### Authentication System
- Admin login with username and password
- Passwords stored as djb2 hashes (a simple teaching hash, not secure for real credentials)
- Automatic admin account initialization

### Product Management
- Add new products to inventory
- View product inventory
- Monitor product quantity
- Automatic low-stock alert when inventory falls below reorder level

### Sales Processing
- Process product sales
- Automatic inventory update after sales
- Record each sale with timestamp and total amount

### Sales Analytics
The system analyzes sales data and provides statistical insights including:
- Total sales count
- Average sale amount
- Variance
- Standard deviation

### Activity Logging
All important operations are logged including:
- Admin login
- Product addition
- Sales processing
- Analytics generation
- System exit

## Technologies Used
- C Programming Language
- Standard C Libraries
- File-based persistent storage

## System Data Files

| File | Purpose |
|-----|-----|
| products.dat | Product inventory records |
| sales.dat | Sales transaction records |
| retail_users.dat | User authentication data |
| retail_logs.txt | System activity logs |

## Build and run

Needs a C compiler (gcc or clang) and make.

```bash
make            # builds ./retail_management_system with -std=c11 -Wall -Wextra -Wpedantic
./retail_management_system
make test       # smoke test: wrong password, invalid menu input, normal exit, CRLF input, overlong entry
```

Without make: `gcc -std=c11 -O2 retail_management_system.c -o retail_management_system -lm`. The program creates its `.dat` data files and its log file on first run.

Every entry is read as a whole line and checked, so typing a letter where a number is expected asks again instead of looping forever. An entry longer than its field is refused and asked for again instead of being cut short, and input with Windows line endings works. GitHub Actions builds the program with gcc and clang, with warnings treated as errors, and runs the smoke test on every push and pull request.

## Project Report

Design and feature walkthrough: [docs/ARSSMS-project-report.pdf](docs/ARSSMS-project-report.pdf)

## Default Admin Login

Created automatically on first run.

Username: admin  
Password: admin123

The password is stored as a djb2 hash, which is fine for a classroom exercise but not for real accounts; change the default password before using the program with real data.

## Program Menu

1. Add Product  
2. View Products  
3. Process Sale  
4. Sales Analytics  
5. Exit  

## Learning Objectives

This project demonstrates:

- File handling in C
- Inventory management systems
- Sales processing systems
- Authentication using hashing
- Logging systems
- Statistical analysis
- Console-based retail management applications

## Author
Jisan
