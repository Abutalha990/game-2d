# Door of Doom

A hard troll platformer built in Godot 4.6.2. Reach the exit door in each level. Nothing is as it seems.

## How to Open in Godot

1. Install [Godot 4.6.2 stable](https://godotengine.org/download)
2. Open Godot and click **Import**
3. Browse to this folder and select `project.godot`
4. Click **Import & Edit**

## How to Run

Press **F5** in the Godot editor, or click the **Play** button (top-right).

## Controls

| Action | Keys |
|--------|------|
| Move Left | A / Left Arrow |
| Move Right | D / Right Arrow |
| Jump | W / Up Arrow / Space |
| Restart Level | R |
| Pause | Esc |

## How to Export for Windows

1. In Godot editor: **Project → Export**
2. Click **Add…** → Windows Desktop
3. Set output path and filename (e.g. `DoorOfDoom.exe`)
4. Click **Export Project**

You may need to download export templates the first time: **Editor → Manage Export Templates**.

## How to Add More Levels

1. Create `scripts/levels/Level16.gd`:
```gdscript
extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
    make_floor(688)
    make_kill_floor(760)
    make_platform(400, 500, 200)
    make_door(1150, 650)
    make_player(100, 630)
```

2. Create `scenes/levels/Level16.tscn`:
```
[gd_scene format=3]
[ext_resource type="Script" path="res://scripts/levels/Level16.gd" id="1"]
[node name="Level16" type="Node2D"]
script = ExtResource("1")
```

3. Update `TOTAL_LEVELS` in `scripts/autoload/GameManager.gd`:
```gdscript
const TOTAL_LEVELS := 16
```

## How to Add New Traps

All traps are in `scripts/traps/`. Each is a self-contained class:

- `KillZone` — instant kill on contact (Area2D)
- `SpikeTrap` — static spike visual + kill zone
- `AppearingSpike` — hidden spike that appears when player approaches
- `FallingPlatform` — collapses after player lands on it
- `DisappearingPlatform` — vanishes when player jumps toward it
- `MovingPlatform` — moves back and forth (AnimatableBody2D)
- `MovingWall` — triggered wall that pushes player
- `ReverseControlZone` — reverses left/right controls inside zone
- `GravityZone` — increases jump height inside zone
- `FakeDoor` — door that runs away when approached
- `RealDoor` — the actual exit (can require a wait before safe)
- `TriggerArea` — fires a signal or calls `trigger()` on a target
- `ButtonTrap` — interactive area that activates traps
- `TeleportTrap` — teleports player back unless entering from correct direction
- `InvisibleBlockTrap` — invisible platform that appears mid-jump

All trap helpers are available via `BaseLevel.gd`:
```gdscript
make_platform(x, y, width, height, color)
make_spike_strip(x, y, width, facing_up)
make_falling_platform(x, y, width, delay)
make_moving_platform(x, y, width, dist, speed, horizontal, activate_on_land)
make_reverse_zone(x, y, width, height)
make_gravity_zone(x, y, width, height, multiplier)
make_appearing_spike(x, y, width, trigger_distance, delay)
make_fake_door(x, y)
make_door(x, y, wait_time)
make_button(x, y, label_text)
make_teleport_area(x, y, w, h, teleport_to, safe_direction)
make_invisible_block(x, y, w, h)
make_coin_bait(x, y)
make_label(text, x, y, font_size, color)
```

## Project Structure

```
res://
  scenes/
    main/          TitleScreen.tscn, GameComplete.tscn
    player/        Player.tscn
    levels/        Level1.tscn … Level15.tscn
    ui/            HUD.tscn
    traps/         KillZone.tscn
  scripts/
    autoload/      GameManager.gd
    player/        Player.gd, GameCamera.gd
    levels/        BaseLevel.gd, Level1.gd … Level15.gd
    traps/         (all trap scripts)
    ui/            HUD.gd, PauseMenu.gd, TitleScreen.gd,
                   LevelComplete.gd, GameComplete.gd
```
