package circus.robocalc.robosim.physmod.libs.guidedChoice.formulation

import circus.robocalc.robosim.physmod.libs.guidedChoice.solutionLib.SolutionRef
import java.util.regex.Pattern
import org.eclipse.xtend.lib.annotations.Data

class Sensor_gen {
    static val angle = new EncoderOutput("AngleOut", "ThetaIn", "theta", "JointEncoderAngle")
    static val velocity = new EncoderOutput("VelocityOut", "DThetaIn", "d_theta", "JointEncoderVelocity")
    public static val jointEncoder = #[angle, velocity]

    static class JointEncoderAngle {
        static def SolutionRef asReference(SolutionRef solution) {
            return angle.asReference(solution)
        }
    }

    static class JointEncoderVelocity {
        static def SolutionRef asReference(SolutionRef solution) {
            return velocity.asReference(solution)
        }
    }

    @Data static class EncoderOutput {
        String port
        String input
        String coordinate
        String method

        private def SolutionRef asReference(SolutionRef solution) {
            val binding = Pattern.compile("\\(([\\w.]+)\\." + input + "\\)\\[t==t\\]==" + coordinate +
                "(?:\\((\\d+)\\)|\\[(\\d+)\\])")
            val matches = solution.constraints?.map[binding.matcher(replaceAll("\\s+", ""))]?.filter[matches]?.toList
            if (matches === null || matches.size != 1)
                throw new IllegalArgumentException("Expected one " + coordinate + " binding for " + solution.expression.name)
            val match = matches.head
            val path = match.group(1)
            val index = match.group(2) ?: match.group(3)
            val initial = " (" + solution.expression.name + ") [ t == 0] ==" + coordinate + "[" + index + "]"
            val reading = " (" + path + "." + port + ") [ t == t] ==" + path + "." + input

            solution.method = "Sensor::" + method
            solution.iteration = solution.iteration + 1
            solution.iterations = 1
            if (!solution.constraints.contains(initial)) solution.constraints.add(0, initial)
            if (!solution.constraints.contains(reading)) solution.constraints.add(reading)
            return solution
        }
    }
}
