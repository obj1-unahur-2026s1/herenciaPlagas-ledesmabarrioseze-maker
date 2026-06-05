class Hogar {
  var nivelDeMugre
  const confort

  method nivelDeMugre() {
    return nivelDeMugre
  }

  method confort() {
    return confort
  }

  method esBueno() {
    return nivelDeMugre <= confort / 2
  }

  method recibirDañoDe(unaPlaga) {
    nivelDeMugre = nivelDeMugre + unaPlaga.nivelDeDaño()
  }
}

class Huerta {
  var capacidadProduccionMensual

  method capacidadProduccionMensual() {
    return capacidadProduccionMensual
  }

  method capacidadProduccionMensual(nuevaCapacidad) {
    capacidadProduccionMensual = nuevaCapacidad
  }

  method esBueno() {
    return capacidadProduccionMensual > nivelProduccionHuertas.nivel()
  }

  method recibirDañoDe(unaPlaga) {
  capacidadProduccionMensual = (capacidadProduccionMensual - (unaPlaga.nivelDeDaño() * 0.1)).max(0)
  if (unaPlaga.transmiteEnfermedades()) {
    capacidadProduccionMensual = (capacidadProduccionMensual - 10).max(0)
  }
}

}

object nivelProduccionHuertas {
  var nivel = 100

  method nivel() {
    return nivel
  }

  method nivel(nuevoNivel) {
    nivel = nuevoNivel
  }
}

class Mascota {
  var nivelSalud

  method nivelSalud() {
    return nivelSalud
  }

  method esBueno() {
    return nivelSalud >= 250
  }

  method recibirDañoDe(unaPlaga) {
    if (unaPlaga.transmiteEnfermedades()) {
      nivelSalud = (nivelSalud - unaPlaga.nivelDeDaño()).max(0)
    }  
  }
}

class Barrio {
  const listaDeElementos = #{}

  method listaDeElementos() {
    return listaDeElementos
  }

  method agregarElemento(unElemento) {
    listaDeElementos.add(unElemento)
  }

  method quitarElemento(unElemento) {
    listaDeElementos.remove(unElemento)
  }

  method esCopado() {
    return self.cantidadDeElementosBuenos() > self.cantidadDeElementosMalos()
  }

  method cantidadDeElementosBuenos() {
    return listaDeElementos.count({ e => e.esBueno() })
  }

  method cantidadDeElementosMalos() {
    return listaDeElementos.count({ e => !e.esBueno() })
  }
}

class Plaga {
  var poblacion

  method poblacion() {
    return poblacion
  }

  method poblacion(nuevaPoblacion) {
    poblacion = nuevaPoblacion
  }

  method transmiteEnfermedades() {
    return poblacion >= 10
  }

  method nivelDeDaño()

  method atacar(unElemento) {
    unElemento.recibirDañoDe(self)
    self.efectoAlAtacar()
  }

  method efectoAlAtacar() {
    poblacion = poblacion * 1.1
  }
}

class Cucarachas inherits Plaga {
  var pesoPromedioBicho

  method pesoPromedioBicho() {
    return pesoPromedioBicho
  }

  method pesoPromedioBicho(nuevoPeso) {
    pesoPromedioBicho = nuevoPeso
  }

  override method nivelDeDaño() {
    return self.poblacion() / 2
  }

  override method transmiteEnfermedades() {
    return super() and pesoPromedioBicho >= 10
  }

  override method efectoAlAtacar() {
    super()
    pesoPromedioBicho = pesoPromedioBicho + 2
  }
}

class Mosquitos inherits Plaga {
  override method nivelDeDaño() {
    return self.poblacion()
  }

  override method transmiteEnfermedades() {
    return super() and self.poblacion() % 3 == 0
  }
}

class Pulgas inherits Plaga {
  override method nivelDeDaño() {
    return self.poblacion() * 2
  }
}

class Garrapatas inherits Pulgas {
  override method efectoAlAtacar() {
    self.poblacion(self.poblacion() * 1.2)
  } 
}