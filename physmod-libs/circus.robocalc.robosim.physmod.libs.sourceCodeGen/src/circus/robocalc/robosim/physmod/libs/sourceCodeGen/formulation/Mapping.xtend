package circus.robocalc.robosim.physmod.libs.sourceCodeGen.formulation

import java.util.ArrayList
import java.util.regex.Pattern
import circus.robocalc.robosim.physmod.slnRef.slnRef.SlnRef
import static circus.robocalc.robosim.physmod.libs.sourceCodeGen.libUtils.libUtils.*
import static circus.robocalc.robosim.physmod.libs.sourceCodeGen.formulation.SKO.getInitalValue

// Formulation-agnostic mapping methods: actuator inputs and sensor outputs through p_mapping.
class Mapping {
static class PlatformMapping{
static def actuatorBindings(SlnRef solution) {
    val pattern = Pattern.compile("\\(\\s*" + Pattern.quote(solution.expression.name) + "\\s*\\(\\s*(\\d+)\\s*\\)\\s*\\)\\s*\\[\\s*t\\s*==\\s*t\\s*\\]\\s*==\\s*(.+)")
    val bindings = new java.util.ArrayList<Pair<Integer, String>>()
    for (constraint : solution.constraints) {
        val match = pattern.matcher((constraint.value as String).trim)
        if (match.find) {
            bindings.add(Integer.parseInt(match.group(1)) -> match.group(2).replaceAll("\\s+", ""))
        }
    }
    return bindings
}

static def String asSolution(SlnRef solution) {

    // Determine vector length from type or actuator constraints
    var vecLength = -1

    // Try parsing from type: "vector(real, N)" -> N
    val typePattern = Pattern.compile("vector\\s*\\(\\s*[^,]+\\s*,\\s*(\\d+)\\s*\\)")
    val typeMatcher = typePattern.matcher(solution.expression.type)
    if (typeMatcher.find()) {
        vecLength = Integer.parseInt(typeMatcher.group(1).trim)
    }

    // Look for actuator path constraints and determine max index if type parsing failed
    // Use the expression name from the solution (e.g., "u", "tau") to match constraints
    val exprName = solution.expression.name
    val actuatorAssignments = new java.util.ArrayList<String>()
    val actuatorInputs = new java.util.LinkedHashSet<String>()
    val proofConstraints = new java.util.ArrayList<String>()
    var maxActuatorIndex = 0
    for (binding : actuatorBindings(solution)) {
        val index = binding.key
        val varName = cleanPlatformMappingPath(binding.value).replace(".", "_")
        actuatorInputs.add(varName)
        actuatorAssignments.add('''subvector(«exprName»)(«index»,1) = «varName»;''')
        proofConstraints.add(exprName + "(" + index + ") == " + varName + ";")
        maxActuatorIndex = Math.max(maxActuatorIndex, index)
    }

    // If type parsing failed, use max actuator index; fallback to 2
    if (vecLength <= 0) {
        vecLength = if (maxActuatorIndex > 0) maxActuatorIndex else 2
    }

    // Use the IC_value from getInitalValue - it will handle conversion properly
    val IC_value = getInitalValue(solution.expression.name,solution.expression.type, solution)

    // Generate computation block with actuator assignments or fallback to placeholder
    val computationBody = if (!actuatorAssignments.isEmpty) {
        actuatorAssignments.join("\n        ")
    } else {
        "skip;"
    }

    // Generate input declarations for actuator variables
    val actuatorInputDecls = if (!actuatorInputs.isEmpty) {
        actuatorInputs.map[varName | varName + " : float = 0.0;"].join("\n            ")
    } else {
        ""
    }

    val proofBlock = if (!proofConstraints.isEmpty) {
        '''
        proof {
            // Interface mapping constraints: actuator inputs to tau vector
            «proofConstraints.join("\n            ")»
        }'''
    } else {
        ""
    }

    return '''
    Solution temp {
        state{ «solution.expression.name» : «simplifyType(solution.expression.type)» = «IC_value»;
            «actuatorInputDecls»
        }

        functions {
            function zeroMat(rows: int, cols: int):mat() {
                for (i: int in range(0, rows, 1)) {
                    for (j: int in range(0, cols, 1)) {
                        zeroMat[i,j] == 0
                    }
                }
            }

            function zeroVec(size: int):vec() {
                for (i: int in range(0, size, 1)) {
                    zeroVec[i] == 0
                }
            }
        }

        computation{«computationBody»}
        «proofBlock»
    }
    '''
}


}

static def String cleanPlatformMappingPath(String originalPath) {
    if (originalPath === null) {
        return ""
    }
    // Normalize whitespace and adjust known subsystem names
    var cleaned = originalPath.replaceAll("\\s+", "")
    // Replace SimpleArmSerial with SimpleArm to match runtime mapping struct
    cleaned = cleaned.replaceFirst("^p_mapping\\.SimpleArmSerial\\.", "p_mapping.SimpleArm.")
    return cleaned
}

/**
 * SensorOutputMapping method for sensor output mappings (p_mapping outputs).
 *
 * Parses constraints like:
 *   (p_mapping.AcrobotControlled.BaseLink.ShoulderEncoder.AngleOut) [t == t] == theta(0)
 *   (p_mapping.AcrobotControlled.BaseLink.ShoulderEncoder.VelocityOut) [t == t] == d_theta(0)
 *
 * Generates code that populates sensor output fields from physics state variables.
 */
static class SensorOutputMapping {
    static def sensorBindings(SlnRef solution) {
        // Parse sensor output constraints: (p_mapping.path.OutputVar) [t == t] == stateVar(index)
        // These constraints document the relationship between sensor outputs and state variables.
        // The actual mapping to p_mapping struct is handled by platform_mapping_adapter.cpp
        val sensorPattern = Pattern.compile("\\(\\s*([^)]+)\\s*\\)\\s*\\[\\s*t\\s*==\\s*t\\s*\\]\\s*==\\s*(.+)")
        val bindings = new ArrayList<Pair<String, String>>()

        for (constraint : solution.constraints) {
            val text = (constraint.value as String).trim
            val m = sensorPattern.matcher(text)
            if (m.find()) {
                val outputPath = m.group(1).trim   // e.g. "p_mapping.AcrobotControlled.BaseLink.ShoulderEncoder.AngleOut"
                val stateExprRaw = m.group(2).trim    // e.g. "theta(0)"
                // Convert slnRef notation theta(0) to solutionDSL notation theta[0]
                val stateExpr = convertToSolutionDSLSyntax(stateExprRaw)

                // Store the mapping for documentation/proof purposes
                if (outputPath.startsWith("p_mapping.")) {
                    val cleanedPath = cleanSensorOutputPath(outputPath)
                    bindings.add(cleanedPath -> stateExpr)
                }
            }
        }

        return bindings
    }

    static def sensorOutputs(SlnRef solution) {
        val outputs = new java.util.LinkedHashMap<String, String>()
        for (binding : sensorBindings(solution)) outputs.put(binding.key, binding.value)
        return outputs
    }

    static def boolean hasRecordPayload(SlnRef solution) {
        val type = solution.expression.type
        type.matches("[a-zA-Z_][a-zA-Z_0-9]*") && !#["real", "float", "int", "bool", "boolean", "nat", "Null"].contains(type)
    }

    static def String asSolution(SlnRef solution) {
        val bindings = sensorBindings(solution)
        // Generate proof block constraints documenting sensor output relationships
        // The actual p_mapping population is done by platform_mapping_adapter.cpp
        val proofConstraints = new java.util.ArrayList<String>()
        for (entry : bindings) {
            val outputPath = entry.key
            val stateExpr = entry.value
            // Document the relationship: sensor_output == state_expression
            proofConstraints.add("// " + outputPath + " == " + stateExpr)
        }

        val proofBlock = if (!proofConstraints.isEmpty) {
            '''
            proof {
                // Sensor output mapping constraints (documentation only)
                // Actual mapping to p_mapping struct is in platform_mapping_adapter.cpp
                «proofConstraints.join("\n            ")»
            }'''
        } else {
            ""
        }

        // Generate minimal Solution block - no computation needed since adapter handles mapping
        return '''
        Solution sensor_outputs {
            «IF hasRecordPayload(solution)»
            datatypes { «solution.expression.type» { «solution.inputs.map[value.name + " : " + (if (value.type == "boolean") "bool" else simplifyType(value.type))].join("; ")» } }
            state{ «solution.expression.name» : «solution.expression.type»;
            «ELSE»
            state{ «solution.expression.name» : «simplifyType(solution.expression.type)» = 0;
            «ENDIF»
            }

            computation{
                // Sensor output mapping: theta/d_theta are already computed
                // The platform_mapping_adapter.cpp copies these to p_mapping struct
                skip;
            }
            «proofBlock»
        }
        '''
    }

    static def String cleanSensorOutputPath(String originalPath) {
        if (originalPath === null) {
            return ""
        }
        // Normalize whitespace
        var cleaned = originalPath.replaceAll("\\s+", "")
        return cleaned
    }

    /**
     * Converts slnRef notation to solutionDSL notation.
     * Transforms vector access from parenthesis notation varName(index) to bracket notation varName[index].
     * This is necessary because slnRef uses varName(N) but solutionDSL expects varName[N] for array access.
     * Handles any variable name (theta, d_theta, tau, etc.).
     */
    static def String convertToSolutionDSLSyntax(String expr) {
        if (expr === null) {
            return ""
        }
        // Convert any identifier followed by (number) to identifier[number]
        // Pattern: word_chars followed by (digits) -> word_chars[digits]
        return expr.replaceAll("([a-zA-Z_][a-zA-Z0-9_]*)\\((\\d+)\\)", "$1[$2]")
    }
}

}
