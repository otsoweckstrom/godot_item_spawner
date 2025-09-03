# Godot 3D Cabin Project

This project sets up a 3D room (house, cabin, or living room) as the base scene, where we can dynamically spawn objects inside. Later, this can be extended with procedural generation and AI-driven 3D models.

---

## 📂 Folder Structure

/project-root
│ claude.md # This guide
│ project.godot # Godot project file
│
├── /scenes # Main scenes for levels and rooms
│ ├── Main.tscn # Entry scene (loads the cabin + spawner)
│ └── CabinRoom.tscn # The 3D environment (living room / cabin)
│
├── /objects # Spawnable objects
│ ├── Chair.tscn
│ ├── Table.tscn
│ ├── Vase.tscn
│ └── ...more
│
├── /scripts # GDScript files
│ ├── Spawner.gd # Handles object spawning
│ ├── ObjectController.gd # (optional) grab/move objects
│ └── Player.gd # (optional) first-person/third-person controller
│
├── /assets # Raw 3D models, textures, audio
│ ├── models/
│ │ └── cabin_room.glb
│ └── textures/
│ └── wood_floor.png
│
└── /ui # Menus, buttons, and HUD
└── SpawnMenu.tscn

markdown
Copy code

---

## 🚀 Setup Steps

1. **Environment**

   - Download/import a free 3D model of a cabin or living room (GLTF/GLB/OBJ).
   - Place it under `/assets/models/`.
   - Create a new scene `CabinRoom.tscn` → add the mesh + collisions → save under `/scenes/`.

2. **Main Scene**

   - Create `Main.tscn`.
   - Add `CabinRoom.tscn` as a child.
   - Add a `Node3D` called `Spawner` (script will go here).

3. **Spawner Script** (`/scripts/Spawner.gd`)

   - Holds a list of objects (scenes) to spawn.
   - Spawns them at marker points or random positions in the room.

   Example stub:

   ```gdscript
   extends Node3D

   @export var spawnables : Array[PackedScene]
   @export var spawn_points : Array[NodePath]

   func _ready():
       print("Spawner ready with %d objects" % spawnables.size())

   func spawn_random():
       if spawnables.is_empty():
           return
       var obj = spawnables[randi() % spawnables.size()].instantiate()
       var point = get_node(spawn_points[randi() % spawn_points.size()])
       obj.global_transform.origin = point.global_transform.origin
       get_parent().add_child(obj)
   Test Objects
   ```

Create Chair.tscn and Table.tscn under /objects/.

Add them to the Spawner’s spawnables list in the inspector.

Controls

In Main.tscn, add an input action (e.g., "spawn") → press Space.

Call Spawner.spawn_random() when pressed.
