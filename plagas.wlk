class Hogar {
  var property nivelDeMugre
  const property confort

  method esBueno(){
    return nivelDeMugre <= confort / 2
  }

  method recibirDañoDe(unaPlaga){
    nivelDeMugre = nivelDeMugre + unaPlaga.nivelDeDaño()
  }
}

class Huerta {
  var property capacidadProduccionMensual

  method esBueno() {
    return capacidadProduccionMensual > nivelProduccionHuertas.nivel()
  }

  method recibirDañoDe(unaPlaga) {
    capacidadProduccionMensual = (capacidadProduccionMensual - (unaPlaga.nivelDeDaño() * 0.1) - (if (unaPlaga.transmiteEnfermedades()) 10 else 0)).max(0)
  }
}

object nivelProduccionHuertas {
  var property nivel = 100
}

class Mascota{
  var property nivelSalud

  method esBueno() {
    return nivelSalud >= 250
  }

  method recibirDañoDe(unaPlaga){
    if(unaPlaga.transmiteEnfermedades()){
      nivelSalud = (nivelSalud - unaPlaga.nivelDeDaño()).max(0)
    }  
  }
}

class Barrio {
  const property listaDeElementos = #{}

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
    return listaDeElementos.count({e => e.esBueno()})
  }

  method cantidadDeElementosMalos() {
    return listaDeElementos.count({ e => ! e.esBueno()})
  }
}

class Plaga {
  var property poblacion

  method transmiteEnfermedades() {
    return poblacion >= 10
  }

  method nivelDeDaño()

  method atacar(unElemento) {
    unElemento.recibirDañoDe(self)
    self.efectoAlAtacar()
  }

  method efectoAlAtacar() {
    poblacion += poblacion * 0.1
  }
}

class Cucarachas inherits Plaga {
  var property pesoPromedioBicho

  override method nivelDeDaño(){
    return poblacion / 2
  }

  override method transmiteEnfermedades(){
    return super() && pesoPromedioBicho >= 10
  }

  override method efectoAlAtacar(){
    super()
    pesoPromedioBicho = pesoPromedioBicho + 2
  }
}

class Mosquitos inherits Plaga {
  override method nivelDeDaño(){
    return poblacion
  }

  override method transmiteEnfermedades(){
    return super() && poblacion % 3 == 0
  }
}

class Pulgas inherits Plaga {
  override method nivelDeDaño(){
    return poblacion * 2
  }
}

class Garrapatas inherits Pulgas {
  override method efectoAlAtacar(){
    poblacion += poblacion * 0.2
  } 
}