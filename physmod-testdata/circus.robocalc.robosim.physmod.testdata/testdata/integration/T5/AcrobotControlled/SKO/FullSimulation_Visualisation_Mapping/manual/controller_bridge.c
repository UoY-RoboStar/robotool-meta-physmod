// Copy SimAcrobot_SwingUpLQR-gen/include/SimAcrobot_SwingUpLQR_PI.h from the same run into expected/manual/src/.
// python3 <path>/join_controller.py <generated> SimAcrobot_SwingUpLQR manual/controller_bridge.c acrobot_generated_main expected/manual/src/AcrobotSwingUpLQRModule_generated.c

// MANUAL: orchestrator bridge needs d-model interface API
#include "dmodel_interface.h"

// MANUAL: replace stdin polling with registerRead-based events
int input_type;
struct AcrobotSensorState sensors;
if (!registerRead(&input_type, &sensors, sizeof(sensors))) {
	input_type = INPUT_TERMINATE;
}
if (input_type == INPUT_SENSOR_UPDATE) {
	send_M_AcrobotSwingUpLQRModule_input_Enum_Channel(start_AcrobotSwingUpLQRModule, create_M_AcrobotSwingUpLQRModule_input_sensorUpdate(sensors));
} else if (input_type == INPUT_DONE) {
	send_M_AcrobotSwingUpLQRModule_input_Enum_Channel(start_AcrobotSwingUpLQRModule, create_M_AcrobotSwingUpLQRModule_input__done_());
	inputdone = true;
} else if (input_type == INPUT_TERMINATE) {
	send_M_AcrobotSwingUpLQRModule_input_Enum_Channel(start_AcrobotSwingUpLQRModule, create_M_AcrobotSwingUpLQRModule_input__terminate_());
	terminate__ = true;
	inputdone = true;
}

// MANUAL: replace stdout writes with registerWrite operations
if (_output_.type == M_AcrobotSwingUpLQRModule_output__done_) {
	outputdone = true;
}
if (terminate__) {
	// the engine has stopped, so the outputs of the last cycle are not sent
} else if (_output_.type == M_AcrobotSwingUpLQRModule_output_ApplyTorque) {
	registerWrite(&(OperationData){OUTPUT_APPLY_TORQUE, 1, {_output_.data.ApplyTorque.v1}, 0.0});
} else if (_output_.type == M_AcrobotSwingUpLQRModule_output__done_) {
	registerWrite(&(OperationData){OUTPUT_DONE, 0, {0}, 0.0});
	tock(INPUT_DONE);
}
