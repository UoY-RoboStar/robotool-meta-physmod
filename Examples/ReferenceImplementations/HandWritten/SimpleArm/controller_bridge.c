// MANUAL: include the d-model interface API
#include "dmodel_interface.h"

// MANUAL: replace stdin polling with registerRead-based events
int input_type;
EventData event;
if (!registerRead(&input_type, &event, sizeof(event))) {
	input_type = INPUT_TERMINATE;
}
if (input_type == INPUT_DETECT_OBJECT) {
	send_M_PickPlace_input_Enum_Channel(start_PickPlace, create_M_PickPlace_input_detectObject(event.occurred));
} else if (input_type == INPUT_DETECT_GOAL) {
	send_M_PickPlace_input_Enum_Channel(start_PickPlace, create_M_PickPlace_input_detectGoal(event.occurred));
} else if (input_type == INPUT_DONE) {
	send_M_PickPlace_input_Enum_Channel(start_PickPlace, create_M_PickPlace_input__done_());
	inputdone = true;
} else if (input_type == INPUT_TERMINATE) {
	send_M_PickPlace_input_Enum_Channel(start_PickPlace, create_M_PickPlace_input__terminate_());
	terminate__ = true;
	inputdone = true;
}

// MANUAL: replace stdout writes with registerWrite operations
if (_output_.type == M_PickPlace_output__done_) {
	outputdone = true;
}
if (terminate__) {
	// the engine has stopped, so the outputs of the last cycle are not sent
} else if (_output_.type == M_PickPlace_output_PrePick) {
	registerWrite(&(OperationData){OUTPUT_PRE_PICK, 0, {0}, 0.0});
} else if (_output_.type == M_PickPlace_output_PrePlace) {
	registerWrite(&(OperationData){OUTPUT_PRE_PLACE, 0, {0}, 0.0});
} else if (_output_.type == M_PickPlace_output_Return) {
	registerWrite(&(OperationData){OUTPUT_RETURN, 0, {0}, 0.0});
} else if (_output_.type == M_PickPlace_output__done_) {
	registerWrite(&(OperationData){OUTPUT_DONE, 0, {0}, 0.0});
}
