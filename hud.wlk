import link.*
import objetos.*
import partida.*

object hud {
    const fila = 14

    method mostrar() {
        self.agregarFondo()
        self.agregarCorazones()
        self.agregarContadores()
    }

    method agregarFondo() {
        (0 .. game.width() - 1).forEach({ x =>
            game.addVisual(new FondoHud(position = game.at(x, fila)))
        })
    }

    method agregarCorazones() {
        (1 .. 5).forEach({ numero =>
            game.addVisual(new CorazonHud(position = game.at(numero - 1, fila), numero = numero))
        })
    }

    method agregarContadores() {
        game.addVisual(new IconoHud(position = game.at(6, fila), image = "flecha-derecha.png"))
        game.addVisual(new TextoHud(
            position = game.at(7, fila),
            texto = { link.flechas().toString() }
        ))

        game.addVisual(new IconoHud(position = game.at(9, fila), image = "bomba.png"))
        game.addVisual(new ContadorItemHud(
            position = game.at(10, fila),
            item = itemBomba,
            cantidad = { link.bombas() }
        ))

        game.addVisual(new IconoHud(position = game.at(12, fila), image = "pocion.png"))
        game.addVisual(new ContadorItemHud(
            position = game.at(13, fila),
            item = itemPocion,
            cantidad = { link.pociones() }
        ))

        game.addVisual(new IconoHud(position = game.at(15, fila), image = "llave.png"))
        game.addVisual(new TextoHud(
            position = game.at(16, fila),
            texto = { if (link.tieneLlave()) "SÍ" else "NO" },
            color = { if (link.tieneLlave()) "FFD700FF" else "888888FF" }
        ))

        game.addVisual(new TextoHud(
            position = game.at(18, fila),
            texto = { "PTS " + marcador.puntaje().toString() },
            color = { "FFE680FF" }
        ))
    }
}

class ElementoHud inherits ElementoEscenario {
    override method esAtravesable() = false
    override method detieneProyectil() = false
}

class FondoHud inherits ElementoHud {
    method image() = "hud-fondo.png"
}

class IconoHud inherits ElementoHud {
    const property image
}

class CorazonHud inherits ElementoHud {
    const numero

    method image() = if (link.corazones() >= numero) "corazon.png" else "corazon-vacio.png"
}

class TextoHud inherits ElementoHud {
    const texto
    const color = { "FFFFFFFF" }

    method text() = texto.apply()
    method textColor() = color.apply()
}

class ContadorItemHud inherits ElementoHud {
    const item
    const cantidad

    method estaSeleccionado() = link.tieneSeleccionado(item)

    method text() {
        const valor = cantidad.apply().toString()
        return if (self.estaSeleccionado()) "[" + valor + "]" else valor
    }

    method textColor() = if (self.estaSeleccionado()) "FFD700FF" else "B0B0B0FF"
}