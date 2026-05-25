-- Generated automatically by - EcosimPro - 7.2.1 


USE MATH VERSION "3.4.8"
USE PORTS_LIB VERSION "1.2.0"
USE ELECTRICAL
USE SYSTEM_MDL_LIB VERSION "1.1"



COMPONENT circuit "Electric circuit example" 

PORTS



TOPOLOGY
   ELECTRICAL.Ground G
   ELECTRICAL.Capacitor C(
         C = 5e-005  -- Non default value.
   )
   ELECTRICAL.Resistor R(
         R = 5500  -- Non default value.
   )
   ELECTRICAL.VoltageSine VAC(
         Vpeak = 10,  -- Non default value.
         Voffset = 0,
         freqHz = 50,  -- Non default value.
         phase = 0,
         startTime = 0)

   CONNECT R.e_n TO VAC.e_p

   CONNECT G.e_p TO VAC.e_p

   CONNECT C.e_n TO R.e_p

   CONNECT C.e_p TO VAC.e_n



END COMPONENT