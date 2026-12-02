package circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.Path;
import java.util.Map;

import org.eclipse.xtext.testing.InjectWith;
import org.eclipse.xtext.testing.extensions.InjectionExtension;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;

import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.utils.Generation;
import circus.robocalc.robosim.physmod.testdata.TestData;

/** With platform mapping enabled, T5 writes the Simple Arm's mapping header, adapter and controller interface. */
@ExtendWith(InjectionExtension.class)
@InjectWith(SlnRefInjectorProvider.class)
public class TestSKO_T5FullSimulation_Mapping {

    private static final String HAND_WRITTEN = "integration/T5/SKO/fullSimulation/expected/manual/src/";

    private Path engine;

    @BeforeEach
    void prepareProject() throws Exception {
        engine = Generation.mappingProject(
            InputCheck.valid(TestData.path("integration/T4/SKO/expected/SimpleArmSerial.slnRef")),
            TestData.path("integration/T4/SimpleArm/Mapping/input/Mapping.pm"),
            TestData.path("integration/T4/SimpleArm/Mapping/expected/mapping.slnRef"));
    }

    @AfterEach
    void removeProject() throws Exception {
        Generation.delete(Generation.projectOf(engine));
    }

    @Test
    public void testSimpleArmMapping() throws Exception {
        Map<String, String> files = Generation.run(engine, "FULL_SIMULATION_MAPPING", false);
        TestData.assertMatchesExpected("integration/T5/SKO/fullSimulation_mapping/expected/src/platform_mapping.h",
            output(files, "src/platform_mapping.h"));
        for (String file : new String[] {"platform_mapping_adapter.cpp", "dmodel_interface.h", "dmodel_interface.cpp"}) {
            TestData.assertMatchesExpected(HAND_WRITTEN + file, output(files, "src/" + file));
        }
        String unfolded = output(files, "mapping.sln");
        assertTrue(unfolded.startsWith("Solution mapping {"));
        assertTrue(unfolded.contains("p_mapping_SimpleArm_BaseLink_ElbowJoint_ElbowJointMotor_TorqueIn"));
        assertTrue(unfolded.contains("detectObject") && unfolded.contains("detectGoal"));
    }

    private String output(Map<String, String> files, String path) {
        String content = files.get(path);
        assertNotNull(content, () -> "Missing " + path + " in " + files.keySet());
        return content;
    }
}
