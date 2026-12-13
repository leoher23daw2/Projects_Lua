--[[ Incio del codigo ]]

--[[ Se cambia el color del fondo ]]
love.graphics.setBackgroundColor(0.1, 0.1, 0.15) -- Esto debe ir al principio del codigo.

--[[ Se cambia la fuerte de texto ]]
Caveat = love.graphics.newFont("assets/fonts/Caveat.ttf", 32) -- Estoy tambien.
love.graphics.setFont(Caveat) -- No me gusta el nombre de mi fuente de texto. 

--[[ Carga las imagenes ]]
function love.load()
    Papel_I = love.graphics.newImage("assets/images/Papel.png")
    Piedra_I = love.graphics.newImage("assets/images/Piedra.png")
    Tijeras_I = love.graphics.newImage("assets/images/Tijeras.png")
end


-- [[ AQUI EMPIEZA EL CODIGO ]]
local opcion = {
PIEDRA = 1,
PAPEL = 2,
TIJERAS = 3
}

local Estados = {
    ELIGIENDO = 1,
    WIN = 2,
    LOSE= 3,
    DRAW = 4
}

local opcionJugador = nil
local opcionMaquina = nil
local estado = Estados.ELIGIENDO

function randomOption()
    return love.math.random(1, 3)
end

function battle(jugador,maquina)

        if jugador == maquina then
            return Estados.DRAW
         end

        if jugador == opcion.PAPEL and maquina == opcion.TIJERAS then
            return Estados.WIN
        elseif jugador == opcion.PIEDRA and maquina == opcion.TIJERAS then
            return Estados.WIN
        elseif jugador == opcion.TIJERAS and maquina == opcion.TIJERAS then
            return Estados.WIN
        end 

        return Estados.LOSE
end

function love.draw()
    if estado == Estados.ELIGIENDO then
        love.graphics.print("Eligiendo", 400, 300)
    elseif estado == Estados.DRAW then
        love.graphics.print("Draw", 400, 300)
    elseif estado == Estados.WIN then
        love.graphics.print("Win", 400, 300)
    elseif estado == Estados.LOSE then
        love.graphics.print("Lose", 400, 300)
    end

    if opcionJugador ~= nil then
        love.graphics.print("opcion jugador: " .. opcionJugador, 0, 0)
    end

    if opcionJugador ~= nil then
        love.graphics.print("opcion maquina: " .. opcionMaquina, 0, 50)
    end

    --[[ Dibuja las imagenes en la pantalla ]]

    -- love.graphics.draw(Papel_I, 0, 70, 0, 1, 2, 0, 0) -- 
     love.graphics.draw(Papel_I, 100, 100, 0, 0.2, 0.2, 0, 0)
     love.graphics.draw(Piedra_I, 300, 100, 0, 0.2, 0.2, 0, 0)
     love.graphics.draw(Tijeras_I, 500, 100, 0, 0.2, 0.2, 0, 0)
end

function playOption(jugador)
     opcionJugador = jugador
     opcionMaquina = randomOption()
     estado = battle(opcionJugador, opcionMaquina)
end

function love.keypressed(key)
    if key == "q" then
        playOption(opcion.PIEDRA)
    elseif key == "w" then
        playOption(opcion.PAPEL)
    elseif key == "e" then
        playOption(opcion.TIJERAS)
    end
end

function col(x, y, xx, yy, w, h)
    return x >= xx and y >= yy and x <= xx + w and y <= yy + h
end

print(col(8, 2, 1, 2, 5, 5))