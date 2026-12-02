package circus.robocalc.robosim.physmod.generator.sourceCodeGen.tests.utils;

import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;

import org.eclipse.emf.common.util.URI;
import org.eclipse.emf.ecore.resource.Resource;
import org.eclipse.emf.ecore.resource.ResourceSet;
import org.eclipse.xtext.generator.InMemoryFileSystemAccess;

import com.google.inject.Injector;

import circus.robocalc.robosim.physmod.generator.sourceCodeGen.SolutionRefGenerator;
import circus.robocalc.robosim.physmod.slnRef.SlnRefStandaloneSetup;

/** Runs the code generator in memory on one engine file, as RoboTool does. */
public final class Generation {

    private static final String PREFIX = "DEFAULT_OUTPUT";

    private Generation() {
    }

    /** Returns the text of every file the generator writes for the engine file, by output path. */
    public static Map<String, String> run(Path engine, String mode, boolean visualisation) throws Exception {
        Injector injector = new SlnRefStandaloneSetup().createInjectorAndDoEMFRegistration();
        Resource resource = injector.getInstance(ResourceSet.class)
            .getResource(URI.createFileURI(engine.toAbsolutePath().toString()), true);
        assertTrue(resource.getErrors().isEmpty(), resource.getErrors()::toString);

        Map<String, String> settings = new LinkedHashMap<>();
        settings.put("physmod.generation.mode", mode);
        settings.put("physmod.visualisation.enabled", Boolean.toString(visualisation));
        settings.put("physmod.output.format", "cpp");
        settings.put("physmod.mapping.file", null);
        Map<String, String> previous = new LinkedHashMap<>();
        settings.keySet().forEach(name -> previous.put(name, System.getProperty(name)));
        try {
            settings.forEach(Generation::setProperty);
            InMemoryFileSystemAccess files = new InMemoryFileSystemAccess();
            new SolutionRefGenerator().doGenerate(resource, files, null);
            Map<String, String> texts = new TreeMap<>();
            files.getAllFiles().forEach((path, content) -> texts.put(
                path.startsWith(PREFIX) ? path.substring(PREFIX.length()) : path,
                content instanceof byte[] ? new String((byte[]) content, StandardCharsets.UTF_8) : content.toString()));
            return texts;
        } finally {
            previous.forEach(Generation::setProperty);
        }
    }

    /** Copies an engine file and its two mapping files into a new folder laid out as a RoboTool project, and returns the engine copy. */
    public static Path mappingProject(Path engine, Path mappingModel, Path mappingReferences) throws IOException {
        Path project = Files.createTempDirectory("physmod-t5-mapping");
        Files.copy(mappingReferences, project.resolve("mapping.slnRef"));
        Files.copy(mappingModel, Files.createDirectory(project.resolve("model")).resolve("Mapping.pm"));
        return Files.copy(engine, Files.createDirectory(project.resolve("guidedChoice-gen")).resolve(engine.getFileName()));
    }

    /** Returns the project folder of an engine copy made by mappingProject. */
    public static Path projectOf(Path engine) {
        return engine.getParent().getParent();
    }

    /** Deletes a folder and everything in it. */
    public static void delete(Path folder) throws IOException {
        try (Stream<Path> files = Files.walk(folder)) {
            for (Path file : (Iterable<Path>) files.sorted(Comparator.reverseOrder())::iterator) {
                Files.delete(file);
            }
        }
    }

    private static void setProperty(String name, String value) {
        if (value == null) {
            System.clearProperty(name);
        } else {
            System.setProperty(name, value);
        }
    }
}
