import mapa.*
import link.*
import sonido.*

object marcador {
    const enemigosVencidos = []
    var salasCompletadas = 0

    method registrarVencido(enemigo) {
        enemigosVencidos.add(enemigo)
    }

    method completarSala() {
        salasCompletadas += 1
    }

    method reiniciar() {
        enemigosVencidos.clear()
        salasCompletadas = 0
    }

    method puntaje() = enemigosVencidos.sum({ enemigo => enemigo.puntos() }) + salasCompletadas * 200
}

object pantallaInicio {
    method position() = game.at(0, 0)
    method image() = "portada.png"
}

object partida {
    const registro = marcador
    const salas = [sala1, sala2, sala3, sala4]
    var indiceSalaActual = 0

    method mostrarMenu() {
        spawner.detenerEnemigos()
        game.clear()
        game.addVisual(pantallaInicio)
        keyboard.enter().onPressDo({ self.iniciar() })
    }

    method iniciar() {
        registro.reiniciar()
        link.reiniciar()
        indiceSalaActual = 2
        sonido.iniciarMusica()
        nivel.cargarSala(salas.get(indiceSalaActual))
    }

    method completarSala() {
        registro.completarSala()
        indiceSalaActual += 1
        if (indiceSalaActual < salas.size()) {
            sonido.salaCompletada()
            nivel.cargarSala(salas.get(indiceSalaActual))
        } else {
            self.ganar()
        }
    }

    method ganar() {
        sonido.detenerMusica()
        sonido.victoria()
        self.terminar("¡GANASTE!", "FFD700FF")
    }

    method perder() {
        sonido.detenerMusica()
        sonido.gameOver()
        self.terminar("GAME OVER", "FF4C4CFF")
    }

    method terminar(mensaje, colorTitulo) {
        spawner.detenerEnemigos()
        game.clear()
        const centro = game.center()
        game.addVisual(new Cartel(
            position = game.at(centro.x(), centro.y() + 2),
            text = mensaje,
            textColor = colorTitulo
        ))
        game.addVisual(new Cartel(
            position = centro,
            text = "Puntaje final: " + registro.puntaje().toString()
        ))
        game.addVisual(new Cartel(
            position = game.at(centro.x(), centro.y() - 2),
            text = "Presioná L para reiniciar",
            textColor = "CCCCCCFF"
        ))
        keyboard.l().onPressDo({ self.iniciar() })
    }
}

class Cartel {
    const property position
    const property text
    const property textColor = "FFFFFFFF"
}