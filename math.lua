local tex_utils = require("tex_utils")

return {
  -- mathzone
  s({ trig = "mk", dscr = "Inline Math", snippetType = "autosnippet" },
    fmta("\\(<>\\)", { i(1) }),
    { condition = tex_utils.in_text }
  ),
  s({ trig = "dm", dscr = "Display Math", snippetType = "autosnippet" },
    fmta("\\[\n<>\n\\]", { i(1) }),
    { condition = tex_utils.in_text }
  ),

  -- math

  s({ trig = "inn", snippetType = "autosnippet" },
    { t("\\in") },
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "**", snippetType = "autosnippet" },
    { t("\\cdot") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "xx", snippetType = "autosnippet" },
    { t("\\times") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "//", snippetType = "autosnippet" },
    fmta(
      "\\frac{<>}{<>}",
      { i(1), i(2) }
    ),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "sq", dscr = "sqrt" },
    fmta("\\sqrt{<>}", { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "sqo", dscr = "sqrt" },
    fmta("\\sqrt[<>]{<>}", { i(1, "3"), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "sr", wordTrig = false },
    { t("^{2}") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "cb", wordTrig = false },
    { t("^{3}") },
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "td", wordTrig = false },
    fmta("^{<>}", { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "^^", wordTrig = false, snippetType = "autosnippet" },
    fmta("^{<>}", { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "sd", wordTrig = false },
    fmta("_{<>}", { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "__", wordTrig = false, snippetType = "autosnippet" },
    fmta("_{<>}", { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "hat" },
    fmta("\\hat{<>}", { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "(%d+)o", regTrig = true, wordTrig = false, snippetType = "autosnippet" },
    fmta("<>^{\\circ}", { f(function(_, snip) return snip.captures[1] end) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "dint" },
    fmta("\\int_{<>}^{<>}", { i(1), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "dsum" },
    fmta("\\sum_{<>}^{<>}", { i(1), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "dprod" },
    fmta("\\prod_{<>}^{<>}", { i(1), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "dand" },
    fmta("\\bigwedge_{<>}^{<>}", { i(1), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "dor" },
    fmta("\\bigvee_{<>}^{<>}", { i(1), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "dcup" },
    fmta("\\bigcup_{<>}^{<>}", { i(1), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "dcap" },
    fmta("\\bigcap_{<>}^{<>}", { i(1), i(2) }),
    { condition = tex_utils.in_mathzone }
  ),

  -- arrows
  s({ trig = "->", snippetType = "autosnippet" },
    { t("\\to") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "!>", snippetType = "autosnippet" },
    { t("\\mapsto") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "c>", snippetType = "autosnippet" },
    { t("\\hookrightarrow") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "ar", snippetType = "autosnippet" },
    fmta("\\arrow[<>]", { i(1) }),
    { condition = function() return tex_utils.in_env("tikzcd") end }
  ),

  -- amsmath matrices
  s({ trig = "([pbBvV])mat", regTrig = true },
    fmta(
      "\\begin{<kind>matrix} <> \\end{<kind>matrix}",
      {
        kind = l(l.CAPTURE1),
        i(1),
      }
    ),
    { condition = tex_utils.in_mathzone }
  ),

  -- Sets
  s({ trig = "OO", snippetType = "autosnippet" },
    { t("\\emptyset") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "NN", snippetType = "autosnippet" },
    { t("\\mathbb{N}") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "ZZ", snippetType = "autosnippet" },
    { t("\\mathbb{Z}") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "QQ", snippetType = "autosnippet" },
    { t("\\mathbb{Q}") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "RR", snippetType = "autosnippet" },
    { t("\\mathbb{R}") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "CC", snippetType = "autosnippet" },
    { t("\\mathbb{C}") },
    { condition = tex_utils.in_mathzone }
  ),
  s({ trig = "SS", snippetType = "autosnippet" },
    { t("\\mathbb{S}") },
    { condition = tex_utils.in_mathzone }
  ),

}
