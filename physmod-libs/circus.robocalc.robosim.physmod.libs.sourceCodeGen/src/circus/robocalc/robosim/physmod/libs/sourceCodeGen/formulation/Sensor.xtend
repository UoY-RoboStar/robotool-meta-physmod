package circus.robocalc.robosim.physmod.libs.sourceCodeGen.formulation

import circus.robocalc.robosim.physmod.libs.sourceCodeGen.solutionLib.SolutionRef
import circus.robocalc.robosim.physmod.slnRef.slnRef.SlnRef
import static circus.robocalc.robosim.physmod.libs.sourceCodeGen.libUtils.libUtils.*
import static circus.robocalc.robosim.physmod.libs.sourceCodeGen.formulation.SKO.getInitalValue

// Formulation-agnostic sensor methods: extract joint state for p_mapping output.
class Sensor {

    private static def java.util.regex.Matcher inputBinding(SlnRef solution, String port, String coordinate) {
        val pattern = java.util.regex.Pattern.compile(
            "\\s*\\(\\s*([\\w.]+)\\." + port + "\\s*\\)\\s*\\[\\s*t\\s*==\\s*t\\s*\\]\\s*==\\s*" +
            coordinate + "\\s*\\(\\s*(\\d+)\\s*\\)\\s*")
        val matches = solution.constraints.map[pattern.matcher(value)].filter[matches].toList
        if (matches.size != 1)
            throw new IllegalArgumentException("Expected one " + coordinate + " binding for " + solution.expression.name + "." + port)
        return matches.head
    }

    // Reads theta[i] and outputs to sensor AngleOut.
    static class JointEncoderAngle {
        static def SolutionRef asReference(SolutionRef solution) {
            solution.method = "JointEncoderAngle"
            return solution
        }

        static def String asSolution(SlnRef solution) {
            val exprName = solution.expression.name
            val initial = getInitalValue(exprName, solution.expression.type, solution)

            // Build input declarations from solution inputs
            val inputDecls = new StringBuilder()
            if (solution.inputs !== null) {
                for (input : solution.inputs) {
                    val inputName = input.value.name
                    val inputType = simplifyType(input.value.type)
                    val inputInit = getInitalValue(inputName, input.value.type, solution)
                    inputDecls.append("        ").append(inputName).append(" : ").append(inputType)
                    inputDecls.append(" = ").append(inputInit).append(";\n")
                }
            }

            val binding = inputBinding(solution, "ThetaIn", "theta")
            val sensorVarName = binding.group(1).replace(".", "_") + "_AngleOut"
            val index = binding.group(2)

            '''
            Solution joint_encoder_angle {
                state {
«inputDecls.toString()»                    «exprName» : float = «initial»;
                    «sensorVarName» : float = «initial»;
                }

                computation {
                    «exprName» = theta[«index»];
                    «sensorVarName» = «exprName»;
                }
            }
            '''
        }
    }

    // Reads d_theta[i] and outputs to sensor VelocityOut.
    static class JointEncoderVelocity {
        static def SolutionRef asReference(SolutionRef solution) {
            solution.method = "JointEncoderVelocity"
            return solution
        }

        static def String asSolution(SlnRef solution) {
            val exprName = solution.expression.name
            val initial = getInitalValue(exprName, solution.expression.type, solution)

            // Build input declarations from solution inputs
            val inputDecls = new StringBuilder()
            if (solution.inputs !== null) {
                for (input : solution.inputs) {
                    val inputName = input.value.name
                    val inputType = simplifyType(input.value.type)
                    val inputInit = getInitalValue(inputName, input.value.type, solution)
                    inputDecls.append("        ").append(inputName).append(" : ").append(inputType)
                    inputDecls.append(" = ").append(inputInit).append(";\n")
                }
            }

            val binding = inputBinding(solution, "DThetaIn", "d_theta")
            val sensorVarName = binding.group(1).replace(".", "_") + "_VelocityOut"
            val index = binding.group(2)

            '''
            Solution joint_encoder_velocity {
                state {
«inputDecls.toString()»                    «exprName» : float = «initial»;
                    «sensorVarName» : float = «initial»;
                }

                computation {
                    «exprName» = d_theta[«index»];
                    «sensorVarName» = «exprName»;
                }
            }
            '''
        }
    }
}
