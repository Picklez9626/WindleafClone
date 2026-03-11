"""Add trees along the N/S road and apply cutout shader+script to all trees.
Modifies scenes/main.tscn in-place."""

import re

SCENE_PATH = "C:/Work/New/Hobby/Windleaf/scenes/main.tscn"

# N/S road tree config
TREE_SPACING = 280
TREE_COUNT = 10
TREE_COL_X = 300       # distance from road center (left/right of vertical road)
# North trees start above the E/W road intersection
NORTH_START_Y = -700   # first tree going north
# South trees start below the ancient tree (at Y=720, canopy extends up)
SOUTH_START_Y = 1500   # first tree going south

# Cutout shader/script references
CUTOUT_SHADER_EXT_ID = "8_cutsh"
CUTOUT_SCRIPT_EXT_ID = "9_cutsc"

def generate_ns_tree_nodes():
    """Generate .tscn node entries for trees along the N/S road."""
    nodes = []
    idx = 0

    for i in range(TREE_COUNT):
        y_north = NORTH_START_Y - i * TREE_SPACING
        y_south = SOUTH_START_Y + i * TREE_SPACING

        # North road, right side
        idx += 1
        nodes.append(make_tree_node(f"TreeRow_N_R_{idx}", TREE_COL_X, y_north))
        # North road, left side
        idx += 1
        nodes.append(make_tree_node(f"TreeRow_N_L_{idx}", -TREE_COL_X, y_north))
        # South road, right side
        idx += 1
        nodes.append(make_tree_node(f"TreeRow_S_R_{idx}", TREE_COL_X, y_south))
        # South road, left side
        idx += 1
        nodes.append(make_tree_node(f"TreeRow_S_L_{idx}", -TREE_COL_X, y_south))

    return "\n".join(nodes)


def make_tree_node(name, x, y):
    return f"""[node name="{name}" type="Sprite2D" parent="Objects/Trees"]
position = Vector2({x}, {y})
scale = Vector2(0.5, 0.5)
texture = ExtResource("3_choun")
offset = Vector2(0, -320)
"""


def add_ext_resources(content):
    """Add shader and script ext_resources if not already present."""
    if CUTOUT_SHADER_EXT_ID not in content:
        # Insert after the last ext_resource line
        last_ext = content.rfind("[ext_resource")
        end_of_line = content.index("\n", last_ext) + 1
        shader_line = f'[ext_resource type="Shader" path="res://shaders/tree_cutout.gdshader" id="{CUTOUT_SHADER_EXT_ID}"]\n'
        script_line = f'[ext_resource type="Script" path="res://scripts/tree_cutout.gd" id="{CUTOUT_SCRIPT_EXT_ID}"]\n'
        content = content[:end_of_line] + shader_line + script_line + content[end_of_line:]
    return content


def add_shader_material_subresource(content):
    """Add a ShaderMaterial sub_resource for the cutout shader."""
    sub_id = "ShaderMaterial_cutout"
    if sub_id in content:
        return content, sub_id

    # Find the first [node line to insert before it
    first_node = content.index("\n[node ")
    material_block = f"""
[sub_resource type="ShaderMaterial" id="{sub_id}"]
shader = ExtResource("{CUTOUT_SHADER_EXT_ID}")
shader_parameter/player_pos = Vector2(0, 0)
shader_parameter/cutout_radius = 150.0
shader_parameter/edge_softness = 25.0
shader_parameter/player_behind = false
"""
    content = content[:first_node] + material_block + content[first_node:]
    return content, sub_id


def apply_cutout_to_trees(content, material_id, script_id):
    """Add material and script to all tree Sprite2D nodes."""
    # Pattern: tree nodes under Objects/Trees that are Sprite2D
    # Add script and material lines after the offset line
    lines = content.split("\n")
    result = []
    i = 0
    while i < len(lines):
        result.append(lines[i])
        # Check if this is a tree node (Sprite2D under Objects/Trees)
        if ('parent="Objects/Trees"' in lines[i] and 'type="Sprite2D"' in lines[i]):
            # Find the end of this node block (next empty line or next [node)
            # Add script and material after the last property line
            i += 1
            node_lines = []
            while i < len(lines) and lines[i].strip() != "" and not lines[i].startswith("["):
                node_lines.append(lines[i])
                i += 1

            # Check if script/material already applied
            has_script = any("script" in l for l in node_lines)
            has_material = any("material" in l for l in node_lines)

            for nl in node_lines:
                result.append(nl)

            if not has_material:
                result.append(f'material = SubResource("{material_id}")')
            if not has_script:
                result.append(f'script = ExtResource("{script_id}")')

            continue
        i += 1

    return "\n".join(result)


def main():
    with open(SCENE_PATH, "r") as f:
        content = f.read()

    # 1. Add ext_resources for shader and script
    content = add_ext_resources(content)

    # 2. Add ShaderMaterial sub_resource
    content, mat_id = add_shader_material_subresource(content)

    # 3. Insert N/S tree nodes before the Decorations node
    ns_trees = generate_ns_tree_nodes()
    insert_marker = '[node name="Decorations"'
    content = content.replace(insert_marker, ns_trees + insert_marker)

    # 4. Apply cutout shader/script to all tree sprites
    content = apply_cutout_to_trees(content, mat_id, CUTOUT_SCRIPT_EXT_ID)

    with open(SCENE_PATH, "w") as f:
        f.write(content)

    print(f"Done! Added N/S trees and applied cutout to all trees.")


if __name__ == "__main__":
    main()
