# Supuestos y recortes

Este archivo es parte de la entrega, no un anexo. Escríbelo mientras trabajas,
no al final: al final no te va a dar tiempo.

## Lo que asumí

- **R-17:** «Responder al instante» significa aplicar el impulso en la misma actualización que detecta la entrada estando apoyado. Se exponen `m.fisica.gravedad` (2200 px/s²) e `impulso` (710 px/s), antes 1800 y 620. El salto tiene una subida más breve y mantiene altura suficiente para escalones de 90 px sin cambiar el nivel. Se conservan controles y salto al mantener pulsado. La sensación de peso queda pendiente de validación manual del candidato; las pruebas verifican respuesta, altura y duración, no experiencia de jugadores.

- **R-13:** Se usa `src/niveles.lua` como archivo de datos declarativos, sin lógica. El nivel 1 conserva las dos plataformas originales; los niveles 2 y 3 contienen tres y cuatro plataformas elevadas respectivamente, sin contar el suelo. Las nuevas plataformas mantienen escalones de 90 px, alturas relativas al borde inferior y dimensiones similares a las originales; la cuarta vuelve hacia la izquierda para caber en la ventana inicial de 960 × 540. El motor permite seleccionar el nivel mediante el tercer argumento de `motor.nuevo`; el juego arranca en el nivel 1.

Una línea por decisión que tuviste que tomar porque el requisito no la definía.
Formato libre; el contenido importa más que la forma.

- (ejemplo) *R-30 pide respetar el "modo silencioso" y eso no existe en ninguna
  parte. Asumo que se refiere a no reproducir sonidos, lo implemento así y lo
  dejo dicho aquí.*

## Lo que dejé fuera, y por qué

- **R-91 — Enseña el récord:** Se deja fuera por decisión del candidato porque no se especifica qué métrica representa el récord (por ejemplo, altura, tiempo o niveles superados). No se implementa un marcador basado en una interpretación no acordada.

- **R-13:** Por decisión del candidato, no se implementan transiciones ni controles para cambiar de nivel. Los tres niveles se cargan mediante el motor y se comprueban con pruebas unitarias; durante la partida solo se muestra el nivel 1. El candidato confirmó manualmente que aparecen las dos plataformas originales.

- **R-01 — El personaje corre y salta:** No agregué una implementación nueva porque ya forma parte de la funcionalidad base, validada manualmente por el candidato. Se conservan el movimiento, el salto, el suelo, las dos plataformas y las colisiones. Según su comprobación, los golpes laterales no sacan al personaje de la pantalla; salir al caer del piso o plataforma principal es un comportamiento esperado que se conserva para favorecer el reintento. Esta caída se acepta como excepción al enunciado «no se sale de la pantalla».

Lo mismo, para lo que no hiciste. Dejar algo fuera con el motivo escrito puntúa
más que entregarlo a medias.

- (ejemplo) *R-70, multijugador a pantalla partida: no cabe en el tiempo que
  queda y tocaría el bucle entero. Prefiero entregar lo demás funcionando.*

## Lo que me dio la IA y no verifiqué

- **R-17 — Validación y revisión pendiente:** El candidato probó manualmente el ajuste y dio su visto bueno para conservarlo, aunque no observó un cambio visual notorio. Las 21 pruebas automatizadas pasan. Esto valida la aceptación del cambio, pero no demuestra una mejora de la experiencia ni de la retención. Queda pendiente revisar con el equipo la sensación del salto y ajustar gravedad e impulso al incorporar nuevos niveles y retos.

Si algo salió del modelo y no lo comprobaste, dilo aquí. **No resta.** Lo que no
sobrevive es entregarlo como propio sin haberlo mirado.
