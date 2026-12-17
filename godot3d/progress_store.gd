extends RefCounted
const PATH := "user://adventure_v2.cfg"
const SCHEMA := 1
static func load_progress() -> Dictionary:
	var cfg := ConfigFile.new()
	if cfg.load(PATH) != OK:
		return {"collected": {}, "won": false}
	var raw: Variant = cfg.get_value("game", "collected", {})
	var clean := {}
	if raw is Dictionary:
		for id in raw:
			if id is int and id >= 0 and id < 10 and raw[id] == true:
				clean[id] = true
	return {"collected": clean, "won": clean.size() == 10 and cfg.get_value("game", "won", false) == true}
static func save_progress(collected: Dictionary, won: bool) -> Error:
	var cfg := ConfigFile.new()
	cfg.set_value("meta", "schema", SCHEMA)
	cfg.set_value("game", "collected", collected)
	cfg.set_value("game", "won", won)
	return cfg.save(PATH)
