// The generated module's channels and record type are private to this translation unit.
#include "AcrobotSwingUpLQRModule_generated.c"

int check_controller_event(void) {
    M_AcrobotSwingUpLQRModule_input_Enum_Channel input;
    robosim_barrier_init(&input.can_write, 2);
    robosim_barrier_init(&input.can_read, 2);
    control_Channels channels = {.start_AcrobotSwingUpLQRModule = &input};
    pthread_t bridge;
    if (pthread_create(&bridge, NULL, control, &channels) != 0) return 1;
    robosim_barrier_wait(&input.can_write);
    robosim_barrier_wait(&input.can_read);
    pthread_join(bridge, NULL);
    if (input.value.type != M_AcrobotSwingUpLQRModule_input_sensorUpdate) return 1;
    struct AcrobotSensorState value = input.value.data.sensorUpdate.v1;
    return !(value.shoulderAngle == 1.25f && value.shoulderVelocity == -2.5f &&
             value.elbowAngle == 3.75f && value.elbowVelocity == -4.125f);
}
