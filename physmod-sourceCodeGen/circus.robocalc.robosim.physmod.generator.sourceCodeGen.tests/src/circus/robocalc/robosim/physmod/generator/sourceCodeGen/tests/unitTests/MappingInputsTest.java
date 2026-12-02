package circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.unitTests;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.Files;
import java.nio.file.Path;

import org.eclipse.xtext.testing.InjectWith;
import org.eclipse.xtext.testing.extensions.InjectionExtension;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;

import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.InputCheck;
import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.SlnRefInjectorProvider;
import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.utils.Generation;
import circus.robocalc.robosim.physmod.testdata.TestData;

/** Generation with platform mapping reports a mapping file that is absent from the project. */
@ExtendWith(InjectionExtension.class)
@InjectWith(SlnRefInjectorProvider.class)
public class MappingInputsTest {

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
    public void testMissingInputs() throws Exception {
        Path project = Generation.projectOf(engine);
        Files.delete(project.resolve("model").resolve("Mapping.pm"));
        assertError("Missing mapping.pm");
        Files.delete(project.resolve("mapping.slnRef"));
        assertError("Missing mapping.slnRef");
    }

    private void assertError(String message) {
        Exception error = assertThrows(IllegalArgumentException.class,
            () -> Generation.run(engine, "FULL_SIMULATION_MAPPING", false));
        assertTrue(error.getMessage().contains(message), error::getMessage);
    }
}
