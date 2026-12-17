extends RefCounted
const PATH := "user://adventure_v2.cfg"
const SCHEMA := 1
static func load_progress() -> Dictionary:
	var cfg := ConfigFile.new()
	if cfg.load(PATH) != OK:
		return {"collected": {}, "won": false, "greeted": false, "garden_stage": 0}
	var raw: Variant = cfg.get_value("game", "collected", {})
	var clean := {}
	if raw is Dictionary:
		for id in raw:
			if id is int and id >= 0 and id < 10 and raw[id] == true:
				clean[id] = true
	return {"collected": clean, "won": clean.size() == 10 and cfg.get_value("game", "won", false) == true, "greeted": cfg.get_value("game", "greeted", false) == true, "garden_stage": clampi(int(cfg.get_value("game", "garden_stage", 0)), 0, 3)}
static func save_progress(collected: Dictionary, won: bool, greeted: bool = false, garden_stage: int = 0) -> Error:
	var cfg := ConfigFile.new()
	cfg.set_value("meta", "schema", SCHEMA)
	cfg.set_value("game", "collected", collected)
	cfg.set_value("game", "won", won)
	cfg.set_value("game", "greeted", greeted)
	cfg.set_value("game", "garden_stage", garden_stage)
	return cfg.save(PATH)
