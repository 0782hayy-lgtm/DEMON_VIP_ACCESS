--[[
    👑 DEMON ROYAL PRO - PROTECTED EDITION 👑
    Created by: MAHMOUD (DEMON)
    Status: LOCKED (Whitelist System Active)
]]

local Player = game.Players.LocalPlayer

-- قائمة المشترين (أضف الـ UserID الخاص بالزبون هنا)
local Whitelist = {
    [6104866657] = true, -- حسابك الشخصي (Mhmood_517)
    -- [رقم الزبون الجديد] = true, 
}

-- فحص الحماية
if not Whitelist[Player.UserId] then
    Player:Kick("\n❌ DEMON HUB ❌\n\nعذراً، هذا الحساب غير مفعل.\nللحصول على النسخة البرو بـ 10آلاف كريدت\nتواصل مع المصمم: محمود (DEMON)")
    return
end

-- إذا كان الحساب مسجلاً، يبدأ تشغيل السكربت الملكي:
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "👑 DEMON ROYAL HUB | PRO",
   LoadingTitle = "جاري التحقق من الاشتراك...",
   LoadingSubtitle = "أهلاً بك يا بطل",
   ConfigurationSaving = {Enabled = false},
   KeySystem = false
})

-- تبويب الإعدادات واللغات
local MainTab = Window:CreateTab("🌍 Settings", 4483362458)
local PerformanceTab = Window:CreateTab("🚀 Performance", 4483362458)

local Translations = {
    ["العربية"] = "تفعيل تقليل اللاغ (إغلاق)",
    ["English"] = "Activate Lag Reducer (Close)",
    ["Kurdî"] = "چالاککردنی کەمکردنەوەی لاگ",
    ["Türkçe"] = "Lag Azaltıcıyı Etkinleştir",
    ["Français"] = "Activer le Réducteur de Lag",
    ["中文"] = "激活延迟减少器",
    ["日本語"] = "ラグ軽減を有効にする",
    ["한국어"] = "렉 줄이기 활성화",
    ["فارسی"] = "فعال سازی کاهش لگ",
    ["Bengali"] = "ল্যাগ কমানো সক্রিয় করুন"
}

local ActionButton

local function UpdateLanguage(lang)
    ActionButton:Set(Translations[lang] or Translations["English"])
    Rayfield:Notify({Title = "Language Set", Content = lang, Duration = 2})
end

MainTab:CreateDropdown({
   Name = "Choose Language / اختر لغة",
   Options = {"العربية", "English", "Kurdî", "Türkçe", "Français", "中文", "日本語", "한국어", "فارسی", "Bengali"},
   CurrentOption = {"English"},
   Callback = function(Option) UpdateLanguage(Option[1]) end,
})

ActionButton = PerformanceTab:CreateButton({
   Name = "Activate Now / تفعيل الآن",
   Callback = function()
      -- كود تقليل اللاغ الاحترافي
      for _, v in pairs(game:GetDescendants()) do
          if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic v.CastShadow = false
          elseif v:IsA("Texture") or v:IsA("Decal") then v:Destroy()
          elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end
      end
      settings().Rendering.QualityLevel = 1
      Rayfield:Notify({Title = "Success", Content = "FPS Boosted!", Duration = 2})
      wait(1.5)
      Rayfield:Destroy()
   end,
})

-- حقوق المصمم
local CreditsTab = Window:CreateTab("👤 Credits", 4483362458)
CreditsTab:CreateLabel("♛ Designer: MAHMOUD (DEMON) ♛")
CreditsTab:CreateLabel("Owner of Account: Mhmood_517")

Rayfield:Notify({
   Title = "Access Granted!",
   Content = "تم التحقق من اشتراكك بنجاح.",
   Duration = 4
})
