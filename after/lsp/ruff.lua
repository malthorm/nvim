return {
	on_attach = function(client, _)
		client.server_capabilities.hoverProvider = false
	end,
	init_options = {
		settings = {
			configuration = {
				lint = {
					["extend-ignore"] = { "F401", "F841" },
				},
			},
		},
	},
	capabilities = {
		general = {
			positionEncodings = { "utf-16" },
		},
	},
}
