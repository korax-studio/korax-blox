-- Verificamos si el ejecutor soporta las funciones necesarias
if not game:IsLoaded() then game.Loaded:Wait() end

-- Cargar la librería de interfaz (Rayfield UI)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Crear la ventana principal de tu menú
local Window = Rayfield:CreateWindow({
   Name = "Mi Script Pro | Blox Fruits Mobile",
   LoadingTitle = "Iniciando Script...",
   LoadingSubtitle = "by TuNombre",
   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil,
      FileName = "MiScriptConfig"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvite",
      RememberJoins = true
   },
   KeySystem = false, -- Ponlo en true si quieres ponerle sistema de llaves a tu script
   KeySettings = {
      Title = "Sistema de Llave",
      Subtitle = "Link en la descripción",
      Note = "Usa la key",
      FileName = "Key",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"1234"}
   }
})

-- Crear una Pestaña (Tab)
local MainTab = Window:CreateTab("Auto Farm", 4483362458)

-- Crear una Sección dentro de la Pestaña
local MainSection = MainTab:CreateSection("Farm Principal")

-- Ejemplo de un Toggle (Interruptor) para activar algo
MainTab:CreateToggle({
   Name = "Activar Auto Farm NPCs",
   CurrentValue = false,
   Flag = "ToggleFarm",
   Callback = function(Value)
      if Value then
         print("Auto Farm encendido")
         -- AQUÍ irá la función de farm cuando la programemos
      else
         print("Auto Farm apagado")
      end
   end,
})

-- Notificación de que cargó con éxito
Rayfield:Notify({
   Title = "¡Script Cargado!",
   Content = "Disfruta el script hecho por ti.",
   Duration = 6.5,
   Image = 4483362458,
   Actions = {
      Ignore = {
         Name = "Okay",
         Callback = function()
            print("Notificación cerrada")
         end
      },
   },
})