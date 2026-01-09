local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets("python", {
	-- Flask app
	s("flask", {
		t({
			"from flask import Flask, jsonify, request",
			"",
			"app = Flask(__name__)",
			"",
			"@app.route('/', methods=['GET'])",
			"def home():",
			"    return jsonify({'message': 'Hello World'})",
			"",
			"if __name__ == '__main__':",
			"    app.run(debug=True)",
		}),
	}),
})
