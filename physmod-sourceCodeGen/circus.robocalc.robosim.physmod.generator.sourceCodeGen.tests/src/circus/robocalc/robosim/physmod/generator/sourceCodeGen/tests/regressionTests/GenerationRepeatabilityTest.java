package circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.regressionTests;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.eclipse.xtext.testing.InjectWith;
import org.eclipse.xtext.testing.extensions.InjectionExtension;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;

import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.InputCheck;
import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.SlnRefInjectorProvider;
import circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.utils.Generation;
import circus.robocalc.robosim.physmod.testdata.TestData;

/** The files generated for a model do not depend on what was generated before it in the same session. */
@ExtendWith(InjectionExtension.class)
@InjectWith(SlnRefInjectorProvider.class)
public class GenerationRepeatabilityTest {

    private static final String T4 = "integration/T4/";
    private static final String T5 = "integration/T5/";
    private static final String SIMPLE_ARM_MAPPING = T4 + "SimpleArm/Mapping/";
    private static final String ACROBOT_MAPPING = T4 + "AcrobotControlled/SKO/FullSimulation_Visualisation_Mapping/";

    /** A model name that no stored scenario uses, so any trace of it in another model's files is a leak. */
    private static final String MARKER = "LeakProbe";

    private final List<Path> folders = new ArrayList<>();

    @AfterEach
    void removeFolders() throws Exception {
        for (Path folder : folders) {
            Generation.delete(folder);
        }
    }

    /** Generates each stored scenario, then two models used nowhere else, then each scenario again in reverse order. */
    @Test
    public void testOutputDoesNotDependOnEarlierGenerations() throws Exception {
        List<Scenario> scenarios = storedScenarios();
        Map<String, Map<String, String>> first = new LinkedHashMap<>();
        for (Scenario scenario : scenarios) {
            first.put(scenario.name, scenario.generate());
        }

        for (Scenario probe : probes()) {
            assertTrue(probe.generate().values().stream().anyMatch(text -> text.contains(MARKER)),
                probe.name + " does not carry the marker");
        }

        Collections.reverse(scenarios);
        for (Scenario scenario : scenarios) {
            Map<String, String> expected = first.get(scenario.name);
            Map<String, String> actual = scenario.generate();
            assertEquals(expected.keySet(), actual.keySet(),
                scenario.name + ": the set of files changed after other models were generated");
            for (String file : expected.keySet()) {
                assertEquals(expected.get(file), actual.get(file),
                    scenario.name + ": " + file + " changed after other models were generated");
            }
        }
    }

    /** The C++ scenarios of the integration tests that generate today; the Simple Arm with visualisation and the four-bar linkage do not yet. */
    private List<Scenario> storedScenarios() throws Exception {
        Path simpleArm = InputCheck.valid(TestData.path(T4 + "SKO/expected/SimpleArmSerial.slnRef"));
        Path controlledAcrobot = InputCheck.valid(TestData.path(
            T4 + "AcrobotControlled/SKO/FullSimulation_Visual_Proof/expected/AcrobotControlled.slnRef"));
        Path simpleArmProject = project(simpleArm,
            TestData.path(SIMPLE_ARM_MAPPING + "input/Mapping.pm"), TestData.path(SIMPLE_ARM_MAPPING + "expected/mapping.slnRef"));
        Path acrobotProject = project(
            InputCheck.valid(TestData.path(T5 + "AcrobotControlled/SKO/FullSimulation_Visualisation_Mapping/input/AcrobotControlled.slnRef")),
            TestData.path(ACROBOT_MAPPING + "input/mapping.pm"), TestData.path(ACROBOT_MAPPING + "expected/mapping.slnRef"));

        List<Scenario> scenarios = new ArrayList<>();
        scenarios.add(new Scenario("Simple Arm, standalone", simpleArm, "STANDALONE", false));
        scenarios.add(new Scenario("Simple Arm, full simulation", simpleArm, "FULL_SIMULATION", false));
        scenarios.add(new Scenario("Simple Arm, full simulation with mapping", simpleArmProject, "FULL_SIMULATION_MAPPING", false));
        for (String formulation : List.of("SKO", "CGA", "FEATHERSTONE")) {
            String file = formulation.equals("CGA") ? "acrobot_cga.slnRef" : "acrobot_gravity_only.slnRef";
            scenarios.add(new Scenario("Acrobot (" + formulation + "), standalone with visualisation",
                InputCheck.valid(TestData.path(T5 + "Acrobot/" + formulation + "/standalone_visualisation/input/" + file)),
                "STANDALONE_VISUALISATION", true));
        }
        scenarios.add(new Scenario("Acrobot, full simulation with visualisation",
            InputCheck.valid(TestData.path(T5 + "RobotExamples/Acrobot/SKO/fullSimulation_visualisation/input/acrobot.slnRef")),
            "FULL_SIMULATION_VISUALISATION", true));
        scenarios.add(new Scenario("Controlled Acrobot, full simulation with visualisation", controlledAcrobot,
            "FULL_SIMULATION_VISUALISATION", true));
        scenarios.add(new Scenario("Controlled Acrobot, full simulation with mapping", acrobotProject, "FULL_SIMULATION_MAPPING", true));
        return scenarios;
    }

    /** Copies of the controlled Acrobot and of the Simple Arm with mapping, with every mapping path renamed to the marker. */
    private List<Scenario> probes() throws Exception {
        Path folder = Files.createTempDirectory("physmod-t5-probe");
        folders.add(folder);
        Path controlledAcrobot = folder.resolve("AcrobotControlled.slnRef");
        Files.writeString(controlledAcrobot, Files.readString(TestData.path(
            T4 + "AcrobotControlled/SKO/FullSimulation_Visual_Proof/expected/AcrobotControlled.slnRef"))
            .replace("p_mapping.AcrobotControlled", "p_mapping." + MARKER));

        Path simpleArm = project(TestData.path(T4 + "SKO/expected/SimpleArmSerial.slnRef"),
            TestData.path(SIMPLE_ARM_MAPPING + "input/Mapping.pm"), TestData.path(SIMPLE_ARM_MAPPING + "expected/mapping.slnRef"));
        for (Path file : List.of(simpleArm, Generation.projectOf(simpleArm).resolve("mapping.slnRef"))) {
            Files.writeString(file, Files.readString(file).replace("p_mapping.SimpleArm", "p_mapping." + MARKER));
        }

        return List.of(
            new Scenario("Probe without mapping", controlledAcrobot, "FULL_SIMULATION_VISUALISATION", true),
            new Scenario("Probe with mapping", simpleArm, "FULL_SIMULATION_MAPPING", false));
    }

    private Path project(Path engine, Path mappingModel, Path mappingReferences) throws Exception {
        Path copy = Generation.mappingProject(engine, mappingModel, mappingReferences);
        folders.add(Generation.projectOf(copy));
        return copy;
    }

    /** One engine file with the generation mode and visualisation setting to use for it. */
    private static final class Scenario {
        final String name;
        final Path engine;
        final String mode;
        final boolean visualisation;

        Scenario(String name, Path engine, String mode, boolean visualisation) {
            this.name = name;
            this.engine = engine;
            this.mode = mode;
            this.visualisation = visualisation;
        }

        Map<String, String> generate() throws Exception {
            return Generation.run(engine, mode, visualisation);
        }
    }
}
