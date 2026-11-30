extends SceneTree
## Minimal dependency-free foundation checks. No rules or gameplay yet.
var _checks: int = 0
var _failures: int = 0

func _initialize() -> void:
	call_deferred("_run")

func _check(condition: bool, description: String) -> void:
	_checks += 1
	if condition:
		print("PASS: ", description)
	else:
		_failures += 1
		printerr("FAIL: ", description)

func _run() -> void:
	var version: Dictionary = Engine.get_version_info()
	_check(version.get("major") == 4 and version.get("minor") == 7 and version.get("patch") == 2 and version.get("status") == "stable", "pinned engine 4.7.2 stable")
	_check(ProjectSettings.get_setting("application/config/name") == "American Game Night", "application identity")
	_check(ProjectSettings.get_setting("rendering/renderer/rendering_method") == "gl_compatibility", "compatibility renderer")
	_check(ProjectSettings.get_setting("application/run/main_scene") == "res://ui/shell/main.tscn", "main scene configured")
	var scene: PackedScene = load("res://ui/shell/main.tscn") as PackedScene
	_check(scene != null, "main scene loads")
	if scene != null:
		var shell: Node = scene.instantiate()
		root.add_child(shell)
		await process_frame
		_check(shell is Control, "responsive Control root")
		var title: Label = shell.get_node_or_null("Center/Content/Title") as Label
		var status: Label = shell.get_node_or_null("Center/Content/Availability") as Label
		_check(title != null and title.text == "American Game Night", "title shown")
		_check(status != null and status.text.contains("No games available yet"), "unimplemented games not advertised as playable")
		shell.queue_free()
		await process_frame
	_check(FileAccess.file_exists("res://export_presets.cfg"), "export presets present")
	print("FOUNDATION TESTS: ", _checks, " checks; ", _failures, " failures")
	quit(0 if _checks >= 9 and _failures == 0 else 1)
