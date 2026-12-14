#include "dmodel_interface.h"
#include "interfaces.hpp"
#include "platform1_state.hpp"
#include <pthread.h>
#include <cstdlib>

extern "C" {
#include "SimAcrobot_SwingUpLQR_PI.h"
}

extern "C" int check_controller_event();

class SensorCycle final : public IDModelIO {
    unsigned reads = 0;
public:
    bool registerRead(int* type, void* data, size_t size) override {
        if (reads++ != 0) pthread_exit(nullptr);  // End this one-event probe after the channel handoff.
        if (size != sizeof(AcrobotSensorState)) std::abort();
        *type = INPUT_SENSOR_UPDATE;
        *static_cast<AcrobotSensorState*>(data) = read_sensorUpdate<AcrobotSensorState>(&p_mapping);
        return true;
    }
    void registerWrite(const OperationData*) override {}
    void tock(int) override {}
};

int main() {
    auto* engine = get_platform_engine();
    auto* world = get_world_engine();
    auto* worldMapping = get_platform_world_mapping();
    auto* mapping = get_platform_mapping();
    engine->initialise();
    world->initialise();
    worldMapping->initialise();
    mapping->initialise();

    auto& state = static_cast<platform1::State&>(engine->getPlatform().getState());
    state.theta << 0.25, -0.75;
    state.d_theta << 1.25, -1.5;
    engine->update();

    sensor_data_t measured{};
    worldMapping->computeSensorReadings(world->state(), state, measured);
    mapping->updateFromSensors(measured);
    const auto event = read_sensorUpdate<AcrobotSensorState>(&p_mapping);
    if (event.shoulderAngle != static_cast<float>(state.theta(1)) || event.shoulderVelocity != static_cast<float>(state.d_theta(1)) ||
        event.elbowAngle != static_cast<float>(state.theta(0)) || event.elbowVelocity != static_cast<float>(state.d_theta(0))) {
        return 1;
    }

    sensor_data_t readings{};
    readings.AcrobotControlled.BaseLink.ShoulderEncoder.AngleOut = 1.25;
    readings.AcrobotControlled.BaseLink.ShoulderEncoder.VelocityOut = -2.5;
    readings.AcrobotControlled.Link1.ElbowEncoder.AngleOut = 3.75;
    readings.AcrobotControlled.Link1.ElbowEncoder.VelocityOut = -4.125;
    get_platform_mapping()->updateFromSensors(readings);
    SensorCycle cycle;
    set_active_dmodel_io(&cycle);
    return check_controller_event();
}
