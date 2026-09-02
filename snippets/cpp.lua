local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets("cpp", {
	s("cp", {
		t({
			"#include <bits/stdc++.h>",
			"using namespace std;",
			"",
			"void solve() {",
			"    ",
		}),
		i(1), -- Cursor will start here inside the solve function
		t({
			"",
			"}",
			"",
			"int main() {",
			"    ios::sync_with_stdio(false);",
			"    cin.tie(NULL);",
			"",
			"    int t;",
			"    cin >> t;",
			"    while (t--) {",
			"        solve();",
			"    }",
			"",
			"    return 0;",
			"}",
		}),
	}),
})
