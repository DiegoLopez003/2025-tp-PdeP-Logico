figurita(1).
figurita(2).
figurita(3).
figurita(4).
figurita(5).
figurita(6).
figurita(7).
figurita(8).
figurita(9).

% coleccionista(nombre).
coleccionista(andy).
coleccionista(flor).
coleccionista(bobby).
coleccionista(lala).
coleccionista(pablito).
coleccionista(toto).
coleccionista(juanchi).


% paquete(nombre, nroPaquete, [figuritasDelPaquete]).
paquete(andy, 1, [2,4]).
paquete(andy, 2, [6,7]).
paquete(andy, 3, [8,1,3,5]).

paquete(flor, 1, [5]).
paquete(flor, 2, [5]).

paquete(bobby, 1, [3,5]).
paquete(bobby, 2, [7]).

paquete(lala, 1, [1,3,7]).

paquete(toto, 1, [1]).



% canje(emisor, receptor, figurita)

%canje(andy, flor, [4,7]).
canje(andy, flor, 4).
canje(andy, flor, 7).

canje(flor, andy, 1).
canje(flor, bobby, 1).
canje(flor, bobby, 4).
canje(flor, bobby, 6).

canje(bobby, flor, 2).

canje(pablito, lala, 5).
canje(pablito, toto, 6).

canje(lala, pablito, 1).

canje(toto, pablito, 2).

obtuvo(andy, paquete(1, [2,4])).
obtuvo(andy, canje([4,7])).

%1

tieneFigurita(Persona, Figurita):-
    canje(_, Persona, Figurita).

tieneFigurita(Persona, Figurita):-
    paquete(Persona, _, Figuritas),
    member(Figurita, Figuritas).

%2

tieneRepetidas(Persona, Figurita):-
    tieneFigurita(Persona, Figurita),
    findall(Figurita, tieneFigurita(Persona, Figurita), Figuritas),
    length(Figuritas, Cantidad),
    Cantidad > 1.

%3

esRara(Figurita):-
    figurita(Figurita),
    not(primerosDosPaquetes(Figurita)).

esRara(Figurita):-
    figurita(Figurita),
    cantidadColeccionistas(CantidadPersonas), %abstraer en un predicado nuevo que saque la cantidad de personas que tienen la figurita
    findall(Persona, tieneFigurita(Persona, Figurita), PersonasConFigurita),
    length(PersonasConFigurita, CantidadPersonasConFigurita),
    CantidadPersonasConFigurita < CantidadPersonas / 2,
    not(tieneRepetidas(_, Figurita)).

primerosDosPaquetes(Figurita):-
    paquete(_, NroPaquete, Figuritas),
    NroPaquete =< 2,
    member(Figurita, Figuritas).

cantidadColeccionistas(Cantidad):-
    findall(Persona, coleccionista(Persona), Personas),
    length(Personas, Cantidad).


/*
IMAGENES Y PERSONAJES
*/

% popularidad(Personaje, Nivel).
popularidad(kitty, 5).
popularidad(cinnamoroll, 4).
popularidad(badtzMaru, 2).
popularidad(keroppi, 3).
popularidad(pompomPurin, 4).
popularidad(gudetama, 1).
popularidad(myMeloddy, 3).
popularidad(littleTwinStars, 2).
popularidad(kuromi, 5).

%4
% Tipo puede ser basica, brillante o rompeCabezas.
tipoDeFigurita(1, basica([kitty, keroppi])).
tipoDeFigurita(2, brillante(kitty)).
tipoDeFigurita(3, brillante(myMeloddy)).
tipoDeFigurita(4, basica([])).
tipoDeFigurita(5, rompeCabezas(restaurante)). %tipoDeFigurita(5, rompeCabezas(restaurante), _).
tipoDeFigurita(6, rompeCabezas(restaurante)).
tipoDeFigurita(7, rompeCabezas(restaurante)).
tipoDeFigurita(8, basica(Personajes)):-
    findall(Personaje, popularidad(Personaje, _), Personajes).


%5

esValiosa(Figurita):-
    esRara(Figurita).

esValiosas(Figurita):-
    atractivoFigurita(Figurita, NivelAtractivo),
    NivelAtractivo > 7.

atractivoFigurita(Figurita, Atractivo):-
    tipoDeFigurita(Figurita, brillante(Personaje)),
    popularidad(Personaje, Popularidad),
    Atractivo is 5 * Popularidad.

atractivoFigurita(Figurita, Atractivo):-
    tipoDeFigurita(Figurita, basica(Personajes)),
    findall(Popularidad, (member(Personaje, Personajes), popularidad(Personaje, Popularidad)), Popularidades),
    sumlist(Popularidades, Atractivo).

atractivoFigurita(Figurita, Atractivo):-
    tipoDeFigurita(Figurita, rompeCabezas(Imagen)),
    findall(Figu, tipoDeFigurita(Figu, rompeCabezas(Imagen)), FigusRompe),
    length(FigusRompe, Cantidad),
    dependeCantidad(Cantidad, Atractivo).

dependeCantidad(Cantidad, 2):-
    Cantidad =< 2.

dependeCantidad(Cantidad, 0):-
    Cantidad > 2.

%6
masAtractiva(Imagen, Persona):-
    tieneFigurita(Persona, Imagen),
    atractivoFigurita(Imagen, Atractivo),
    findall(OtroAtractivo,
            (tieneFigurita(Persona, OtraFigurita),
             atractivoFigurita(OtraFigurita, OtroAtractivo)),
            ListaAtractivos),
    max_member(Atractivo, ListaAtractivos).

masAtractivos(Imagen, Persona):-
    tieneFigurita(Persona, Imagen),
    atractivoFigurita(Imagen, Atractivo),
    forall((tieneFigurita(Persona, OtraFigurita), atractivoFigurita(OtraFigurita, OtroAtractivo)), OtroAtractivo =< Atractivo).

%7

esInteresante(Persona, Figuritas, Puntaje):-
    coleccionista(Persona),
    findall(Atractivo,
            (figurita(Figurita), member(Figurita, Figuritas),
             atractivoFigurita(Figurita, Atractivo)),
            Atractivos),
    sumlist(Atractivos, SumaAtractivo),
    hayUnaRara(Figuritas, Extra),
    Puntaje is SumaAtractivo + Extra.

%esInteresanteCanje(Persona, OtraPersona, FiguritasDadas, FiguritasRecibidas, Puntaje)
esInteresanteCanje(Persona, _, _, FiguritasRecibidas, Puntaje):-
    coleccionista(Persona),
    findall(Atractivo,
        (
            member(Figurita, FiguritasRecibidas),
            not(tieneFigurita(Persona, Figurita)),
            atractivoFigurita(Figurita, Atractivo)
        ),
        Atractivos),
    sumlist(Atractivos, SumaAtractivo),
    hayUnaRara(FiguritasRecibidas, Extra),
    Puntaje is SumaAtractivo + Extra.

hayUnaRara(Figuritas, 20):-
    member(Figurita, Figuritas),
    esRara(Figurita).

hayUnaRara(Figuritas, 0):-
    forall(member(Figurita, Figuritas), not(esRara(Figurita))).

%8


%esCanjeValido(flor, andy, [4,7], [1,8]). -> Lo cumple y es cierto ya que si se ejecuta tieneFigurita a cada uno se obtendran los mismos.
%esCanjeValido(flor, andy, [1,7], [2,8]). -> No lo cumple ya que flor no tiene la 1, por lo que no es un canje valido.
esCanjeValido(Persona, OtraPersona, FiguritasDadas, FiguritasRecibidas):-
    forall((figurita(Figurita), member(Figurita, FiguritasDadas)), tieneFigurita(Persona, Figurita)),
    forall((figurita(Figurita), member(Figurita, FiguritasRecibidas)), tieneFigurita(OtraPersona, Figurita)).

paqueteValido(Figuritas) :-
    forall(figurita(Figurita), member(Figurita, Figuritas)).


%9

haceNegocio(Persona, canje(Persona, FiguritasDadas, _, FiguritasRecibidas)) :-
    member(Figurita, FiguritasRecibidas),
    esValiosa(Figurita),
    forall(member(FiguritaDada, FiguritasDadas), not(esValiosa(FiguritaDada))).


/*
Prueba:

Hay negocio si el emisor consigue una figu valiosa y este le da una figu no valiosa

la 5 no es valiosa -> si pablito le da la 5 a lala hace negocio.
                   -> Si lala le da la 1 por la 5 no hace negocio porque la 1 es valiosa y la 5 no.

la 4 es valiosa -> si andy le da la 4 a flor no hace negocio porque le estaria dando una valiosa
                -> Flor tampoco hace negocio porque si le da a andy la 1 tmb le estaria dando una figu valiosa
*/


%10


necesitaConUrgencia(Persona, Figurita):-
    figurita(Figurita),
    coleccionista(Persona),
    not(tieneFigurita(Persona, Figurita)),
    motivoParaUrgencia(Persona, Figurita).

motivoParaUrgencia(Persona, Figurita):-
    tieneTodasLasOtras(Persona, Figurita).

motivoParaUrgencia(Persona, Figurita):-
    esParteDelRompecabezasQueTiene(Persona, Figurita).

tieneTodasLasOtras(Persona, FiguritaFaltante):- 
    forall((figurita(Figu), Figu \= FiguritaFaltante), tieneFigurita(Persona, Figu)).

esParteDelRompecabezasQueTiene(Persona, Figurita):-
    tipoDeFigurita(Figurita, rompeCabezas(Imagen)),
    tipoDeFigurita(OtraFigurita, rompeCabezas(Imagen)),
    Figurita \= OtraFigurita,
    tieneFigurita(Persona, OtraFigurita).
