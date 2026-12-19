
-- The folder this copy of FTSE was loaded from: "core", or the -path folder.
-- Taken from this file's own location, <folder>/FTSE/modules/FTImprover/init.lua
local mod_dir = debug.getinfo(1, "S").source:match("^@(.-)[/\\]FTSE[/\\]modules[/\\]")

-- Open a file from the mod's Improver_data folder, or from the one in the game
-- directory if the mod doesn't have that file.
local function FTImprover_Open(name)
  if mod_dir ~= nil then
    local filename = mod_dir .. "/Improver_data/" .. name
    local file_handle = io.open(filename)
    if file_handle ~= nil then
      logger:log("FTImprover reading " .. filename)
      return file_handle
    end
  end
  local filename = "Improver_data/" .. name
  logger:log("FTImprover reading " .. filename)
  return io.open(filename)
end

function FTImprover_OnStart()

local function FTImprover_ProcessFile(feature, name)
  logger:log("FTImprover Enabled: " .. feature)
  local file_handle,errmsg = FTImprover_Open(name)
  if file_handle == nil then
    logger:log("Could not open " .. feature .. " file: " .. errmsg)
  else
    local file_content = file_handle:read("*all")
    improver:ParseConfig(file_content)
  end
end

  local config_file,errmsg = FTImprover_Open("Improver.cfg")
  if config_file == nil then
    logger:log("Could not open FT Improver config file: " .. errmsg)
  else
    local config_content = config_file:read("*all")
    improver:ParseConfig(config_content)
    if improver:IsFeatureEnabled("APCT") then
      FTImprover_ProcessFile("APCT","APCTstructures.txt")
    end
    if improver:IsFeatureEnabled("AnimationNames") then
      FTImprover_ProcessFile("AnimationNames","AnimationNames.txt")
    end
    if improver:IsFeatureEnabled("WeaponItemTypes") then
      FTImprover_ProcessFile("WeaponItemTypes","WeaponItemTypes.txt")
    end
    if improver:IsFeatureEnabled("WeaponSoundTypes") then
      FTImprover_ProcessFile("WeaponSoundTypes","WeaponSoundTypes.txt")
    end
    if improver:IsFeatureEnabled("AmmoTypes") then
      FTImprover_ProcessFile("AmmoTypes","AmmoTypes.txt")
    end
    if improver:IsFeatureEnabled("AmmoVariants") then
      FTImprover_ProcessFile("AmmoVariants","AmmoVariants.txt")
    end
    if improver:IsFeatureEnabled("ArmourTypes") then
      FTImprover_ProcessFile("ArmourTypes","ArmourTypes.txt")
    end
    if improver:IsFeatureEnabled("ImpactSounds") then
      FTImprover_ProcessFile("ImpactSounds","ImpactSounds.txt")
    end
  end

  -- FTI defaults to always having GotoMissionFix enabled
  improver:EnableGotoMissionFix()

end

logger:log("Installing FT Improver start")
hookexecutor:InstallHook("OnStart", FTImprover_OnStart)

return {}