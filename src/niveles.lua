-- Datos de niveles. Las alturas se miden desde el borde inferior de la ventana.
-- El suelo se cuenta aparte de las plataformas elevadas.
return {
  suelo = { altura = 40 },
  niveles = {
    { plataformas = {
      { x = 220, desdeAbajo = 130, w = 180, h = 18 },
      { x = 480, desdeAbajo = 220, w = 200, h = 18 },
    } },
    { plataformas = {
      { x = 220, desdeAbajo = 130, w = 180, h = 18 },
      { x = 480, desdeAbajo = 220, w = 200, h = 18 },
      { x = 700, desdeAbajo = 310, w = 180, h = 18 },
    } },
    { plataformas = {
      { x = 220, desdeAbajo = 130, w = 180, h = 18 },
      { x = 480, desdeAbajo = 220, w = 200, h = 18 },
      { x = 700, desdeAbajo = 310, w = 180, h = 18 },
      { x = 440, desdeAbajo = 400, w = 180, h = 18 },
    } },
  },
}
