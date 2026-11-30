import direcciones.*
import link.*
import objetos.*
import enemigos.*
import partida.*
import sonido.*

object p {
    method construirEn(posicion) {
        game.addVisual(new Pared(position = posicion))
    }
}

object o {
    method construirEn(posicion) {}
}

object j {
    const jugador = link

    method construirEn(posicion) {
        jugador.position(posicion)
    }
}

object l {
    method construirEn(posicion) {
        game.addVisual(new Llave(position = posicion))
    }
}

object c {
    method construirEn(posicion) {
        game.addVisual(new Cofre(position = posicion, recompensa = new Bomba()))
    }
}

object v {
    method construirEn(posicion) {
        game.addVisual(new Vasija(position = posicion))
    }
}

object e {
    method construirEn(posicion) {
        const lado = tablero.orientacionBorde(posicion)
        const imagen = "puerta-cerrada-" + lado.texto() + ".png"
        game.addVisual(new Pared(position = posicion, image = imagen))
    }
}

object s {
    method construirEn(posicion) {
        game.addVisual(new PuertaConCandado(
            position = posicion,
            orientacion = tablero.orientacionBorde(posicion)
        ))
    }
}

object m {
    method construirEn(posicion) {
        spawner.spawnearEn(fabricanteMurcielago, posicion)
    }
}

object g {
    method construirEn(posicion) {
        spawner.spawnearEn(fabricanteSoldado, posicion)
    }
}

object a {
    method construirEn(posicion) {
        game.addVisual(new ParedAgrietada(position = posicion))
    }
}

object d {
    method construirEn(posicion) {
        const lado = tablero.orientacionBorde(posicion)
        game.addVisual(new PuertaPorEnemigos(position = posicion, orientacion = lado))
    }
}

object t {
    method construirEn(posicion) {
        const estatua = new Estatua(position = posicion, direccion = abajo)
        spawner.registrarTrampa(estatua)
        game.addVisual(estatua)
    }
}

object b {
    method construirEn(posicion) {
        spawner.spawnearEn(fabricanteJefe, posicion)
    }
}

object r {
    method construirEn(posicion) {
        spawner.spawnearEn(fabricanteArquero, posicion)
    }
}

object k {
    method construirEn(posicion) {
        spawner.spawnearEn(fabricanteCanionero, posicion)
    }
}

object u {
    method construirEn(posicion) {
        game.addVisual(new Cofre(position = posicion, recompensa = new Pocion()))
    }
}

const sala1 = [
    [p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p],
    [p, l, o, p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, p, o, o, o, o, o, o, o, o, m, o, o, o, o, o, o, s],
    [p, p, v, p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, p, p, o, o, o, o, p, p, o, o, o, o, o, p],
    [p, o, o, o, o, o, p, p, o, o, o, o, p, p, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, g, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, j, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, p, e, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p]
]

const sala2 = [
    [p, p, p, p, p, p, p, p, p, a, p, p, p, p, p, p, p, p, p, p],
    [p, o, o, o, o, p, o, t, o, o, o, o, o, o, p, o, o, c, o, p],
    [p, o, o, o, o, p, o, o, o, o, o, o, o, o, p, o, o, o, o, p],
    [p, o, o, o, o, v, o, o, o, p, p, o, o, o, v, o, o, o, o, p],
    [p, o, o, o, o, p, o, o, o, p, p, o, o, o, p, p, p, p, p, p],
    [p, o, o, o, o, p, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, p, v, p, p, p, o, o, o, o, o, o, o, o, o, o, r, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, p, p, p, p, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, p, p, o, o, o, o, o, o, o, o, p, p, o, o, o, p],
    [p, j, o, o, p, p, o, o, o, o, o, o, o, o, p, p, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, e, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p]
]

const sala3 = [
    [p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p],
    [p, u, v, o, o, o, o, o, o, p, p, o, o, o, o, t, o, o, o, p],
    [p, v, v, o, o, o, o, o, o, p, p, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, p, p, o, o, o, o, o, o, p, p, o, o, o, o, p],
    [p, o, o, o, o, p, p, o, o, o, o, o, o, p, p, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, k, o, o, p],
    [p, o, o, o, o, o, o, o, p, p, p, p, o, o, o, o, o, o, o, d],
    [p, o, o, o, o, o, o, o, p, p, p, p, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, p, p, o, o, o, o, o, o, p, p, o, o, o, o, p],
    [p, o, o, o, o, p, p, o, o, o, o, o, o, p, p, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, j, o, o, o, o, o, o, o, o, o, p],
    [p, p, p, p, p, p, p, p, p, e, p, p, p, p, p, p, p, p, p, p]
]

const sala4 = [
    [p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, b, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, p, p, o, o, o, o, o, o, o, o, o, o, p, p, o, o, p],
    [p, o, o, p, p, o, o, o, o, o, o, o, o, o, o, p, p, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, p, p, o, o, o, o, o, o, o, o, o, o, p, p, o, o, p],
    [p, o, o, p, p, o, o, o, o, o, o, o, o, o, o, p, p, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, o, p],
    [p, o, o, o, o, o, o, o, o, j, o, o, o, o, o, o, o, o, o, p],
    [p, p, p, p, p, p, p, p, p, e, p, p, p, p, p, p, p, p, p, p]
]

object randomizer {
    method position() {
        const x = (1 .. game.width() - 2).anyOne()
        const y = (1 .. game.height() - 3).anyOne()
        return game.at(x, y)
    }

    method emptyPosition() {
        return self.buscarPosicion(0, 50)
    }

    method posicionLejosDeLink(distanciaMinima) {
        return self.buscarPosicion(distanciaMinima * distanciaMinima, 50)
    }

    method buscarPosicion(distanciaCuadrada, intentos) {
        const pos = self.position()
        if (self.esPosicionValida(pos, distanciaCuadrada)) {
            return pos
        } else if (intentos > 0) {
            return self.buscarPosicion(distanciaCuadrada, intentos - 1)
        } else {
            return self.fallbackPosicionLibre()
        }
    }

    method fallbackPosicionLibre() {
        const pos = self.position()
        if (self.esPosicionValida(pos, 0)) {
            return pos
        } else {
            return self.fallbackPosicionLibre()
        }
    }

    method esPosicionValida(pos, distanciaCuadrada) {
        const objetos = game.getObjectsIn(pos)
        const posLink = link.position()
        return objetos.isEmpty()
            && pos != posLink
            && !tablero.estaAlLado(pos, posLink)
            && tablero.distancia(pos, posLink) > distanciaCuadrada
    }
}

object spawner {
    const enemigosActivos = #{}
    const proyectilesActivos = #{}
    const trampasActivas = #{}

    method spawnear(fabrica) {
        self.spawnearEn(fabrica, randomizer.emptyPosition())
    }

    method spawnearEn(fabrica, posicion) {
        const nuevo = fabrica.crear(posicion)
        game.addVisual(nuevo)
    }

    method spawnearVarios(fabrica, cantidad) {
        (1 .. cantidad).forEach({ _ => self.spawnear(fabrica) })
    }

    method spawnearEnRango(fabrica, min, max) {
        const cantidad = (min .. max).anyOne()
        self.spawnearVarios(fabrica, cantidad)
    }

    method spawnearLejos(fabrica) {
        const pos = randomizer.posicionLejosDeLink(6)
        self.spawnearEn(fabrica, pos)
    }

    method spawnearVariosLejos(fabrica, cantidad) {
        (1 .. cantidad).forEach({ _ => self.spawnearLejos(fabrica) })
    }

    method spawnearEnRangoLejos(fabrica, min, max) {
        const cantidad = (min .. max).anyOne()
        self.spawnearVariosLejos(fabrica, cantidad)
    }

    method registrarEnemigo(enemigo) {
        enemigosActivos.add(enemigo)
    }

    method quitarEnemigo(enemigo) {
        enemigosActivos.remove(enemigo)
    }

    method hayEnemigos() {
        return !enemigosActivos.isEmpty()
    }

    method registrarProyectil(proyectil) {
        proyectilesActivos.add(proyectil)
    }

    method quitarProyectil(proyectil) {
        proyectilesActivos.remove(proyectil)
    }

    method registrarTrampa(trampa) {
        trampasActivas.add(trampa)
    }

    method quitarTrampa(trampa) {
        trampasActivas.remove(trampa)
    }

    method detenerEnemigos() {
        enemigosActivos.forEach({ enemigo => enemigo.detenerMovimiento() })
        enemigosActivos.clear()
        self.detenerProyectiles()
        self.detenerTrampas()
    }

    method detenerProyectiles() {
        proyectilesActivos.forEach({ proyectil => proyectil.detener() })
        proyectilesActivos.clear()
    }

    method detenerTrampas() {
        trampasActivas.forEach({ trampa => trampa.detener() })
        trampasActivas.clear()
    }

    method redibujarPersonajes() {
        self.redibujar(link)
        enemigosActivos.forEach({ enemigo => self.redibujar(enemigo) })
    }

    method redibujar(visual) {
        if (game.hasVisual(visual)) {
            game.removeVisual(visual)
            game.addVisual(visual)
        }
    }
}

class FabricanteEnemigo {
    method crear(position) {
        const enemigo = self.instanciar(position)
        spawner.registrarEnemigo(enemigo)
        return enemigo
    }

    method instanciar(position)

    method recompensaAlAzar() {
        return [sinRecompensa, new Corazon(), new RefillFlechas()].anyOne()
    }
}

object fabricanteVasija {
    method crear(position) {
        return new Vasija(position = position, recompensa = self.recompensaAlAzar())
    }

    method recompensaAlAzar() {
        return [sinRecompensa, sinRecompensa, new Corazon(), new Bomba(), new Pocion(), new RefillFlechas()].anyOne()
    }
}

object fabricanteSoldado inherits FabricanteEnemigo {
    override method instanciar(position) {
        return new Soldado(position = position, recompensa = self.recompensaAlAzar())
    }
}

object fabricanteArquero inherits FabricanteEnemigo {
    override method instanciar(position) {
        return new Arquero(position = position, recompensa = self.recompensaAlAzar())
    }
}

object fabricanteCanionero inherits FabricanteEnemigo {
    override method instanciar(position) {
        return new Canionero(position = position, recompensa = self.recompensaAlAzar())
    }
}

object fabricanteMurcielago inherits FabricanteEnemigo {
    override method instanciar(position) {
        return new Murcielago(position = position)
    }
}

object fabricanteJefe inherits FabricanteEnemigo {
    override method instanciar(position) {
        return new Jefe(position = position)
    }
}

object hud inherits ElementoEscenario(position = game.at(10, 14)) {
    const jugador = link
    const registro = marcador

    method text() {
        return "HP:" + jugador.corazones().toString()
            + " Flechas:" + jugador.flechas().toString()
            + " Llave:" + self.textoLlave()
            + " B:" + jugador.bombas().toString()
            + " P:" + jugador.pociones().toString()
            + " [" + jugador.nombreItemSeleccionado() + "]"
            + " Pts:" + registro.puntaje().toString()
    }

    method textoLlave() {
        return if (jugador.tieneLlave()) "sí" else "no"
    }

    method textColor() {
        return "FFFFFFFF"
    }

    override method esAtravesable() {
        return false
    }

    override method detieneProyectil() {
        return false
    }
}

object nivel {
    const jugador = link

    method configurarTeclas() {
        keyboard.left().onPressDo({ jugador.mover(izquierda) })
        keyboard.right().onPressDo({ jugador.mover(derecha) })
        keyboard.up().onPressDo({ jugador.mover(arriba) })
        keyboard.down().onPressDo({ jugador.mover(abajo) })
        keyboard.z().onPressDo({ jugador.usarArma() })
        keyboard.space().onPressDo({ jugador.usarArma() })
        keyboard.e().onPressDo({ jugador.interactuar() })
        keyboard.num1().onPressDo({ jugador.equipar(espada) })
        keyboard.num2().onPressDo({ jugador.equipar(arco) })
        keyboard.num3().onPressDo({ jugador.seleccionarBomba() })
        keyboard.num4().onPressDo({ jugador.seleccionarPocion() })
        keyboard.b().onPressDo({ jugador.usarItemSeleccionado() })
        keyboard.o().onPressDo({ sonido.bajarVolumen() })
        keyboard.p().onPressDo({ sonido.subirVolumen() })
        keyboard.l().onPressDo({ partida.iniciar() })
    }

    method cargarSala(filas) {
        spawner.detenerEnemigos()
        game.clear()
        self.armar(filas)
        game.addVisual(jugador)
        self.poblarAlAzar(filas)
        spawner.redibujarPersonajes()
        game.addVisual(hud)
        jugador.activarInvulnerabilidad(1500)
        self.configurarTeclas()
    }

    method armar(filas) {
        const alto = filas.size()
        const indices = new Range(start = 0, end = alto - 1)
        indices.forEach({ i => self.armarFila(filas.get(i), alto - 1 - i) })
    }

    method armarFila(fila, y) {
        const columnas = new Range(start = 0, end = fila.size() - 1)
        columnas.forEach({ x => fila.get(x).construirEn(game.at(x, y)) })
    }

    method poblarAlAzar(filas) {
        spawner.spawnearEnRango(fabricanteVasija, 3, 6)
        if (filas != sala4) {
            const fabricanteDistancia = [fabricanteArquero, fabricanteCanionero].anyOne()
            spawner.spawnearEnRangoLejos(fabricanteMurcielago, 1, 2)
            spawner.spawnearLejos(fabricanteSoldado)
            spawner.spawnearLejos(fabricanteDistancia)
        }
    }
}