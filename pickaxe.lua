-- Memuat library Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Konfigurasi Window Utama
local Window = Rayfield:CreateWindow({
   Name = "+1 Pickaxe Script",
   LoadingTitle = "Loading Hub...",
   LoadingSubtitle = "by AI Assistant",
   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil,
      FileName = "PickaxeHub"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = false
})

-- Mengambil Services dan Remotes
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MiningRemotes = ReplicatedStorage:WaitForChild("MiningRemotes")
local TrainingRemotes = ReplicatedStorage:WaitForChild("TrainingRemotes")

-- State / Variabel Global untuk Toggle
local _G_Flags = {
    AutoTrain = false,
    AutoSwing = false,
    AutoHit = false
}

-- Membuat Tab Utama
local MainTab = Window:CreateTab("🔥 Main Features", 4483362458)

MainTab:CreateSection("Training & Clicking")

-- 1. Fast Click / Auto Train
MainTab:CreateToggle({
   Name = "Fast Click (Auto Train)",
   CurrentValue = false,
   Flag = "FastClickToggle",
   Callback = function(Value)
      _G_Flags.AutoTrain = Value
      
      task.spawn(function()
         while _G_Flags.AutoTrain do
            pcall(function()
                -- Memanggil Remote Event untuk Training
                TrainingRemotes.RequestClickTrainEvent:FireServer()
            end)
            task.wait(0.01) -- Jeda sangat cepat
         end
      end)
   end,
})

MainTab:CreateSection("Mining Area")

-- 2. Fast Mine Swing
MainTab:CreateToggle({
   Name = "Fast Mine Swing",
   CurrentValue = false,
   Flag = "FastSwingToggle",
   Callback = function(Value)
      _G_Flags.AutoSwing = Value
      
      task.spawn(function()
         while _G_Flags.AutoSwing do
            pcall(function()
                -- Memanggil Remote Event untuk mengayunkan pickaxe
                MiningRemotes.MineSwingEvent:FireServer()
            end)
            -- Menyesuaikan dengan 'MinimumSwingCooldown = 0.05' dari dump code kamu
            task.wait(0.05) 
         end
      end)
   end,
})

-- 3. Auto Hit Block (Eksperimental)
MainTab:CreateToggle({
   Name = "Spam Block Hit Event",
   CurrentValue = false,
   Flag = "BlockHitToggle",
   Callback = function(Value)
      _G_Flags.AutoHit = Value
      
      task.spawn(function()
         while _G_Flags.AutoHit do
            pcall(function()
                -- Peringatan: Remote ini biasanya butuh argumen (seperti blok apa yang dipukul). 
                -- Jika tanpa argumen tidak bekerja, game menggunakan sistem raycast dari klien.
                MiningRemotes.BlockHitEvent:FireServer()
            end)
            task.wait(0.05)
         end
      end)
   end,
})

MainTab:CreateParagraph({
    Title = "Catatan Penting", 
    Content = "Berdasarkan sistem gamemu, ayunan (swing) memiliki batas cooldown minimal 0.05 detik. Script ini sudah menyesuaikan kecepatan tersebut agar klik tidak diblokir oleh anti-cheat server."
})

Rayfield:LoadConfiguration()
