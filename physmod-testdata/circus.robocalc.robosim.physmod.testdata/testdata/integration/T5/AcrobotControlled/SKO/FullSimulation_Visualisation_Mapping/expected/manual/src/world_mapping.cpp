// Publish the Acrobot joint encoders from the platform state.

#include "interfaces.hpp"
#include "platform1_state.hpp"
#include "world_mapping.h"

namespace {
class PlatformWorldMappingImpl final : public IPlatformWorldMapping {
public:
    void initialise() override {}

    void computeSensorReadings(
        const IWorldState& /*world_state*/,
        const IPlatformState& platform_state,
        sensor_data_t& out) override {
        const platform1::State& state = static_cast<const platform1::State&>(platform_state);

        out.AcrobotControlled.BaseLink.ShoulderEncoder.AngleOut =
            state.BaseLink_ShoulderEncoder_AngleOut;
        out.AcrobotControlled.BaseLink.ShoulderEncoder.VelocityOut =
            state.BaseLink_ShoulderEncoder_VelocityOut;
        out.AcrobotControlled.Link1.ElbowEncoder.AngleOut =
            state.Link1_ElbowEncoder_AngleOut;
        out.AcrobotControlled.Link1.ElbowEncoder.VelocityOut =
            state.Link1_ElbowEncoder_VelocityOut;

        out.time = 0.0; // Orchestrator will set if needed
    }
    
    void computeWorldInputs(
        const IPlatformState& platform_state,
        IWorldState& /*world_state*/) override {
        // For the Acrobot, no world inputs are computed from platform state.
        // A more complex example (e.g., pick-and-place) would compute gripper
        // position from FK and update world entity positions.
    }
};

PlatformWorldMappingImpl platform_world_mapping_instance;
} // namespace

IPlatformWorldMapping* get_platform_world_mapping() {
    return &platform_world_mapping_instance;
}
