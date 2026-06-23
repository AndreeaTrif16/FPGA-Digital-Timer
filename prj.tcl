# Creeaza proiectul 'timer_project'
project_new timer_project -overwrite

# Setari pentru placa DE10-Lite (MAX 10)
set_global_assignment -name FAMILY "MAX 10"
set_global_assignment -name DEVICE 10M50DAF484C7G

# Adaugarea fisierelor in proiect
set_global_assignment -name VERILOG_FILE ../verilog/top.v
set_global_assignment -name VERILOG_FILE ../verilog/clk_div.v
set_global_assignment -name VERILOG_FILE ../verilog/timer.v
set_global_assignment -name VERILOG_FILE ../verilog/bin2bcd.v
set_global_assignment -name VERILOG_FILE ../verilog/hex.v

# Setarea modulului principal
set_global_assignment -name TOP_LEVEL_ENTITY top

# --- ALOCAREA PINILOR ---

# Ceas (50 MHz)
set_location_assignment PIN_P11 -to clk

# Reset (Buton KEY0)
set_location_assignment PIN_B8 -to rst

# Switch-uri (Comenzi)
set_location_assignment PIN_C10 -to command[0] ;# SW0 - Start/Resume
set_location_assignment PIN_C11 -to command[1] ;# SW1 - Pause Keep
set_location_assignment PIN_D12 -to command[2] ;# SW2 - Pause Reset

# LED-uri (Data Out / Adresa)
set_location_assignment PIN_A8  -to leds[0]
set_location_assignment PIN_A9  -to leds[1]
set_location_assignment PIN_A10 -to leds[2]
set_location_assignment PIN_B10 -to leds[3]
set_location_assignment PIN_D13 -to leds[4]
set_location_assignment PIN_C13 -to leds[5]
set_location_assignment PIN_E14 -to leds[6]
set_location_assignment PIN_D14 -to leds[7]
set_location_assignment PIN_A11 -to leds[8]
set_location_assignment PIN_B11 -to leds[9]

# Display 7-Segmente (HEX0 - Secunde Unitati)
set_location_assignment PIN_C14 -to hex0[0]
set_location_assignment PIN_E15 -to hex0[1]
set_location_assignment PIN_C15 -to hex0[2]
set_location_assignment PIN_C16 -to hex0[3]
set_location_assignment PIN_E16 -to hex0[4]
set_location_assignment PIN_D17 -to hex0[5]
set_location_assignment PIN_C17 -to hex0[6]
set_location_assignment PIN_D15 -to hex0[7] ;# DP

# Display 7-Segmente (HEX1 - Secunde Zeci)
set_location_assignment PIN_C18 -to hex1[0]
set_location_assignment PIN_D18 -to hex1[1]
set_location_assignment PIN_E18 -to hex1[2]
set_location_assignment PIN_B16 -to hex1[3]
set_location_assignment PIN_A17 -to hex1[4]
set_location_assignment PIN_A18 -to hex1[5]
set_location_assignment PIN_B17 -to hex1[6]
set_location_assignment PIN_A16 -to hex1[7]

# Display 7-Segmente (HEX2 - Minute Unitati)
set_location_assignment PIN_B20 -to hex2[0]
set_location_assignment PIN_A20 -to hex2[1]
set_location_assignment PIN_B19 -to hex2[2]
set_location_assignment PIN_A21 -to hex2[3]
set_location_assignment PIN_B21 -to hex2[4]
set_location_assignment PIN_C22 -to hex2[5]
set_location_assignment PIN_B22 -to hex2[6]
set_location_assignment PIN_A19 -to hex2[7]

# Display 7-Segmente (HEX3 - Minute Zeci)
set_location_assignment PIN_F21 -to hex3[0]
set_location_assignment PIN_E22 -to hex3[1]
set_location_assignment PIN_E21 -to hex3[2]
set_location_assignment PIN_C19 -to hex3[3]
set_location_assignment PIN_C20 -to hex3[4]
set_location_assignment PIN_D19 -to hex3[5]
set_location_assignment PIN_E17 -to hex3[6]
set_location_assignment PIN_D22 -to hex3[7]

# Compileaza proiectul automat
load_package flow
execute_flow -compile

project_close
