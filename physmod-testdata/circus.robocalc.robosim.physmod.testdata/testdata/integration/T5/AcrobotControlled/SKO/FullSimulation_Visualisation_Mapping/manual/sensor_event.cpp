#include "dmodel_interface.h"
#include "interfaces.hpp"
#include <pthread.h>
#include <cstdlib>

extern "C" int check_controller_event();

class SensorCycle final : public IDModelIO {
    unsigned reads = 0;
public:
    bool registerRead(int* type, void* data, size_t size) override {
        if (reads++ != 0) pthread_exit(nullptr);  // End this one-event probe after the channel handoff.
        if (size != sizeof(AcrobotSensorState)) std::abort();
        *type = INPUT_SENSOR_UPDATE;
        *static_cast<AcrobotSensorState*>(data) = read_sensorUpdate(&p_mapping);
        return true;
    }
    void registerWrite(const OperationData*) override {}
    void tock(int) override {}
};

int main() {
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
