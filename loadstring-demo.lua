_G.Polarize_AutoRunDemo = true
local raw = httpget("https://api.github.com/repos/hodvfjcdssdcijjoids-dot/polarize/contents/Polarize.lua?ref=main")
local data = game:GetService("HttpService"):JSONDecode(raw)
loadstring(base64decode((data.content or ""):gsub("%s", "")))()
