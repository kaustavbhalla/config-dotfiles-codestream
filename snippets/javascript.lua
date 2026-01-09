local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets("javascript", {
	-- Express app
	s("express", {
		t({
			"const express = require('express');",
			"const app = express();",
			"",
			"app.use(express.json());",
			"",
			"app.get('/', (req, res) => {",
			"  res.send('Hello World');",
			"});",
			"",
			"app.listen(3000, () => {",
			"  console.log('Server running on port 3000');",
			"});",
		}),
	}),

	-- Express route
	s("route", {
		t({
			"router.get('",
		}),
		i(1, "/path"),
		t({
			"', async (req, res) => {",
			"  try {",
			"    ",
		}),
		i(2),
		t({
			"",
			"    res.json({ success: true });",
			"  } catch (err) {",
			"    res.status(500).json({ error: err.message });",
			"  }",
			"});",
		}),
	}),
})
