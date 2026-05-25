-- Generated automatically by - EcosimPro - 7.2.1 


USE MATH VERSION "3.4.8"
USE PHYSIOLOGICAL
USE SYSTEM_MDL_LIB VERSION "1.1"



COMPONENT physbe "Human body physiological example" 

PORTS



TOPOLOGY
   PHYSIOLOGICAL.Cava Cava(
         rai = 0.01,
         rao = 0.01,
         comp = 250  -- Non default value.
   )
   PHYSIOLOGICAL.Lungs Lungs(
         rai = 0.01,
         rao = 0.1875,  -- Non default value.
         comp = 10  -- Non default value.
   )
   PHYSIOLOGICAL.Head Head(
         rai = 2.58,  -- Non default value.
         rao = 5,  -- Non default value.
         comp = 1.21  -- Non default value.
   )
   PHYSIOLOGICAL.Aorta Aorta(
         rai = 0.01,
         rao = 0.01,
         comp = 1.01  -- Non default value.
   )
   PHYSIOLOGICAL.Ventricle Ventricle_left(
         rai = 0.0275,  -- Non default value.
         rao = 0.006,  -- Non default value.
         period = 1,
         rec_comp = { { 0,0.4,0.5,1} ,{ 0.0133,0.428,0.0133,0.0133} })
   PHYSIOLOGICAL.Arms Arms(
         rai = 5.15,  -- Non default value.
         rao = 10,  -- Non default value.
         comp = 34  -- Non default value.
   )
   PHYSIOLOGICAL.Ventricle Ventricle_right(
         rai = 0.003,  -- Non default value.
         rao = 0.003,  -- Non default value.
         period = 1,
         rec_comp = { { 0,0.4,0.5,1} ,{ 0.0133,0.428,0.0133,0.0133} })
   PHYSIOLOGICAL.Legs Legs(
         rai = 2.58,  -- Non default value.
         rao = 5,  -- Non default value.
         comp = 11.1  -- Non default value.
   )
   PHYSIOLOGICAL.Trunk Trunk(
         rai = 0.67,  -- Non default value.
         rao = 1.42,  -- Non default value.
         comp = 34  -- Non default value.
   )

   CONNECT Ventricle_left.p_out TO Aorta.p_in

   CONNECT Aorta.p_out TO Legs.p_in

   CONNECT Aorta.p_out TO Head.p_in

   CONNECT Legs.p_out TO Cava.p_in

   CONNECT Head.p_out TO Cava.p_in

   CONNECT Cava.p_out TO Ventricle_right.p_in

   CONNECT Ventricle_right.p_out TO Lungs.p_in

   CONNECT Lungs.p_out TO Ventricle_left.p_in

   CONNECT Aorta.p_out TO Trunk.p_in

   CONNECT Trunk.p_out TO Cava.p_in

   CONNECT Aorta.p_out TO Arms.p_in

   CONNECT Arms.p_out TO Cava.p_in



END COMPONENT