--!strict

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local CharacterConfig = Config.Character

local function onCharacterAdded(player: Player, character: Model)
	local humanoid = character:WaitForChild("Humanoid") :: Humanoid

	if humanoid.RigType ~= CharacterConfig.RigType then
		warn(
			`[ObbyPractice] {player.Name} spawned as {humanoid.RigType.Name}, expected {CharacterConfig.RigType.Name}. `
				.. "Set Game Settings > Avatar > Avatar Type to R6."
		)
	end

	humanoid.WalkSpeed = CharacterConfig.WalkSpeed
	humanoid.UseJumpPower = CharacterConfig.UseJumpPower
	humanoid.JumpPower = CharacterConfig.JumpPower
	humanoid.MaxSlopeAngle = CharacterConfig.MaxSlopeAngle
end

local function onPlayerAdded(player: Player)
	player.CharacterAdded:Connect(function(character: Model)
		onCharacterAdded(player, character)
	end)

	if player.Character then
		onCharacterAdded(player, player.Character)
	end
end

workspace.Gravity = Config.World.Gravity

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end
