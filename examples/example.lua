local Polarize = _G.Polarize

if not Polarize then
    warn("[ExampleUI] Run Polarize.lua before this file.")
    return
end

if _G.MatchaExampleUI then
    pcall(function()
        _G.MatchaExampleUI:Destroy()
    end)
end

local Library = Polarize.new({
    Name = "Matcha Example",
    Theme = "Dark",
    SaveConfig = true,
    ConfigFolder = "MatchaExample"
})

_G.MatchaExampleUI = Library

local Window = Library:CreateWindow({
    Title = "MATCHA",
    Subtitle = "Drawing UI Library Example",
    Size = Vector2.new(820, 520)
})

local HomeTab = Window:CreateTab({ Name = "Home" })
local ControlsTab = Window:CreateTab({ Name = "Controls" })
local FlyTab = Window:CreateTab({ Name = "Fly Demo" })
local SettingsTab = Window:CreateTab({ Name = "Settings" })

local Welcome = HomeTab:CreateSection({ Name = "Welcome" })
local Status = HomeTab:CreateSection({ Name = "Status" })

Welcome:CreateParagraph({
    Title = "Polarize",
    Content = "This is a clean example interface using the documented Matcha Drawing API."
})

Welcome:CreateButton({
    Name = "Send Notification",
    Callback = function()
        Library:Notify({
            Title = "Hello",
            Content = "Notifications are working.",
            Duration = 4
        })
    end
})

Status:CreateLabel({
    Name = "Loaded: yes"
})

Status:CreateLabel({
    Name = "Config: workspace JSON"
})

local Toggles = ControlsTab:CreateSection({ Name = "Toggles" })
local Values = ControlsTab:CreateSection({ Name = "Values" })
local Inputs = ControlsTab:CreateSection({ Name = "Inputs" })

Toggles:CreateToggle({
    Name = "Enable feature",
    Flag = "EnableFeature",
    Default = false,
    Callback = function(Value)
        print("Enable feature:", Value)
    end
})

Toggles:CreateToggle({
    Name = "Compact mode",
    Flag = "CompactMode",
    Default = true,
    Callback = function(Value)
        print("Compact mode:", Value)
    end
})

Values:CreateSlider({
    Name = "Volume",
    Flag = "Volume",
    Min = 0,
    Max = 100,
    Default = 50,
    Increment = 5,
    Callback = function(Value)
        print("Volume:", Value)
    end
})

Values:CreateSlider({
    Name = "Opacity",
    Flag = "Opacity",
    Min = 0,
    Max = 100,
    Default = 85,
    Increment = 1,
    Callback = function(Value)
        print("Opacity:", Value)
    end
})

Inputs:CreateDropdown({
    Name = "Mode",
    Flag = "Mode",
    Options = { "Default", "Focused", "Relaxed", "Custom" },
    Default = "Default",
    MultiSelect = false,
    Callback = function(Value)
        print("Mode:", Value)
    end
})

Inputs:CreateDropdown({
    Name = "Enabled modules",
    Flag = "EnabledModules",
    Options = { "Logger", "Overlay", "Notifier", "Autosave" },
    MultiSelect = true,
    Callback = function(Values)
        for Name, Enabled in pairs(Values) do
            print("Module:", Name, Enabled)
        end
    end
})

Inputs:CreateTextbox({
    Name = "Profile name",
    Flag = "ProfileName",
    Placeholder = "Type a name...",
    Default = "Default",
    Callback = function(Text)
        print("Profile:", Text)
    end
})

local FlyState = {
    Enabled = false,
    Speed = 50
}

local FlyControls = FlyTab:CreateSection({ Name = "Fly Controls" })
local FlyStatus = FlyTab:CreateSection({ Name = "Status" })

local FlyToggle

FlyToggle = FlyControls:CreateToggle({
    Name = "Fly enabled",
    Flag = "FlyDemoEnabled",
    Default = false,
    Callback = function(Value)
        FlyState.Enabled = Value
        print("Fly demo:", Value and "ON" or "OFF")

        Library:Notify({
            Title = "Fly Demo",
            Content = Value and "Demo fly state enabled." or "Demo fly state disabled.",
            Duration = 3
        })
    end
})

FlyControls:CreateSlider({
    Name = "Fly speed",
    Flag = "FlyDemoSpeed",
    Min = 10,
    Max = 150,
    Default = 50,
    Increment = 5,
    Callback = function(Value)
        FlyState.Speed = Value
        print("Fly demo speed:", Value)
    end
})

FlyControls:CreateKeybind({
    Name = "Toggle fly demo",
    Flag = "FlyDemoToggleKey",
    Default = "F",
    Callback = function()
        FlyToggle:Set(not FlyToggle:Get())
    end
})

FlyStatus:CreateParagraph({
    Title = "Safe Test Panel",
    Content = "This panel tests toggle, slider, keybind, notifications, config, and callbacks without moving a character."
})

FlyStatus:CreateButton({
    Name = "Print Fly Demo State",
    Callback = function()
        print("Fly demo enabled:", FlyState.Enabled)
        print("Fly demo speed:", FlyState.Speed)
    end
})

local Theme = SettingsTab:CreateSection({ Name = "Theme" })
local Config = SettingsTab:CreateSection({ Name = "Config" })
local Keys = SettingsTab:CreateSection({ Name = "Keybinds" })

Theme:CreateDropdown({
    Name = "Theme preset",
    Flag = "ThemePreset",
    Options = { "Dark", "Emerald", "Slate", "Midnight", "Rose", "Amber", "Aqua", "Mono" },
    Default = "Dark",
    Callback = function(Value)
        Library:SetTheme(Value)
        Library:Notify({
            Title = "Theme",
            Content = "Theme changed to " .. tostring(Value),
            Duration = 3
        })
    end
})

Theme:CreateColorPicker({
    Name = "Sample color",
    Flag = "SampleColor",
    Default = Color3.fromRGB(147, 112, 255),
    Callback = function(Color)
        print("Sample color:", Color.R, Color.G, Color.B)
    end
})

Config:CreateButton({
    Name = "Save Config",
    Callback = function()
        Library:SaveConfigNow()
        Library:Notify({
            Title = "Saved",
            Content = "Configuration saved.",
            Duration = 3
        })
    end
})

Config:CreateButton({
    Name = "Print Executor",
    Callback = function()
        local Name, Version = identifyexecutor()
        print("Executor:", Name, Version)
    end
})

Keys:CreateKeybind({
    Name = "Toggle UI",
    Flag = "ToggleUI",
    Default = "RightShift",
    Callback = function()
        Library:Toggle()
    end
})

Library:Notify({
    Title = "Example Loaded",
    Content = "Press RightShift to toggle the UI.",
    Duration = 5
})
