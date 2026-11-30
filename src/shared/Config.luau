--!strict

-- Engine constants every stage is calibrated against. See docs/techniques.md, section 1.
local Config = table.freeze({
	Character = table.freeze({
		RigType = Enum.HumanoidRigType.R6,
		WalkSpeed = 16,
		UseJumpPower = true,
		JumpPower = 50,
		MaxSlopeAngle = 89,
	}),
	World = table.freeze({
		Gravity = 196.2,
	}),
})

return Config
