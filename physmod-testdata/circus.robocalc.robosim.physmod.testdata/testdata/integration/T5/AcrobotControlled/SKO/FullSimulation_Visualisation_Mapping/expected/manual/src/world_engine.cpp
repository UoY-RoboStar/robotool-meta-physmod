// Acrobot gravity is applied by the platform dynamics.
#include <vector>
#include <Eigen/Dense>

#include "interfaces.hpp"

namespace {
struct DummyWorldState : public IWorldState {};

class MinimalWorldEngine final : public IWorldEngine {
public:
    void initialise() override {}

    void update() override {}

    double getTime() const override { return 0.0; }

    const IWorldState& state() const override { return state_; }

    IWorldState& state() override { return state_; }

private:
    mutable DummyWorldState state_;
};

static MinimalWorldEngine g_world_engine;
} // namespace

IWorldEngine* get_world_engine() { return &g_world_engine; }

void world_initialize(void) {
    g_world_engine.initialise();
}

// Compatibility stubs retained for generic templates (unused by Acrobot)
void world_update_gripper_position(const std::vector<Eigen::MatrixXd>&) {}

double world_get_distance_to_object(void) { return 0.0; }

double world_get_distance_to_goal(void) { return 0.0; }

void world_set_object_position(double, double, double) {}

void world_set_goal_position(double, double, double) {}

void world_get_gripper_position(double* x, double* y, double* z) {
    if (x) *x = 0.0;
    if (y) *y = 0.0;
    if (z) *z = 0.0;
}

void world_get_object_position(double* x, double* y, double* z) {
    if (x) *x = 0.0;
    if (y) *y = 0.0;
    if (z) *z = 0.0;
}

void world_get_goal_position(double* x, double* y, double* z) {
    if (x) *x = 0.0;
    if (y) *y = 0.0;
    if (z) *z = 0.0;
}

void world_print_state(void) {}
