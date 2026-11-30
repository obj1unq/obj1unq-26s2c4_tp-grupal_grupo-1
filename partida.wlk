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

    method puntaje() {
        const puntosEnemigos = enemigosVencidos.sum({ enemigo => enemigo.puntos() })
        return puntosEnemigos + salasCompletadas * 200
    }
}

object pantallaInicio {
    method position() {
        return game.at(0, 0)
    }

    method image() {
        return "portada.png"
    }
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
        indiceSalaActual = 0
        self.cargarSalaActual()
    }

    method completarSala() {
        registro.completarSala()
        indiceSalaActual += 1
        if (indiceSalaActual < salas.size()) {
            sonido.salaCompletada()
            self.cargarSalaActual()
        } else {
            self.ganar()
        }
    }

    method cargarSalaActual() {
        const sala = salas.get(indiceSalaActual)
        self.actualizarMusicaPara(sala)
        nivel.cargarSala(sala)
    }

    method actualizarMusicaPara(sala) {
        if (sala == sala4) {
            sonido.iniciarMusicaJefe()
        } else {
            sonido.iniciarMusica()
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