# GDAC Minigame Project
A game project where collections of minigames are linked together and increase in difficulty. GDAC members are encouraged to add their own minigames to this project.

## Project Specifications
* Godot Version: 4.7
* Window Size: 1280 x 720

Open `MinigameFramework/project.godot` in Godot to work on the project. Run the project from the editor to get to the main menu.

### Controls
Minigames should be playable with just the mouse. Use the cursor and the mouse buttons in a way that feels intuitive to the player.
* Left Click - `primary`
* Right Click - `secondary`
* Mouse Cursor

The project also has `up`, `down`, `left`, and `right` actions mapped to the keyboard, but don't require them to play your minigame.

## Minigame Contribution Guide
### Examples
[Balloon Popper](./MinigameFramework/minigames/balloon_popper) is an example of a full minigame.

[Test 3D](./MinigameFramework/minigames/test_3d) is an example of a barebones minigame using 3D assets.

### Steps
1. Clone the repository and open `MinigameFramework/project.godot` in Godot 4.7.
2. Create a branch off of `dev` for your minigame, unless you have been told to use a different branch.
3. Create a folder for your minigame in the [minigames folder](./MinigameFramework/minigames/). Give it a proper name and keep your minigame's files in that folder.
4. Create a scene with a `Minigame` root node. This scene will represent your minigame.
5. Add a script that extends `Minigame` and attach it to the root node. The specifications for the `Minigame` class are below.
6. Create a `MinigameInfo` resource and save it as a `.tres` file in your minigame folder. Fill in the name, icon, and your minigame scene. The collection finds these `.tres` files automatically, and the icon appears on the label of a floppy disk.
7. Run the project, open **Minigame Collection**, and select your game to test it. See the checklist below before submitting.
8. Commit and push your changes to your branch. Create a pull request targeting `dev`, unless you have been told to use a different branch.

### Assets
Keep all assets used by your minigame in your minigame's folder, including its icon, images, sounds, and models. The combined size of those assets must be no more than 5 MB.

Some older minigames may not follow these rules. Follow them for new contributions.

### A Simple Minigame
This example wins when the player clicks and loses if time runs out. Attach it to a `Minigame` root node, then create a `MinigameInfo` resource for the scene as described above.

```gdscript
extends Minigame

func start() -> void:
	instruction = "Click!"

func run() -> void:
	if has_ended:
		return
	if Input.is_action_just_pressed("primary"):
		win()
```

### Testing Checklist
* All of your game's assets are in its folder and are no more than 5 MB combined.
* Your game appears in the collection with the right name and icon.
* You can play and win using only the mouse.
* Losing and letting the timer run out both work, and the game moves on afterward.
* The game works when it comes up again in **Play All**, including after the difficulty increases.
* The game is still playable at different difficulty levels. You can temporarily change `starting_difficulty` on the Minigame Collection scene to test this; undo that change before submitting.
* There are no errors in Godot's output when starting, playing, or finishing the game.

Selecting a game in the collection repeats that game until you run out of lives. **Play All** cycles through the collection and increases the difficulty as you play.

## Minigame Class Specifications
The [Minigame class](./MinigameFramework/scripts/minigame.gd) provides the framework for minigames to communicate with the Minigame Manager. A new instance is currently created each time a minigame is played. It's still a good idea to reset your variables in `start()`.

### Exported Variables
These can be edited in the inspector.
* `instruction` - The instruction displayed at the start of the minigame.
* `countdown_time` - Time in seconds until the timer runs out. The player loses if they haven't won. Usually keep this around 5 seconds. Use a positive value: disabling the timer currently prevents the manager from receiving completion.
* `skip_time` - After a win or loss, the timer is shortened to this many seconds if it has more time remaining. Use a positive value.

### Managed Variables
These are managed by the Minigame Manager. Read them when needed, but don't set them yourself.
* `difficulty` - The current difficulty level. Implement how your game scales with it; for example, 2.0 should roughly mean twice as difficult.
* `has_won` - True if the player has won.
* `has_ended` - True after `win()` or `lose()` is called.

### Functions to Override
These are called automatically by the framework.
* `start()` - Called once when the minigame starts.
* `run()` - Called each physics tick, normally 60 times per second. It keeps running after the game ends, so check `has_ended` before accepting more input or changing the result.
* `end()` - Called when `win()` or `lose()` ends the game. Use this to stop input or gameplay if needed.
* `complete()` - Called when the countdown timer finishes, after `end()` and before the manager moves on.

Use `start()` and `run()` instead of overriding `_ready()` and `_physics_process()` where possible. If you do override either of those engine functions, call the parent implementation with `super()` or `super(delta)` so the timer and framework updates still run.

### Callable Functions
* `win()` - Call when the player wins.
* `lose()` - Call when the player loses. This is also called when the timer runs out.

If you override `win()` or `lose()`, call `super()` so the manager can record the result.
