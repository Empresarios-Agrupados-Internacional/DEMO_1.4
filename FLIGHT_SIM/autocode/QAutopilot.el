-- Generated automatically by - EcosimPro - 7.2.1 


USE MATH VERSION "3.4.8"
USE PORTS_LIB VERSION "1.2.0"
USE CONTROL



-- EL code of the schematic.
-- The COMPONENT definition lines are blocked for edition.
-- You can edit the parameters clicking over them.
COMPONENT QAutopilot 

PORTS
   IN PORTS_LIB.analog_signal(
         n = 1   ) s_q CARDINALITY 0,2147483647
   OUT PORTS_LIB.analog_signal(
         n = 1   ) s_elevator CARDINALITY 0,2147483647
   IN FLIGHT_SIM.State state_in CARDINALITY 0,2147483647


DATA
		REAL k_qGyro	UNITS no_units		"Pitch rate control gain"
		REAL k_Err		UNITS no_units		"Error control gain"
		REAL k_Integ	UNITS no_units		"Integral control gain"
		REAL k_AOA		UNITS no_units		"AOA control gain"
	DECLS
		REAL k_qGyro_aux[1] = -1		UNITS no_units		"Pitch rate control gain - auxiliary variable"
		REAL k_Err_aux[1] = -1			UNITS no_units		"Error control gain - auxiliary variable"
		REAL k_Integ_aux[1] =  -1.		UNITS no_units   	"Integral control gain - auxiliary variable"
		REAL k_AOA_aux[1] = -1.			UNITS no_units		"AOA control gain - auxiliary variable"  		
	
	
TOPOLOGY
   CONTROL.Subtraction(
         n = 1   ) Dif1
   CONTROL.Gain(
         n = 1   ) Error_gain(
         k = k_Err_aux  -- Non default value.
   )
   CONTROL.Integrator(
         n = 1   ) Integ(
         output_o = 0)
   CONTROL.Gain(
         n = 1   ) Integ_gain(
         k = k_Integ_aux  -- Non default value.
   )
   CONTROL.Addition(
         n = 1   ) Sum1
   CONTROL.Subtraction(
         n = 1   ) Dif2
   FLIGHT_SIM.GyroSensor q_GyroSensor(
         gain = 1,
         bias = 0,
         CosDir = {0,1,0}  -- Non default value.
   )
   FLIGHT_SIM.AOASensor AOASensor(
         gain = 1,
         bias = 0)
   CONTROL.TransferFunction(
         n_num = 0,
         n_den = 1   ) AOA_filter(
         p = 10,  -- Non default value.
         q = {1,10},  -- Non default value.
         output_o = 0)
   CONTROL.Gain(
         n = 1   ) AOA_gain(
         k = k_AOA_aux  -- Non default value.
   )
   CONTROL.Gain(
         n = 1   ) qGyro_gain(
         k = k_qGyro_aux  -- Non default value.
   )
   CONTROL.Addition(
         n = 1   ) Sum2

   CONNECT Dif1.s_out TO Error_gain.s_in

   CONNECT Dif1.s_out TO Integ.s_in

   CONNECT Integ.s_out TO Integ_gain.s_in

   CONNECT Integ_gain.s_out TO Sum1.s_in_2

   CONNECT Error_gain.s_out TO Sum1.s_in_1

   CONNECT Sum1.s_out TO Dif2.s_in_1

   CONNECT Dif2.s_out TO s_elevator

   CONNECT Dif1.s_in_1 TO s_q

   CONNECT state_in TO q_GyroSensor.state_in

   CONNECT AOASensor.state_in TO state_in

   CONNECT q_GyroSensor.s_out TO Dif1.s_in_2

   CONNECT AOASensor.s_out TO AOA_filter.s_in

   CONNECT AOA_filter.s_out TO AOA_gain.s_in

   CONNECT q_GyroSensor.s_out TO qGyro_gain.s_in

   CONNECT qGyro_gain.s_out TO Sum2.s_in_1

   CONNECT AOA_gain.s_out TO Sum2.s_in_2

   CONNECT Sum2.s_out TO Dif2.s_in_2



CONTINUOUS
		-- Auxiliary variables definition
		k_qGyro = k_qGyro_aux[1]
		k_Err = k_Err_aux[1]
		k_Integ = k_Integ_aux[1]
		k_AOA = k_AOA_aux[1]
END COMPONENT