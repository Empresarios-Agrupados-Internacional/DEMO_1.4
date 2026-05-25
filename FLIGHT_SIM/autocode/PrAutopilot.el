-- Generated automatically by - EcosimPro - 7.2.1 


USE MATH VERSION "3.4.8"
USE PORTS_LIB VERSION "1.2.0"
USE CONTROL
USE SYSTEM_MDL_LIB VERSION "1.1"



-- EL code of the schematic.
-- The COMPONENT definition lines are blocked for edition.
-- You can edit the parameters clicking over them.
COMPONENT PrAutopilot 
 
	
PORTS
   IN PORTS_LIB.analog_signal(
         n = 1   ) s_p CARDINALITY 0,2147483647
   OUT PORTS_LIB.analog_signal(
         n = 1   ) s_rudder CARDINALITY 0,2147483647
   IN FLIGHT_SIM.State state_in CARDINALITY 0,2147483647
   OUT PORTS_LIB.analog_signal(
         n = 1   ) s_aileron CARDINALITY 0,2147483647
   IN PORTS_LIB.analog_signal(
         n = 1   ) s_r CARDINALITY 0,2147483647


DATA
		REAL A_ARI = 1.			UNITS no_units		"ARI constant scaler"
		REAL B_ARI = 0.			UNITS no_units		"ARI constant adder"
		REAL ADL_ARI = 1.e+18	UNITS u_deg			"ARI limit due to aileron defection"
		
		REAL k_pGyro				UNITS no_units		"Roll rate control gain"
		REAL k_rGyro				UNITS no_units		"Yaw rate control gain"
		REAL k_yAccel				UNITS no_units		"Lateral acceleration gain"
	DECLS
		REAL k_pGyro_aux[1] = -1.		UNITS no_units		"Roll rate control gain - auxiliary variable"
		REAL k_rGyro_aux[1] = -1.		UNITS no_units		"Yaw rate control gain - auxiliary variable"
		REAL k_yAccel_aux[1] = -1.		UNITS no_units		"Lateral acceleration gain- auxiliary variable"	
	
	
TOPOLOGY
   CONTROL.Subtraction(
         n = 1   ) Dif1
   CONTROL.Gain(
         n = 1   ) pGyro_gain(
         k = k_pGyro_aux  -- Non default value.
   )
   CONTROL.Addition(
         n = 1   ) Sum2
   CONTROL.Subtraction(
         n = 1   ) Dif2
   FLIGHT_SIM.GyroSensor r_GyroSensor(
         gain = 1,
         bias = 0,
         CosDir = {0,0,1}  -- Non default value.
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
         n = 1   ) yAccel_gain(
         k = k_yAccel_aux  -- Non default value.
   )
   CONTROL.Gain(
         n = 1   ) rGyro_gain(
         k = k_rGyro_aux  -- Non default value.
   )
   CONTROL.Addition(
         n = 1   ) Sum1
   FLIGHT_SIM.AccelSensor y_AccelSensor(
         gain = 1,
         bias = 0,
         CosDir = {0,1,0},  -- Non default value.
         Pos = 0  -- Non default value.
   )
   CONTROL.Product(
         n = 1   ) Mult
   FLIGHT_SIM.GyroSensor p_GyroSensor(
         gain = 1,
         bias = 0,
         CosDir = { 1,0,0})
   CONTROL.TransferFunction(
         n_num = 1,   -- Non default value.
         n_den = 1   ) yaw_control(
         p = {1,0},  -- Non default value.
         q = 1,
         output_o = 0)
   CONTROL.Subtraction(
         n = 1   ) Dif3
   FLIGHT_SIM.ARI k_ARI(
         A = A_ARI,  -- Non default value.
         B = B_ARI,  -- Non default value.
         ADL = ADL_ARI  -- Non default value.
   )

   CONNECT Dif1.s_out TO pGyro_gain.s_in

   CONNECT Dif1.s_in_1 TO s_p

   CONNECT state_in TO r_GyroSensor.state_in

   CONNECT AOASensor.state_in TO state_in

   CONNECT AOASensor.s_out TO AOA_filter.s_in

   CONNECT rGyro_gain.s_out TO Sum1.s_in_1

   CONNECT yAccel_gain.s_out TO Sum1.s_in_2

   CONNECT Sum1.s_out TO Dif2.s_in_2

   CONNECT y_AccelSensor.s_out TO yAccel_gain.s_in

   CONNECT y_AccelSensor.state_in TO state_in

   CONNECT p_GyroSensor.state_in TO state_in

   CONNECT p_GyroSensor.s_out TO Mult.s_in_1

   CONNECT AOA_filter.s_out TO Mult.s_in_2

   CONNECT p_GyroSensor.s_out TO Dif1.s_in_2

   CONNECT yaw_control.s_out TO rGyro_gain.s_in

   CONNECT pGyro_gain.s_out TO s_aileron

   CONNECT Dif3.s_out TO yaw_control.s_in

   CONNECT Dif2.s_out TO Sum2.s_in_1

   CONNECT s_rudder TO Sum2.s_out

   CONNECT s_r TO Dif2.s_in_1

   CONNECT r_GyroSensor.s_out TO Dif3.s_in_1

   CONNECT Mult.s_out TO Dif3.s_in_2

   CONNECT AOA_filter.s_out TO k_ARI.s_in_2

   CONNECT pGyro_gain.s_out TO k_ARI.s_in_1

   CONNECT k_ARI.s_out TO Sum2.s_in_2



CONTINUOUS
		-- Auxiliary variables definition
		k_pGyro = k_pGyro_aux[1]
		k_rGyro = k_rGyro_aux[1]
		k_yAccel = k_yAccel_aux[1]
END COMPONENT