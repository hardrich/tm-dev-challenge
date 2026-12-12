--[[
  Los casos de demo. Son de verdad y pasan: sirven para ver cómo se prueba esto
  y para que tengas una red desde el minuto uno.

  Añade los tuyos aquí mismo. Se corren con `love . --test`, sin instalar nada.
]]
return function (t)
  local motor = require("src.motor")

  t("R-17 el salto responde en el primer paso y vuelve antes de 0.65 segundos", function (esperar)
    for _, dt in ipairs({ 1 / 60, 1 / 30 }) do
      local m = motor.nuevo()
      local j = m.jugador
      j.y, j.enSuelo = m.plataformas[1].y - j.h, true
      local inicioY, minimoY = j.y, j.y
      m:actualizar(dt, { saltar = true })
      esperar(j.vy < 0 and j.y < inicioY, "sube en la misma actualización")
      local tiempo = dt
      while not j.enSuelo and tiempo < 1 do
        minimoY = math.min(minimoY, j.y)
        m:actualizar(dt, {})
        tiempo = tiempo + dt
      end
      esperar(j.enSuelo and tiempo < 0.65, "aterriza antes de 0.65 s")
      esperar(inicioY - minimoY >= 90, "mantiene altura para los escalones")
    end
  end)

  t("R-17 permite ajustar gravedad e impulso por mundo", function (esperar)
    local m = motor.nuevo()
    m.fisica.gravedad, m.fisica.impulso = 2000, 700
    m.jugador.y, m.jugador.enSuelo = 464, true
    m:actualizar(0.01, { saltar = true })
    esperar(math.abs(m.jugador.vy + 680) < 0.001, "usa los valores configurados")
    esperar(motor.nuevo().fisica.gravedad == 2200, "no cambia otros mundos")
  end)

  t("R-13 carga dos, tres y cuatro plataformas elevadas desde los datos", function (esperar)
    for nivel = 1, 3 do
      local m = motor.nuevo(960, 540, nivel)
      esperar(m.nivel == nivel, "conserva el nivel solicitado")
      esperar(#m.plataformas == nivel + 2, "cantidad de plataformas más el suelo")
    end
  end)

  t("R-13 conserva la geometría base y adapta el suelo a la ventana", function (esperar)
    local m = motor.nuevo()
    esperar(m.nivel == 1, "arranca en nivel 1")
    local p1, p2 = m.plataformas[2], m.plataformas[3]
    esperar(p1.x == 220 and p1.y == 410 and p1.w == 180 and p1.h == 18, "primera plataforma original")
    esperar(p2.x == 480 and p2.y == 320 and p2.w == 200 and p2.h == 18, "segunda plataforma original")
    local otro = motor.nuevo(800, 600)
    esperar(otro.plataformas[1].w == 800 and otro.plataformas[1].y == 560, "suelo adaptado")
    esperar(otro.plataformas[2].y == 470, "altura relativa al borde inferior")
  end)

  t("R-13 los mundos no comparten plataformas mutables", function (esperar)
    local m = motor.nuevo()
    m.plataformas[2].x = -999
    esperar(motor.nuevo().plataformas[2].x == 220, "no altera los datos del nivel")
  end)

  t("el jugador cae con la gravedad", function (esperar)
    local m = motor.nuevo()
    local y0 = m.jugador.y
    m:actualizar(0.1, {})
    esperar(m.jugador.y > y0, "debería haber bajado")
  end)

  t("el suelo lo para", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    esperar(m.jugador.enSuelo, "tendría que estar en el suelo")
    esperar(m.jugador.y + m.jugador.h <= m.alto - 40 + 0.5, "no atraviesa el suelo")
  end)

  t("solo salta si está apoyado", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    m:actualizar(1 / 60, { saltar = true })
    esperar(m.jugador.vy < 0, "el salto le da impulso hacia arriba")
    local vy = m.jugador.vy
    m:actualizar(1 / 60, { saltar = true })
    esperar(m.jugador.vy > vy, "en el aire, saltar otra vez no hace nada")
  end)

  t("no se sale por los lados", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 600 do m:actualizar(1 / 60, { izquierda = true }) end
    esperar(m.jugador.x >= 0, "se quedó dentro por la izquierda")
  end)

  t("caerse del mundo devuelve al inicio", function (esperar)
    local m = motor.nuevo()
    m.jugador.y = m.alto + 400
    m:actualizar(1 / 60, {})
    esperar(m.jugador.y == m.inicio.y, "vuelve donde empezó")
  end)

  -- Apoyado encima de la plataforma `p`, no solo a su altura.
  local function sobre(m, p)
    local j = m.jugador
    return j.enSuelo and j.y + j.h == p.y and j.x + j.w > p.x and j.x < p.x + p.w
  end

  t("desde el suelo se sube a la primera plataforma", function (esperar)
    local m = motor.nuevo()
    local p1 = m.plataformas[2]
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    local llego = false
    for _ = 1, 600 do
      m:actualizar(1 / 60, { derecha = true, saltar = true })
      if sobre(m, p1) then llego = true; break end
    end
    esperar(llego, "saltando hacia la derecha tendría que acabar encima")
  end)

  t("desde la primera plataforma se sube a la segunda", function (esperar)
    local m = motor.nuevo()
    local p1, p2 = m.plataformas[2], m.plataformas[3]
    local j = m.jugador
    -- Colocado en el borde derecho de la primera, ya apoyado.
    j.x, j.y, j.vy = p1.x + p1.w - j.w, p1.y - j.h, 0
    m:actualizar(1 / 60, {})
    esperar(sobre(m, p1), "empieza apoyado en la primera")
    local llego = false
    m:actualizar(1 / 60, { derecha = true, saltar = true })
    for _ = 1, 120 do
      m:actualizar(1 / 60, { derecha = true })
      if sobre(m, p2) then llego = true; break end
    end
    esperar(llego, "un salto hacia la derecha tendría que dejarlo encima")
  end)
end
