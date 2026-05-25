-- Generated automatically by - EcosimPro - 7.2.1 


USE MATH VERSION "3.4.8"
USE PORTS_LIB
USE CONTROL VERSION "5.0.6"
USE SYSTEM_MDL_LIB VERSION "1.1"



COMPONENT F16_Autopiloted "F16_Autopiloted example" 

PORTS
   IN PORTS_LIB.analog_signal(
         n = 1   ) s_thtl CARDINALITY 0,2147483647



TOPOLOGY
   FLIGHT_SIM.F16prAutopilot prAutopilot
   FLIGHT_SIM.F16qAutopilot qAutopilot
   FLIGHT_SIM.F16 F16

   CONNECT qAutopilot.s_elevator TO F16.s_elevator

   CONNECT prAutopilot.s_aileron TO F16.s_aileron

   CONNECT prAutopilot.s_rudder TO F16.s_rudder

   CONNECT s_thtl TO F16.s_throttle

   CONNECT F16.state_out TO qAutopilot.state_in

   CONNECT F16.state_out TO prAutopilot.state_in



END COMPONENT