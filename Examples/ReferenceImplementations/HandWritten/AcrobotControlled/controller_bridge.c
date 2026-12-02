// MANUAL: orchestrator bridge needs d-model interface API
#include "dmodel_interface.h"

// MANUAL: replace stdin polling with registerRead-based events
int input_type;
AcrobotSensorState sensors;
if (!registerRead(&input_type, &sensors, sizeof(sensors))) {
	input_type = INPUT_TERMINATE;
}
if (input_type == INPUT_SENSOR_UPDATE) {
	struct AcrobotSensorState _value_ = {
		.shoulderAngle = sensors.shoulderAngle,
		.shoulderVelocity = sensors.shoulderVelocity,
		.elbowAngle = sensors.elbowAngle,
		.elbowVelocity = sensors.elbowVelocity
	};
	send_M_AcrobotSwingUpLQRModule_input_Enum_Channel(start_AcrobotSwingUpLQRModule, create_M_AcrobotSwingUpLQRModule_input_sensorUpdate(_value_));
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
	registerWrite(&(OperationData){OUTPUT_CONTROL_IN, 1, {_output_.data.ApplyTorque.v1}, 0.0});
} else if (_output_.type == M_AcrobotSwingUpLQRModule_output__done_) {
	registerWrite(&(OperationData){OUTPUT_DONE, 0, {0}, 0.0});
	tock(INPUT_DONE);
}
