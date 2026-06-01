object asociacionDelLitoral {
    var totalRecaudado = 0

    method totalRecaudado() {
        return totalRecaudado
    }

    method recibirDonacion(unImporte) {
        totalRecaudado = totalRecaudado + unImporte
    }
}

class Universidad {
    const property provincia
    const property honorariosRecomendados
    var totalDonaciones = 0

    method totalDonaciones() {
        return totalDonaciones
    }

    method recibirDonacion(unImporte) {
        totalDonaciones = totalDonaciones + unImporte
    }
}

class ProfesionalVinculado {
    const property universidad

    method honorarios() {
        return universidad.honorariosRecomendados()
    }

    method provinciasDondePuedeTrabajar() {
        return #{universidad.provincia()}
    }

    method cobrar(unImporte) {
        universidad.recibirDonacion(unImporte / 2)
    }
}

class ProfesionalAsociado {
    const property universidad

    method honorarios() {
        return 3000
    }

    method provinciasDondePuedeTrabajar() {
        return #{"Entre Ríos", "Santa Fe", "Corrientes"}
    }

    method cobrar(unImporte) {
        asociacionDelLitoral.recibirDonacion(unImporte)
    }
}

class ProfesionalLibre {
    const property universidad
    const honorarios
    const provincias = #{}
    var totalRecaudado = 0

    method honorarios() {
        return honorarios
    }

    method provinciasDondePuedeTrabajar() {
        return provincias
    }

    method totalRecaudado() {
        return totalRecaudado
    }

    method agregarProvincia(unaProvincia) {
        provincias.add(unaProvincia)
    }

    method sacarProvincia(unaProvincia) {
        provincias.remove(unaProvincia)
    }

    method cobrar(unImporte) {
        totalRecaudado = totalRecaudado + unImporte
    }

    method pasarDinero(unProfesional, unImporte) {
        if (totalRecaudado < unImporte) {
            self.error("No tengo suficiente dinero para pasar")
        }
        totalRecaudado = totalRecaudado - unImporte
        unProfesional.cobrar(unImporte)
    }
}

class Empresa {
    const profesionales = []
    const honorarioDeReferencia
    const clientes = #{}

    method contratar(unProfesional) {
        profesionales.add(unProfesional)
    }

    method desvincular(unProfesional) {
        profesionales.remove(unProfesional)
    }

    method cuantosEstudiaronEn(unaUniversidad) {
        return profesionales.filter({ p => p.universidad() == unaUniversidad }).size()
    }

    method profesionalesCaros() {
        return profesionales.filter({ p => p.honorarios() > honorarioDeReferencia }).asSet()
    }

    method universidadesFormadoras() {
        return profesionales.map({ p => p.universidad() }).asSet()
    }

    method profesionalMasBarato() {
        return profesionales.min({ p => p.honorarios() })
    }

    method esDeGenteAcotada() {
        return profesionales.all({ p => p.provinciasDondePuedeTrabajar().size() <= 3 })
    }

    method puedeSatisfacerA(unSolicitante) {
        return profesionales.any({ p => unSolicitante.puedeSerAtendidoPor(p) })
    }

    method darServicio(unSolicitante) {
        if (not self.puedeSatisfacerA(unSolicitante)) {
            self.error("La empresa no puede satisfacer a este solicitante")
        }
        
        const profesionalElegido = profesionales.find({ p => unSolicitante.puedeSerAtendidoPor(p) })
        profesionalElegido.cobrar(profesionalElegido.honorarios())
        clientes.add(unSolicitante)
    }

    method cantidadDeClientes() {
        return clientes.size()
    }

    method tieneComoClienteA(unSolicitante) {
        return clientes.contains(unSolicitante)
    }

    method esPocoAtractivo(unProfesional) {
        return unProfesional.provinciasDondePuedeTrabajar().all({ p => 
            self.hayOtroMasBaratoPara(unProfesional, p)
        })
    }

    method hayOtroMasBaratoPara(unProfesional, unaProvincia) {
        return profesionales.any({ p => 
            p != unProfesional 
            && p.provinciasDondePuedeTrabajar().contains(unaProvincia) 
            && p.honorarios() < unProfesional.honorarios()
        })
    }
}

class Persona {
    const property provincia

    method puedeSerAtendidoPor(unProfesional) {
        return unProfesional.provinciasDondePuedeTrabajar().contains(provincia)
    }
}

class Institucion {
    const universidadesReconocidas = #{}

    method agregarUniversidad(unaUniversidad) {
        universidadesReconocidas.add(unaUniversidad)
    }

    method quitarUniversidad(unaUniversidad) {
        universidadesReconocidas.remove(unaUniversidad)
    }

    method puedeSerAtendidoPor(unProfesional) {
        return universidadesReconocidas.contains(unProfesional.universidad())
    }
}

class Club {
    const provincias = #{}

    method agregarProvincia(unaProvincia) {
        provincias.add(unaProvincia)
    }

    method quitarProvincia(unaProvincia) {
        provincias.remove(unaProvincia)
    }

    method puedeSerAtendidoPor(unProfesional) {
        return provincias.any({ p => unProfesional.provinciasDondePuedeTrabajar().contains(p) })
    }
}