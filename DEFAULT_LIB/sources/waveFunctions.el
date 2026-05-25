-- Generated automatically by - EcosimPro - 7.2.1 


USE MATH VERSION "3.4.8"
USE PORTS_LIB VERSION "1.2.0"
USE ELECTRICAL



COMPONENT waveFunctions "Electric circuit example (used for experiment functions demonstration)" 

PORTS



TOPOLOGY
   ELECTRICAL.Capacitor C1(
         C = 1e-005  -- Non default value.
   )
   ELECTRICAL.Resistor R1(
         R = 1000  -- Non default value.
   )
   ELECTRICAL.Resistor R2(
         R = 3000  -- Non default value.
   )
   ELECTRICAL.Resistor R3(
         R = 200  -- Non default value.
   )
   ELECTRICAL.Resistor R4(
         R = 200  -- Non default value.
   )
   ELECTRICAL.Ground G1

   CONNECT R3.e_n TO R4.e_p

   CONNECT R2.e_n TO R3.e_p

   CONNECT R1.e_n TO R3.e_p

   CONNECT C1.e_p TO R3.e_n

   CONNECT C1.e_n TO G1.e_p



END COMPONENT