local tex_utils = require("tex_utils")

return {
  s({ trig = "emph" },
    fmta([[\emph{<>}]], { i(1) })
  ),

  s({ trig = "tit" },
    fmta([[\textit{<>}]], { i(1) })
  ),

  s({ trig = "tbf" },
    fmta([[\textbf{<>}]], { i(1) })
  ),

  s({ trig = "tsf" },
    fmta([[\textsf{<>}]], { i(1) })
  ),

  s({ trig = "tsc" },
    fmta([[\textsc{<>}]], { i(1) })
  ),

  s({ trig = "mrm" },
    fmta([[\mathrm{<>}]], { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "mbf" },
    fmta([[\mathbf{<>}]], { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "mbb" },
    fmta([[\mathbb{<>}]], { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "mcal" },
    fmta([[\mathcal{<>}]], { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "mfrak" },
    fmta([[\mathfrak{<>}]], { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),

  s({ trig = "mscr" },
    fmta([[\mathscr{<>}]], { i(1) }),
    { condition = tex_utils.in_mathzone }
  ),
}
