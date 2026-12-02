#ifndef PLATFORM_MAPPING_H
#define PLATFORM_MAPPING_H

#ifdef __cplusplus
extern "C" {
#endif

typedef struct mapping_state_t {
    const char* operation_name;
    double k;
    struct {
        struct {
            struct {
                struct { double TorqueIn; } WristJointMotor;
            } WristJoint;
        } IntermediateLink;
        struct {
            struct {
                struct { double TorqueIn; } ElbowJointMotor;
            } ElbowJoint;
            struct { double measurement; } ObjectBeamSensor;
            struct { double measurement; } GoalBeamSensor;
        } BaseLink;
    } SimpleArm;
} mapping_state_t;

extern mapping_state_t p_mapping;

typedef struct sensor_data_t {
    struct {
        struct {
            struct { double measurement; } ObjectBeamSensor;
            struct { double measurement; } GoalBeamSensor;
        } BaseLink;
    } SimpleArm;
    double time;
} sensor_data_t;

typedef sensor_data_t sensor_outputs_t;

#ifdef __cplusplus
}
#endif

#endif // PLATFORM_MAPPING_H
