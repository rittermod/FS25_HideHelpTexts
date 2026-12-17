-- HideHelpTexts - Main entry point
-- Author: Ritter

local modDirectory = g_currentModDirectory

-- Load dependencies
source(modDirectory .. "scripts/rmlib/RmLogging.lua")
local Log = RmLogging.getLogger("HideHelpTexts")

source(modDirectory .. "scripts/rmlib/RmVersion.lua")
local Ver = RmVersion.forMod(g_currentModName, Log)
Log:info("Build: %s", Ver:describe())
-- DEBUG unless this is a released stable version (>= 1.0.0.0 with no -dev suffix).
Ver:applyBuildLogLevel()
-- Log:setLevel(RmLogging.LOG_LEVEL.DEBUG) -- Manual override of log level

source(modDirectory .. "scripts/RmHideHelpTexts.lua")
source(modDirectory .. "scripts/gui/RmHelpTextSettingsDialog.lua")
