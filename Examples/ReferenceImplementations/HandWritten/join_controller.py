#!/usr/bin/env python3
"""Joins the C code that RoboTool generates for a RoboSim model into one file and inserts the bridge lines.

Usage: join_controller.py <generated C folder> <model> <bridge file> <entry function> <output file>

  <generated C folder>  the code-gen/C folder written by "Generate C code"; it holds <model>/ and <model>-gen/
  <model>               the name of the .rst file, for example SimPickPlace
  <bridge file>         the manual lines, in three blocks that each start with a "// MANUAL:" comment:
                        the include, the lines that replace the terminal input of the control function,
                        and the lines that replace its terminal output
  <entry function>      the new name of main, because the orchestrator owns main
  <output file>         the joined file, for example src/PickPlace.c

Example, from this folder:
  python3 join_controller.py <project>/code-gen/C SimPickPlace SimpleArm/controller_bridge.c \\
      pickplace_main SimpleArm/src/PickPlace.c
"""
import re
import sys
from pathlib import Path


def strip_literals(line):
    """The line without string and character literals, so that braces inside them are not counted."""
    return re.sub(r'"(\\.|[^"\\])*"|\'(\\.|[^\'\\])*\'', '', line)


def block_end(lines, start):
    """The index of the line that closes the block opened on line `start`."""
    depth = 0
    for i in range(start, len(lines)):
        code = strip_literals(lines[i])
        depth += code.count('{') - code.count('}')
        if depth == 0:
            return i
    raise SystemExit(f"No closing brace for: {lines[start].strip()}")


def find(lines, pattern, start=0, end=None):
    """The index of the only line in lines[start:end] that matches the pattern."""
    end = len(lines) if end is None else end
    found = [i for i in range(start, end) if re.search(pattern, lines[i])]
    if len(found) != 1:
        raise SystemExit(f"Expected one line matching {pattern!r}, found {len(found)}")
    return found[0]


def indent_of(line):
    return re.match(r'\s*', line).group()


def indented(block, indent):
    return [indent + line if line else line for line in block]


def read_bridge(path):
    """The three blocks of manual lines; each block starts with its "// MANUAL:" comment."""
    blocks = []
    for line in path.read_text().splitlines():
        if line.startswith('// MANUAL:'):
            blocks.append([])
        if blocks:
            blocks[-1].append(line)
    if len(blocks) != 3:
        raise SystemExit(f"{path} must hold three '// MANUAL:' blocks, found {len(blocks)}")
    for block in blocks:
        while not block[-1]:
            block.pop()
    return blocks


def main():
    if len(sys.argv) != 6:
        raise SystemExit(__doc__)
    generated, model, bridge, entry, output = sys.argv[1:]
    generated = Path(generated)
    include_block, input_block, output_block = read_bridge(Path(bridge))

    # One file: the two headers, then the platform-independent code, the platform-dependent code and main
    parts = [
        generated / f"{model}-gen" / "include" / f"{model}_PI.h",
        generated / model / "include" / f"{model}_PD.h",
        generated / f"{model}-gen" / "src" / f"{model}_PI.c",
        generated / model / "src" / f"{model}_PD.c",
        generated / model / "src" / "main.c",
    ]
    own_include = re.compile(rf'#include "{re.escape(model)}_P[ID]\.h"')
    lines = []
    for part in parts:
        lines += [line for line in part.read_text().splitlines() if not own_include.match(line)]

    # The include goes after the system includes
    last_include = max(i for i, line in enumerate(lines) if line.startswith('#include <'))
    lines[last_include + 1:last_include + 1] = [''] + include_block

    # In the control function, the terminal input and output are replaced by the bridge lines
    control = find(lines, r'^void \*control\(void \*arg\) \{')
    control_end = block_end(lines, control)
    input_loop = find(lines, r'while \(!inputdone\) \{', control, control_end)
    input_end = block_end(lines, input_loop)
    lines[input_loop + 1:input_end] = indented(input_block, indent_of(lines[input_loop]) + '\t')

    control_end = block_end(lines, control)
    output_loop = find(lines, r'while \(!outputdone\) \{', control, control_end)
    output_end = block_end(lines, output_loop)
    first_print = min(i for i in range(output_loop, output_end) if re.match(r'\s*if \(_output_\.type ==', lines[i]))
    lines[first_print:output_end] = indented(output_block, indent_of(lines[output_loop]) + '\t')

    # main is renamed and returns a status, because the orchestrator calls it and reads the result
    entry_line = find(lines, r'^int main\(int argc, char\* argv\[\]\) \{')
    entry_end = block_end(lines, entry_line)
    lines[entry_end:entry_end] = ['\t// MANUAL: the orchestrator reads this status', '\treturn 0;']
    lines[entry_line:entry_line + 1] = [
        '// MANUAL: renamed from main, which the orchestrator owns',
        f'int {entry}(int argc, char* argv[]) {{',
    ]

    header = (f"// Generated by RoboTool from {model}.rst and joined into one file by join_controller.py; "
              "the lines under MANUAL comments are added by hand.")
    Path(output).write_text('\n'.join([header] + lines) + '\n')


if __name__ == '__main__':
    main()
