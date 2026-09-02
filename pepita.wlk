 object pepita {
 var energia = 100


 method volar(distancia) {
  self.validacionParaVolar(distancia)
  energia = energia - self.energiaAlVolar(distancia)
 }

 method energiaAlVolar(distancia){
   return 10 + distancia/10
 }

 method energia(){
  return energia
 }

 method descansar() {
   energia = energia + 10
 }


 method cansada(){
   return energia < 30
 }

 method comer(alimento) {
   energia = energia + alimento.energiaQueAporta()
 }

 method validacionParaVolar(distancia){
  if (self.energiaAlVolar(distancia) > self.energia()){
    self.error("pepita no tiene suficiente energia")
  }
 }


}


object alpiste {
 method energiaQueAporta() {
   return 25
 }
}

object manzana {
  const base = 20
  var madurez = 1
  method madurar() {
    madurez = madurez + 1
  }

  method energiaQueAporta() {
    return base * self._multiplicador()
  }

  method _multiplicador() { 
    return if (madurez < 3) madurez else 0
  }
  }

object pepon {
  var energia = 30
  var ultimaComida = manzana

  method energia(){
    return energia
  } 

method volar(kilometros) {
   energia = energia - 20 - 2 * kilometros
 }

  method ultimaComida(){
    return ultimaComida
  }

  method comer(alimento) {
   self.validacionParaComer(alimento)
   energia = energia + alimento.energiaQueAporta()/2
   ultimaComida = alimento 
 }

method cansado(){
   return energia < 34
 }

 method validacionParaComer(alimento) {
  if(alimento == self.ultimaComida()){
    self.error("pepon no va a repetir plato duh")
  }
 }

}

object rebeca {
  var ave = null
  var cenas = 0

  method ave(nuevaAve) {
    ave = nuevaAve
    cenas = 0
  }
  method alimentar(alimento) {
     ave.comer(alimento)
     cenas = cenas + 1
 }
  method cenas() {
    return cenas
  }
}
