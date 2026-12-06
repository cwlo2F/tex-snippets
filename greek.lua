local in_math = require("tex_utils").in_mathzone

local function greek(trigger, command)
  return s(trigger, t(command), { condition = in_math })
end

-- LaTeX Greek letters
-- Triggers are from Greek keyboard.
-- Starting with `v` (for `var`), one gets var letter.

return {}, {
  greek(";a", "\\alpha"),
  greek(";b", "\\beta"),
  greek(";g", "\\gamma"),
  greek(";G", "\\Gamma"),
  greek(";d", "\\delta"),
  greek(";D", "\\Delta"),
  greek(";e", "\\epsilon"),
  greek(";ve", "\\varepsilon"),
  greek(";z", "\\zeta"),
  greek(";h", "\\eta"),
  greek(";q", "\\theta"),
  greek(";vq", "\\vartheta"),
  greek(";Q", "\\Theta"),
  greek(";i", "\\iota"),
  greek(";k", "\\kappa"),
  greek(";vk", "\\varkappa"),
  greek(";l", "\\lambda"),
  greek(";L", "\\Lambda"),
  greek(";m", "\\mu"),
  greek(";n", "\\nu"),
  greek(";c", "\\xi"),
  greek(";C", "\\Xi"),
  greek(";p", "\\pi"),
  greek(";vp", "\\varpi"),
  greek(";P", "\\Pi"),
  greek(";r", "\\rho"),
  greek(";vr", "\\varrho"),
  greek(";s", "\\sigma"),
  greek(";vs", "\\varsigma"),
  greek(";S", "\\Sigma"),
  greek(";t", "\\tau"),
  greek(";u", "\\upsilon"),
  greek(";U", "\\Upsilon"),
  greek(";f", "\\phi"),
  greek(";vf", "\\varphi"),
  greek(";F", "\\Phi"),
  greek(";x", "\\chi"),
  greek(";y", "\\psi"),
  greek(";Y", "\\Psi"),
  greek(";w", "\\omega"),
  greek(";W", "\\Omega"),
}
