return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`Psykernautics` encountered an error loading the Darktide Mod Framework.")

		new_mod("Psykernautics", {
			mod_script       = "Psykernautics/scripts/mods/Psykernautics/Psykernautics",
			mod_data         = "Psykernautics/scripts/mods/Psykernautics/Psykernautics_data",
			mod_localization = "Psykernautics/scripts/mods/Psykernautics/Psykernautics_localization",
		})
	end,
	packages = {},
}
