local library = loadstring(game:GetObjects("rbxassetid://7657867786")[1].Source)()
local Wait = library.subs.Wait -- คืนค่าเฉพาะตอน GUI ยังไม่ถูกปิด ใช้กับ while Wait() do

local UserInputService = game:GetService("UserInputService")
-- มือถือ: มีจอสัมผัส แต่ไม่มีคีย์บอร์ด
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local PepsisWorld = library:CreateWindow({
	Name = "โลกของเป๊ปซี่",
	-- ขนาดหน้าต่างบนมือถือ (library อาจไม่รองรับ key นี้ ต้องเช็คซอร์ส)
	Size = isMobile and UDim2.fromOffset(460, 300) or UDim2.fromOffset(620, 420),
	Themeable = {
		Info = "เซิร์ฟเวอร์ดิสคอร์ด: VzYTJ7Y"
	}
})

local GeneralTab = PepsisWorld:CreateTab({
	Name = "ทั่วไป"
})

---------------------------------------------------------------
-- การฟาร์ม
---------------------------------------------------------------
local FarmingSection = GeneralTab:CreateSection({
	Name = "การฟาร์ม"
})
FarmingSection:AddToggle({
	Name = "ฟาร์ม EXP",
	Flag = "FarmingSection_EXPGrinder"
})
FarmingSection:AddToggle({
	Name = "สแปมท่า",
	Flag = "FarmingSection_TrickSpammer",
	Keybind = not isMobile and 1 or nil,
	Callback = print
})
FarmingSection:AddSlider({
	Name = "อัตราการทำท่า",
	Flag = "FarmingSection_TrickRate",
	Value = 0.15,
	Precise = 2,
	Min = 0,
	Max = 1
})
FarmingSection:AddToggle({
	Name = "วาร์ปไปหาเหรียญ",
	Flag = "FarmingSection_TPCoins"
})
FarmingSection:AddToggle({
	Name = "เก็บเหรียญ",
	Flag = "FarmingSection_CollectCoins",
	Callback = print
})
FarmingSection:AddSlider({
	Name = "ระยะเก็บเหรียญ",
	Flag = "FarmingSection_CoinDistance",
	Value = 175,
	Min = 0,
	Max = 200,
	Format = function(Value)
		if Value == 0 then
			return "ระยะเก็บเหรียญ: ไม่จำกัด"
		else
			return "ระยะเก็บเหรียญ: " .. tostring(Value)
		end
	end
})

---------------------------------------------------------------
-- ควบคุมบอร์ด
---------------------------------------------------------------
local BoardControlSection = GeneralTab:CreateSection({
	Name = "ควบคุมบอร์ด"
})
BoardControlSection:AddToggle({
	Name = "กันล้ม (Ragdoll)",
	Flag = "BoardControlSection_AntiTripRagdoll",
	Callback = print
})
BoardControlSection:AddToggle({
	Name = "ไม่สึกหรอ",
	Flag = "BoardControlSection_NoWearTear"
})
BoardControlSection:AddToggle({
	Name = "ไม่มีคูลดาวน์ท่า",
	Flag = "BoardControlSection_NoTrickCooldown",
	Callback = print
})
BoardControlSection:AddToggle({
	Name = "ยืดเวลาคอมโบ",
	Flag = "BoardControlSection_ExtendComboTimeout"
})
BoardControlSection:AddSlider({
	Name = "ระยะยืดเวลาคอมโบ",
	Flag = "BoardControlSection_TimeoutExtension", -- เดิมซ้ำกับ CoinDistance
	Value = 3,
	Min = 0,
	Max = 20,
	Format = function(Value)
		if Value == 0 then
			return "เวลาคอมโบ: ไม่หมดเวลา"
		else
			return "เวลาคอมโบ: " .. tostring(Value) .. " วินาที"
		end
	end
})

---------------------------------------------------------------
-- เบ็ดเตล็ด
---------------------------------------------------------------
local MiscSection = GeneralTab:CreateSection({
	Name = "เบ็ดเตล็ด",
	Side = "Right"
})
MiscSection:AddToggle({
	Name = "ปลดล็อกเกมพาส",
	Flag = "MiscSection_UnlockGamepasses",
	Callback = print
})
MiscSection:AddToggle({
	Name = "แข่งอัตโนมัติ",
	Flag = "MiscSection_AutoCompete",
	Callback = print
})
MiscSection:AddButton({
	Name = "ซ่อมบอร์ด",
	Callback = function()
		print("ซ่อมแล้ว")
	end
})
if not isMobile then
	MiscSection:AddKeybind({
		Name = "ปุ่มทดสอบ",
		Callback = print
	})
end
MiscSection:AddToggle({
	Name = "ทดสอบ เปิด/ปิด",
	Keybind = not isMobile and {
		Mode = "Dynamic" -- Dynamic = กดค้างเกิน 0.65 วินาทีจะทำงานแบบกดค้าง ถ้าไม่ถึงจะเป็นแบบสลับ
	} or nil,
	Callback = print
})

---------------------------------------------------------------
-- ตกแต่งสนุกๆ
---------------------------------------------------------------
local FunSection = GeneralTab:CreateSection({
	Name = "ตกแต่งสนุกๆ"
})
FunSection:AddToggle({
	Name = "ราก็อดลอยตัว",
	Flag = "FunSection_AssumesFlight"
})
FunSection:AddToggle({
	Name = "ราก็อดเมื่อชนผู้เล่น",
	Flag = "FunSection_RagdollOnPlayerCollision"
})
FunSection:AddToggle({
	Name = "ลุกขึ้นเมื่อหยุดนิ่ง",
	Flag = "FunSection_UnRagdollWhenMotionless"
})
FunSection:AddToggle({
	Name = "ยืดระยะเวลาราก็อด",
	Flag = "FunSection_ExtendRagdollDuration"
})
FunSection:AddSlider({
	Name = "ระยะยืดราก็อด",
	Flag = "FunSection_RagdollExtension", -- เดิมเป็น FarmingSection_Coin Distance (ก๊อปผิด)
	Value = 4,
	Min = 0,
	Max = 60,
	Textbox = true,
	Format = function(Value)
		if Value == 0 then
			return "ระยะยืดราก็อด: ไม่จำกัด"
		else
			return "ระยะยืดราก็อด: " .. tostring(Value) .. " วินาที"
		end
	end
})
