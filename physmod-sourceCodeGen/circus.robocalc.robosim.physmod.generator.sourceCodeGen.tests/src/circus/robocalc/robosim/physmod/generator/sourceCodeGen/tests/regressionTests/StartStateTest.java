package circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.regressionTests;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.Path;
import java.util.Map;

import org.eclipse.xtext.testing.InjectWith;
import org.eclipse.xtext.testing.extensions.InjectionExtension;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;

import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.InputCheck;
import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.SlnRefInjectorProvider;
import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.utils.Generation;
import circus.robocalc.robosim.physmod.testdata.TestData;

/** The generated engine evaluates the equations that hold at all times once at start-up, before its first step. */
@ExtendWith(InjectionExtension.class)
@InjectWith(SlnRefInjectorProvider.class)
public class StartStateTest {

    private static final String MAPPING = "integration/T4/AcrobotControlled/SKO/FullSimulation_Visualisation_Mapping/";

    /** The controlled Acrobot starts at non-zero angles, so its link transforms and encoder readings must be set from them at start-up. */
    @Test
    public void testControlledAcrobotStartsFromItsStartAngles() throws Exception {
        Path engine = Generation.mappingProject(
            InputCheck.valid(TestData.path("integration/T5/AcrobotControlled/SKO/FullSimulation_Visualisation_Mapping/input/AcrobotControlled.slnRef")),
            TestData.path(MAPPING + "input/mapping.pm"), TestData.path(MAPPING + "expected/mapping.slnRef"));
        try {
            Map<String, String> files = Generation.run(engine, "FULL_SIMULATION_MAPPING", true);
            String code = files.entrySet().stream().filter(file -> file.getKey().endsWith("platform1_engine.cpp"))
                .map(Map.Entry::getValue).findFirst().orElseThrow();
            String startUp = code.substring(code.indexOf("void initGlobals()"), code.indexOf("void physics_update()"));
            assertTrue(startUp.contains("B_k[k] = ((B_k[(k + 1)] * T_XT) * T_XJ);"),
                "The link transforms are not computed from the start angles at start-up");
            assertTrue(startUp.contains("BaseLink_ShoulderEncoder_AngleOut = ShoulderEncoderAngle;"),
                "The encoder reading is not computed from the start state at start-up");
            // The damping torque starts from the start velocity, and is computed there exactly once
            assertEquals(1, startUp.split("tau_d = \\(damping \\* d_theta\\);", -1).length - 1,
                "The damping torque is not computed once from the start velocity at start-up");
        } finally {
            Generation.delete(Generation.projectOf(engine));
        }
    }
}
