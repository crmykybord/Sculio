return {
  descriptions = {
    Mod = {
      Sculio = {
        name = 'Sculio',
        text = {
          'Un Mod Vanilla que busca agregar',
          'contenido nuevo a Balatro que se sienta',
          'como el original',
          '115 Comodines, 18 Tarots Invertidos, 8 Mejoras,',
          "4 Sellos y 4 Barajas",
          ' ',
          '{C:attention}Créditos:{}',
          '{C:money}crmykybord{}: Dibujo y Diseño',
          '{C:money}BrandonE{}: Desarrollador',
          '{C:money}chily{}: Ideas & Balance',
          '{C:money}Marffe{}: Desarrollador, Ideas y Traducción al Español',
          ' ',
          '{C:attention}Agradecimientos especiales (Ideas):{}',
          '{C:inactive}u/Spicy_burritos (Dunce Artwork + Concept), u/The_Math_Hatter,',
          '{C:inactive}u/Different_Ad2722, u/reilywalker195, u/Geekazoid213, u/CraftyCreeper64,',
          '{C:inactive}u/Jazzlike_Spirit_9943, u/Lazy_Tutor9447, Valunar, u/DrBacon27,',
          '{C:inactive}u/mysterygift17, u/-Error-69, u/charsol1545, u/santh91, u/TheFunny64074,',
          '{C:inactive}u/Any_Thanks, u/zapirate_2020, isaaciscrying, u/manurosadilla,',
          '{C:inactive}Soup_can54, HumanDactyl, __Heavy_Water, Toasty, Glamdring',
        }
      }
    },
    Other = {
      undiscovered_inverted = {
        name = 'Tarot Invertido sin descubrir',
        text = {
          'Encuentra o usa este Tarot Invertido',
          'para descubrirlo.',
        },
      },
      Sculio_refrigerable_jokers = {
        name = 'Comodines de Comida',
        text = {
          'Cualquier {C:attention}Comodín{}',
          'que sea {C:attention}Comida{}'
        }
      },
      Sculio_ailments = {
        name = 'Enfermedades',
        text = {
          'Los Stickers {C:attention}Eterno{},',
          '{C:attention}Perecedero{} y {C:attention}Alquiler{}'
        }
      },
      sculio_inverted_seal = {
        name = 'Sello Invertido',
        text = {
          'Crea un {C:inverted}Tarot Invertido{}',
          'al descartar esta carta',
        },
      },
      p_Sculio_inverted_normal = {
        name = '¿Paquete Arcano?',
        text = {
          'Elige {C:attention}#1#{} de hasta {C:attention}#2#{} cartas',
          'del {C:inverted}Tarot Invertido{}',
          'para usar de inmediato',
        },
      },
      p_Sculio_inverted_jumbo = {
        name = '¿Paquete Arcano jumbo?',
        text = {
          'Elige {C:attention}#1#{} de hasta {C:attention}#2#{} cartas',
          'del {C:inverted}Tarot Invertido{}',
          'para usar de inmediato',
        },
      },
      p_Sculio_inverted_mega = {
        name = '¿Mega Paquete Arcano?',
        text = {
          'Elige {C:attention}#1#{} de hasta {C:attention}#2#{} cartas',
          'del {C:inverted}Tarot Invertido{}',
          'para usar de inmediato',
        },
      },
      sculio_seeking_seal = {
        name = 'Sello Buscador',
        text = {
          'Al {C:attention}descartarse{}, elige',
          '{C:attention}1{} carta de tu {C:attention}Baraja{}',
          'y sácala a la mano',
        },
      },
      sculio_orange_seal = {
        name = 'Sello Naranja',
        text = {
          '{C:attention}+1{} {C:green}renovación{}',
          "adicional en la tienda",
        },
      },
      sculio_black_seal = {
        name = 'Sello Negro',
        text = {
          'En mano, se anota como si se jugara',
          'con todos sus efectos',
          'Si se juega, se debilita durante esa jugada',
        },
      },
    },
    Joker = {
      -- 1. Schrödinger's Joker
      j_Sculio_schrodinger = { 
        name = '{s:0.8}Comodín de Schrödinger{}',
        text = {
          'Prob. de {C:green}#1# en #2#{} de',
          'otorgar {X:mult,C:white}X#3#{} Multi'
          },
        },
      -- 2. Impossible Stairs
      j_Sculio_impossible_stairs = { 
        name = 'Escaleras Imposibles',
        text = {
          'Este comodín gana entre {C:mult}+#3#{}',
          'y {C:mult}#2#{} Multi por mano jugada.',
          'Se {C:red}destruye{} si el Multi llega a {C:mult}+#4#{}',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)'
          },
        },
      -- 3. House Party
      j_Sculio_house_party = {
        name = 'Fiesta en Casa',
        text = {
          'Gana {X:mult,C:white}X#2#{} Multi por cada',
          'mano que contenga un {C:attention}Full House{}',
          'que hayas anotado {C:attention}consecutivamente{}',
          '{C:inactive}(Actualmente {X:mult,C:white}X#1#{}{C:inactive} Multi)',
          },
      },
      -- 4. Verified User
      j_Sculio_verified = {
        name = 'Usuario Verificado',
        text = {
          'Las cartas con {C:blue}Sello Azul{}',
          'salen primero de la baraja'
        },
      },
      -- 5. Schrödinger's Joker
      j_Sculio_stonks = {
        name = 'Comodín Inversionista',
        text = {
          'Obtiene {C:mult}+1{} Multi por cada',
          '{C:money}$1{} de {C:attention}interés{} generado',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)'
        },
      },
      -- 6. Gold ore
      j_Sculio_gold_ore = {
        name = 'Oro Bruto',
        text = {
          'Las {C:attention}Cartas de Piedra{}',
          'anotadas otorgan {C:money}$3{}'
        },
      },
      -- 7. Pop Star
      j_Sculio_pop_star = {
        name = 'Estrella Pop',
        text = {
          'Prob. de {C:green}#1# en #2#{} de otorgar',
          'una {C:attention}mejora al azar{}',
          'a las {C:attention}cartas anotadas{},',
        },
      },
      -- 8. Addiction
      j_Sculio_addiction = {
        name = 'Adicción',
        text = {
          'Si juegas tu {C:attention}mano más jugada{},',
          'cada {C:attention}carta{} anotada gana {C:chips}fichas{}',
          'iguales a la {C:attention}mitad de veces que{}',
          '{C:attention}haya jugado la mano{}'
        },
      },      
      -- 9. Gumball Machine
      j_Sculio_gumball = {
        name = 'Maquina de Chicle',
        text = {
          '{C:mult}+#2#{} Multi al abrir {C:attention}paquetes potenciadores{}',
          '{C:mult}#3#{} Multi al omitir {C:attention}paquetes potenciadores{}',
          'Se destruye al llegar a {C:mult}+#4#{} Multi',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)'
        },
      },
      -- 10. Anatomy
      j_Sculio_anatomy = {
        name = 'Anatomía',
        text = {
          'Cada {C:attention}carta enumerada{} tiene una',
          'prob. {C:green}#1# en #2#{} más sus',
          '{C:chips}fichas{} base de reactivarse',
        }
      },  
      -- 11. Handheld
      j_Sculio_handheld = {
        name = 'Juego Retro',
        text = {
          'Otorga la última {C:attention}Mejora{} obtenida',
          'a la {C:attention}primera carta anotada{}',
          '{C:inactive}(Actualmente: #1#){}',
        },
      },
      -- 12. Crime Scene
      j_Sculio_crime_scene = {
        name = 'Escena del Crimen',
        text = {
          'Si la {C:attention}primera mano{} de la ronda',
          'es {C:attention}1{} carta, obtiene la {C:attention}mitad{}',
          'de las {C:blue}fichas base{} de la carta',
          'jugada como {C:red}multi{}',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)'
        },
      }, 
      -- 13. Joker Cutout
      j_Sculio_cutout = {
        name = 'Comodín Cortado',
        text = {
          '{X:red,C:white} X#1# {} Multi por cada',
          'ranura de {C:attention}Comodín{} ocupada',
          '{C:inactive}(Actualmente {X:red,C:white} X#2# {C:inactive} Multi)',
          '{C:inactive,s:0.7}(No se cuenta a si mismo)',
        },
      }, 
      -- 14. Figurine
      j_Sculio_figurine = {
        name = 'Figurita',
        text = {
          'Al vender comodines con {C:attention}edición{}, este',
          'gana las {C:attention}mejoras de la edición{}',
          '{C:inactive,s:0.8}(Actualmente {C:chips,s:0.8}+#1#{}{C:inactive,s:0.8} Fichas, {C:mult,s:0.8}+#2#{}{C:inactive,s:0.8} Multi, {X:mult,C:white,s:0.8}X#3#{}{C:inactive,s:0.8} Multi)'
        },
      }, 
      -- Texto alternativo con Fichas X de Figurita (se aplica si existe una edición con Fichas X)
      j_Sculio_figurine_xchips = {
        name = 'Figurita',
        text = {
          'Al vender comodines con {C:attention}edición{}, este',
          'gana las {C:attention}mejoras de la edición{}',
          '{C:inactive,s:0.8}(Actualmente {C:chips,s:0.8}+#1#{}{C:inactive,s:0.8} Fichas, {C:mult,s:0.8}+#2#{}{C:inactive,s:0.8} Multi, {X:mult,C:white,s:0.8}X#3#{}{C:inactive,s:0.8} Multi y {X:chips,C:white,s:0.8}X#4#{}{C:inactive,s:0.8} Fichas)',
        },
      }, 
      -- 15. Crooked Joker
      j_Sculio_crooked = {
        name = 'Comodín Mafioso',
        text = {
          '{C:attention}+#1#{} al tamaño de mano, te cobra',
          '{C:money}$#2#{} al seleccionar una ciega.',
          'te abandona si no tienes {C:money}dinero{}',
        },
      }, 
      -- 16. Reach
      j_Sculio_reach = {
        name = 'Mano Pegajosa',
        text = {
          'Previene la muerte y se {S:1.1,C:red,E:2}destruye{}.',
          'Otorga {C:blue}+#1#{} mano adicional si tu puntuación',
          'fue al menos el {C:attention}#2#%{} de lo requeriado',
        },
      },
      -- 17. Mad Scientist
      j_Sculio_mad_scientist = {
        name = 'Cientifico Loco',
        text = {
          'Al seleccionar una {C:attention}ciega{},',
          'cambia al comodín de su derecha',
          'en otro de la misma {C:attention}rareza{}',
        }
      },
      -- 18. Chicken Coupon
      j_Sculio_kfc = {
        name = 'Vale de Comida',
        text = {
        'Roba {C:money}$#2#{} del {C:attention}valor de venta{} de los',
        'otros {C:attention}comodines{} al final de la ciega y',
        'gana {X:mult,C:white}X#3#{} Multi igual al dinero {C:money}$#4#{} tomado',
        '{C:inactive}(Actualmente {X:mult,C:white}X#1#{}{C:inactive} Multi)'
        }
      },
      -- 19. Dunce
      j_Sculio_dunce = {
        name = 'Tarado',
        text = {
        'Copia la habilidad del comodín',
        'del {C:attention}extremo derecho{} y debilita',
        'el comodín a su {C:attention}derecha{}',
        "durante la mano jugada",
        }
      },
      -- 20. Frequent Flyer
      j_Sculio_frequent_flyer = {
        name = 'Cliente Frecuente',
        text = {
          'Cada {C:money}$#4#{} {C:inactive}[$#5#]{} gastados',
          'en la tienda, dévuelve {C:money}$#1#{}',
          'y gana {C:mult}+#3# Multi{}',
          '{C:inactive}(Actualmente {C:mult}+#2#{}{C:inactive} Multi)'
        },
      },
      -- 21. Sticky Keys
      j_Sculio_sticky_keys = {
        name = 'Tecla Atascada',
        text = {
          'Otorga {C:mult}Multi{} igual a {attention}X2{} veces',
          'las {C:chips}fichas base{} de la {C:attention}primera{}',
          '{C:attention}carta jugada{} al inicio de cada Apuesta',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)',
        }
      }, 
      -- 22. Signage
      j_Sculio_signage = {
        name = 'Baño Público',
        text = {
          'Solo aparecerán',
          '{C:attention}Comodines{} en la tienda',
          "{C:inactive,s:0.8}No interfiere con los Vales{}"
        },
      }, 
      -- 23. Jokerium
      j_Sculio_jokerium = {
        name = 'Jokerium',
        text = {
          'Sube de nivel {C:planet}todas las manos{}',
          'al derrotar una {C:attention}Ciega Jefe{}',
        },
      }, 
      -- 24. Effigy
      j_Sculio_effigy = {
        name = 'Efigie',
        text = {
          'Copia la habilidad de',
          'un {C:attention}Comodín{} al azar',
        },
      }, 
      -- 25. Bad Trip
      j_Sculio_bad_trip = {
        name = 'Mala Nota',
        text = {
          'Después {C:attention}#1#{} {C:inactive}({C:attention}#2#{C:inactive}/#1#){} rondas, vende esta',
          'carta para {C:attention}aleatorizar{} {C:red}todas{}',
          'las cartas de tu baraja',
        },
      }, 
      -- 26. Receipt
      j_Sculio_receipt = {
          name = 'Recibo',
          text = {
          'Vende esta carta para',
          'crea una {C:attention}etiqueta de vale{}',
        },
      }, 
      -- 27. Unstoppable Force
      j_Sculio_unstoppable = {
        name = 'Fuerza Imparable',
        text = {
          'Cada que {C:attention}vendes{} este, gana',
          '{X:mult,C:white}X#2# {} Multi y este {C:attention}volverá en',
          '{C:attention}la siguiente tienda{}.',
          '{C:attention}Su valor de venta{} comienza en {C:money}$#3#{}',
          '{C:inactive}(Actualmente {X:mult,C:white} X#1# {C:inactive} Multi)',
        },
      }, 
      -- 28. Refrigerator
      j_Sculio_refrigerator = {
        name = 'Nevera',
        text = {
          'Los {C:attention}Comodines de comida{}',
          'a su derecha no pueden',
          "{C:attention}decaer{}, {C:attention}expirar{}",
        },
      }, 
      -- 29. Hammer and Chisel
      j_Sculio_hammer_and_chisel = {
        name = 'Martillo y Cinsel',
        text = {
          'Las {C:attention}Cartas de Piedra{}',
          'anotadas ganan {C:chips}+#3#{} fichas',
          'y tienen una prob. de',
          '{C:green}#1# en #2#{} de {C:red}destruirse{}',
        },
      }, 
      -- 30. Prescription
      j_Sculio_prescription = { 
        name = 'Prescripción',
        text = {
          'Después de {C:attention}#1#{} rondas {C:inactive}({C:attention}#2#{C:inactive}/#1#){}, vende este',
          'comodín para {C:attention}remover{} todas las',
          '{C:attention}enfermedades{} de tus {C:attention}comodines',
          'y {C:attention}restaurar perecibles caducados{}',
        },
      },
      -- 31. Intuition
      j_Sculio_intuition = {
        name = 'Intuición',
        text = {
          'Las cartas anotadas tienen una',
          'prob. de {C:green}#1# en #2#{} de copiar',
          'el efecto de las cartas',
          '{C:attention}mejoradas{} en mano',
        },
      },
      -- 32. Sensory Overload
      j_Sculio_sensory_overload = {
        name = 'Sobrecarga Sensorial',
        text = {
          'Recibes {C:money}$#1#{} cada {C:attention}#2#{} {C:inactive}[#3#]{} {C:attention}activaciones{}',
          'de otros Comodines',
        },
      }, 
      -- 33. Cloning Vat
      j_Sculio_cloning_vat = {
        name = 'Tanque de Clonación',
        text = {
          'Tu {C:attention}Categoría más común{} aparece en',
          'la tienda y {C:attention}Paquetes Estándar{} y',
          'siempre tiene al menos una {C:attention}Mejora{},',
          '{C:dark_edition}Edición{} o {C:attention}Sello{}',
        },
      },
      -- 34. Rorschach
      j_Sculio_rorschach = {
        name = 'Comodín Rorschach',
        text = {
          'Las cartas de tu primer {C:red}descarte{}',
          'serán sacadas primero en la {C:attention}siguiente ciega{}',
          'mientras este comodín{C:attention} este al extremo derecho{}',
        },
      }, 
      -- 35. Critical Failure
      j_Sculio_critical_failure = {
        name = 'Error Critico',
        text = {
          'Gana {X:mult,C:white}X#2#{} Multi cada vez',
          'que una {C:attention}carta de la suerte{}',
          '{C:red}no se activa{}; se reinicia',
          'al final de la ronda',
          '{C:inactive}(Actualmente {X:mult,C:white} X#1# {C:inactive} Multi)'
        },
      }, 
      -- 36. Pyromaniac
      j_Sculio_pyromaniac = {
        name = 'Piromaniaco',
        text = {
          'Si tu {C:attention}primera mano{} es tu {C:attention}mano{}',
          '{C:attention}más jugada{}, {C:planet}subes de nivel{}',
          '{C:planet}{} la mano y {C:red}destruyes{} las',
          'cartas anotadas'
        },
      }, 
      -- 37. Pharaoh
      j_Sculio_pharaoh = {
        name = 'Faraón',
        text = {
          '{C:red}Debilita{} todas las {C:attention}cartas{}',
          '{C:attention}enumeradas{} y las {C:attention}cartas de figura{}',
          'otorgan {X:mult,C:white}X#1#{} al anotar'
        },
      }, 
      -- 38. Soup Can
      j_Sculio_soup = {
        name = 'Lata de Sopa',
        text = {
          'Gana {X:mult,C:white}X#2#{} Multi',
          'por cada {C:blue}mano{} jugada',
          '{C:attention,s:0.8}Máximo{} {X:mult,C:white,s:0.8}X#3#{} Multi',
          '{C:inactive,s:0.8}(Actualmente {X:mult,C:white,s:0.8}X#1#{}{C:inactive,s:0.8} Multi)',
        },
      }, 
      -- 39. Treachery
      j_Sculio_pipe = {
        name = 'Comodín Altanero',
        text = {
          '{C:blue}-1 Mano{}, {C:red}-1 Descarte{}',
          'Después de {C:attention}#1#{} rondas, vende este',
          "comodín para otorgar edición",
          "{C:dark_edition}negativa{} a un {C:attention}comodín{} al azar",
          "{C:inactive}(Actualmente {C:attention}#2#{C:inactive}/#1#)"
        },
      }, 
      -- 40. Nametag
      j_Sculio_nametag = {
        name = 'Escarapela',
        text = {
          'Gana {X:mult,C:white}X#2#{} Multi por cada',
          'cada {C:attention}Comodín{} vendido',
          '{C:inactive}(Actualmente {X:mult,C:white} X#1# {C:inactive} Multi)'
        },
      }, 
      -- 41. Binary Joker
      j_Sculio_binary = {
        name = 'Comodín Binario',
        text = {
          'Las cartas sacadas al inicio de la ronda',
          'tienen una prob. de {C:green}#1# en #2#{} de',
          'otorgar {C:chips}+#3#{} Fichas o {C:mult}+#4#{} Multi',
          '{C:inactive}(Actualmente {C:chips}+#5#{}{C:inactive} Fichas y {C:mult}+#6#{} {C:inactive}Multi)'
        },
      }, 
      -- 42. Red Dragon
      j_Sculio_mahjong = {
        name = 'Pieza de Mahjong',
        text = {
          'Obtiene {C:chips}+#2#{} fichas si la mano',
          'contiene un {C:attention}par mayor a 7{}',
          'y un {C:attention}par menor a 7{}',
          '{C:inactive}(Actualmente {C:chips}+#1#{}{C:inactive} Fichas)',
        },
      }, 
      -- 43. Auto Battle
      j_Sculio_earthbound = {
        name = 'Combate Automático',
        text = {
          '{X:mult,C:white}X#1#{} Multi',
          '{C:attention}Automaticamente{} selecciona',
          'la mejor {C:attention}mano{} disponible',
          "{C:inactive,s:0.8}(No puedes seleccionar tus cartas){}"
        },
      }, 
      -- 44. Car sale
      j_Sculio_wacky = {
        name = 'Venta de Autos',
        text = {
          'Crea una copia de {C:tarot}El Loco{} si la mano',
          'anota un {C:attention}#1#%{} de las fichas requeridas',
          '{C:inactive}(Debe haber espacio){}'
        }
      }, 
      -- 45. Craft Joker
      j_Sculio_craft_joker = {
        name = 'Comodín Artesanal',
        text = {
          'La primera carta anotada otorga',
          'sus {C:chips}fichas base{} como {C:mult}Multi{}',
        },
      },
      -- 46. Spare Cash
      j_Sculio_cash = {
        name = 'Sencillo',
        text = {
          'Recupera {C:money}$#1#{} en la primera',
          'compra de cada ronda'
        },
      },
      -- 47. Jimbo Says
      j_Sculio_jimbo_says = {
        name = 'Jimbo Dice',
        text = {
          'La primera vez que juegas',
          'un {C:attention}Color{} de {V:1}#1#{} crea',
          'una {C:attention}etiqueta{} al azar',
          '{C:inactive,s:0.8}(El palo cambia cada ronda){}'
        },
      },
      -- 48. Joker Metro
      j_Sculio_joker_metro = {
        name = 'Metro Comodín',
        text = {
          'Al derrotar una {C:attention}Ciega Jefe{},',
          'otorga una {C:attention}Mejora{}, {C:attention}Sello{}',
          'o {C:dark_edition}Edición{} al azar',
          'a {C:attention}#1#{} cartas de tu Baraja',
        },
      },
      -- 49. Gladiator Joker
      j_Sculio_gladiator = {
        name = 'Comodín Gladiador',
        text = {
          'Gana {C:mult}+Multi{} igual a',
          'las {C:attention}fichas base{} de',
          'cartas {C:attention}destruidas{}',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)'
        },
      },
      -- 50. Jokes against Humanity
      j_Sculio_jokes_against_humanity = {
        name = 'Chistes Contra la Humanidad',
        text = {
          '{X:mult,C:white}X#1#{} Multi',
          'Prob. de {C:green}#2# en #3#{} de {C:attention}debilitar{}',
          '2 {C:attention}comodines{} al azar',
          'antes de cada mano'
        },
      },
      -- 51. Letter Tile
      j_Sculio_letter_tile = {
        name = 'Ficha de Letra',
        text = {
          'Las {C:attention}Jotas{} anotadas otorgan',
          '{C:mult}+#1#{} Multi al anotar',
        },
      },
      -- 52. Untextured Joker
      j_Sculio_untextured = {
        name = 'Comodín Sin Textura',
        text = {
          'Las {C:attention}Cartas Versátiles{}',
          'otorgan {C:mult}+#1#{} Multi por cada',
          '{C:attention}Carta Versátil{} en tu baraja',
          '{C:inactive}(Actualmente {C:mult}+#2#{}{C:inactive} Multi)',
        },
      },
      -- 53. The Leader
      j_Sculio_leader = {
        name = 'El Líder',
        text = {
          'Al jugar {C:attention}Carta más Alta{},',
          'añade {C:mult}+#1#{} Multi por cada vez',
          'que se jugó anteriormente',
          '{C:inactive}(Actualmente {C:mult}+#2#{}{C:inactive} Multi)'
        },
      },
      -- 54. Sheriff
      j_Sculio_sheriff = {
        name = 'Sheriff',
        text = {
          '{X:mult,C:white}X#1#{} Multi por cada',
          '{C:attention}Ciega Jefe{} derrotada',
          '{C:inactive}(Actualmente ({X:mult,C:white}X#2#{}{C:inactive} Multi)'
        },
      },
      -- 55. Computer Virus
      j_Sculio_computer_virus = {
        name = 'Virus Informático',
        text = {
          'Al derrotar una {C:attention}Ciega Jefe{}, {C:red}destruye{}',
          'el {C:attention}Comodín{} del extremo derecho',
          'y crea un {C:common}Comodín Común{} con',
          'edición {C:dark_edition}Negativa{} o {C:dark_edition}Polícroma{}'
        },
      },
      -- 56. Manilla Folder
      j_Sculio_manilla_folder = {
        name = 'Carpeta Manila',
        text = {
          'Al jugar una {C:attention}mano secreta{},',
          'rellena los espacios vacíos de',
          '{C:attention}Consumibles{} al azar',
          '{C:inactive}(Debe haber espacio){}',
        },
      },
      -- 57. Nonogram Joker
      j_Sculio_nonogram_joker = {
        name = 'Comodín Nonograma',
        text = {
          'Las cartas anotadas alternan',
          '{C:chips}+#1#{} Fichas y {C:mult}+#2#{} Multi',
        },
      },
      -- 58. Telephone
      j_Sculio_telephone = {
        name = 'Teléfono',
        text = {
          'Los {C:attention}#1#{} anotados son',
          '{C:attention}reactivados{}',
          '{C:inactive,s:0.8}Cambia cada ronda{}',
        },
      },
      -- 59. Joker of Nothing
      j_Sculio_joker_of_nothing = {
        name = 'Comodín de Nada',
        text = {
          'Los {C:attention}Reyes{} anotados otorgan',
          '{X:mult,C:white}X#1#{} Multi por cada {C:attention}categoría{}',
          'faltante en tu baraja',
          '{C:inactive}(#2# categorías faltantes, {X:mult,C:white}X#3#{}{C:inactive} Multi)'
        },
      },
      -- 60. Game Package
      j_Sculio_game_package = {
        name = 'Cartucho de Juego',
        text = {
          'Los {C:attention}2{} y {C:attention}4{} en mano',
          'otorgan {X:mult,C:white}X#1#{} Multi por',
          "cada carta jugada",
        },
      },
      -- 61. Lost Keys
      j_Sculio_lost_keys = {
        name = 'Llaves Perdidas',
        text = {
          'Tras derrotar cualquier {C:attention}ciega{},',
          'la {C:money}Tienda{} tiene {C:attention}#1#{} {C:attention}paquetes{}',
          '{C:attention}potenciadores{} gratis',
        },
      },
      -- 62. Gun Target
      j_Sculio_gun_target = {
        name = 'Objetivo de Práctica',
        text = {
          'Ganas {C:money}$#1#{} al derrotar',
          'una {C:attention}Ciega Pequeña{}',
        },
      },
      -- 63. ECG Joker
      j_Sculio_ecg = {
        name = 'Comodín ECG',
        text = {
          'Si te quedas sin manos, otorga',
          '{C:blue}+1{} mano y {C:red}+1{} descarte',
          '{C:inactive,s:0.8}(1 vez por ronda){}',
        },
      },
      -- 64. Test Dummy
      j_Sculio_test_dummy = {
        name = 'Muñeco de Prueba',
        text = {
          'Obtiene {X:chips,C:white}X#1#{} Fichas por',
          'cada {C:attention}Carta de Vidrio{} destruida',
          '{C:inactive}(Actualmente {X:chips,C:white}X#2#{}{C:inactive} Fichas)',
        },
      },
      -- 65. The Joker is Watching
      j_Sculio_joker_watching = {
        name = 'El Comodín nos Observa',
        text = {
          '{C:attention}Reactiva{} las cartas anotadas',
          'si hay un {C:attention}Rey{} en mano',
        },
      },
      -- 66. LED Joker
      j_Sculio_led = {
        name = 'Comodín LED',
        text = {
          'Gana {C:mult}+#2#{} Multi por cada',
          '{C:attention}carta{} comprada en la {C:money}Tienda{}',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)',
        },
      },
      -- 67. Blue Comet
      j_Sculio_blue_comet = {
        name = 'Cometa Azul',
        text = {
          'Al derrotar una {C:attention}Ciega Jefe{},',
          '{C:planet}sube de nivel{} tu mano',
          '{C:attention}más jugada{}',
        },
      },
      -- 68. Dong Fang
      j_Sculio_dong_fang = {
        name = 'Dong Fang',
        text = {
          'Obtiene {C:mult}+#2#{} Multi por cada',
          '{C:attention}Carta Errante{} descartada',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)',
        },
      },
      -- 69. Pipe Dream
      j_Sculio_pipe_dream = {
        name = 'Ilusión de Tuberías',
        text = {
          'Las cartas anotadas tienen una',
          'prob. de {C:green}#1# en #2#{} de otorgar',
          '{C:chips}+#3#{} Fichas',
        },
      },
      -- 70. Autopsy Form
      j_Sculio_autopsy_form = {
        name = 'Formulario de Autopsia',
        text = {
          'Obtiene {C:mult}+#2#{} Multi por cada',
          '{C:attention}carta mejorada{} destruida',
          'Pierde {C:mult}-#3#{} Multi por mano jugada',
          '{C:inactive}(Actualmente {C:mult}+#1#{}{C:inactive} Multi)',
        },
      },
      -- 71. Manuscript
      j_Sculio_manuscript = {
        name = 'Manuscrito',
        text = {
          'Obtiene {C:chips}+#2#{} Fichas cada vez que',
          'una {C:attention}Carta Profana{} anota',
          '{C:inactive}(Actualmente {C:chips}+#1#{}{C:inactive} Fichas)',
        },
      },
      -- 72. Toxic Terry
      j_Sculio_toxic_terry = {
        name = 'Tomás Tóxico',
        text = {
          'Remueve las {C:attention}Mejoras{} de las',
          'cartas jugadas y otorga {C:money}$#1#{} por',
          'cada {C:attention}Mejora removida{}',
        },
      },
      -- 73. Eerie Statue
      j_Sculio_eerie_statue = {
        name = 'Estatua Inquietante',
        text = {
          'Al usar una carta de {C:tarot}Tarot{},',
          'hay una prob. de {C:green}#1# en #2#{} de',
          'obtener su contraparte {C:inverted}invertida{}',
          '{C:inactive}(Debe haber espacio){}',
        },
      },
      -- 74. You're Being Recorded
      j_Sculio_surveillance = {
        name = 'Estás Siendo Grabado',
        text = {
          'Obtiene {C:mult}+#1#{} Multi por cada',
          '{C:attention}carta de figura{} sacada',
          'al iniciar una ronda',
          '{C:inactive}(Actualmente {C:mult}+#2#{}{C:inactive} Multi)',
        },
      },
      -- 75. Director's Clapperboard
      j_Sculio_director_clapperboard = {
        name = 'Claqueta de Director',
        text = {
          'Obtiene {X:mult,C:white}X#1#{} Multi por cada',
          '{C:attention}carta anotada{}, se reinicia',
          'al final de la ronda',
          '{C:inactive}(Actualmente {X:mult,C:white}X#2#{}{C:inactive} Multi)',
        },
      },
      -- 76. Getaway Card
      j_Sculio_getaway_card = {
        name = 'Carta de Escape',
        text = {
          'Vende esta carta para {C:attention}ganar{}',
          'la {C:attention}Ciega{} inmediatamente',
        },
      },
      -- 77. Vintage Comic
      j_Sculio_vintage_comic = {
        name = 'Cómic Vintage',
        text = {
          'Las {C:attention}Cartas de Acero{} anotadas',
          'son {C:attention}reactivadas{} {C:attention}#1#{} veces',
        },
      },
      -- 78. Evidence Board
      j_Sculio_evidence_board = {
        name = 'Tablero de Evidencias',
        text = {
          'Crea el {C:inverted}Tarot Invertido{} del',
          'primer {C:attention}palo anotado{} cada ronda',
          '{C:inactive}(Debe haber espacio){}',
        },
      },
      -- 79. Portcullis
      j_Sculio_portcullis = {
        name = 'Rastra',
        text = {
          'Las {C:attention}Cartas Falange{}',
          'se {C:attention}reactivan{} al jugarse',
        },
      },
      -- 80. Mugshot
      j_Sculio_mugshot = {
        name = 'Foto Policial',
        text = {
          'Las {C:attention}Cartas Errantes{}',
          'otorgan {C:money}$#1#{} al descartarse',
        },
      },
      -- 81. Nervous Wreck
      j_Sculio_nervous_wreck = {
        name = 'Comodín Nervioso',
        text = {
          '{X:mult,C:white}X#1#{} Multi, se reactiva',
          '{C:attention}1 vez adicional{} por',
          '{C:attention}Carta Multi{} anotada',
        },
      },
      -- 82. Dodecahedron
      j_Sculio_dodecahedron = {
        name = 'Dodecaedro',
        text = {
          '{C:inactive}¿Hace algo?{}',
        },
      },
      -- 83. Fun Guy
      j_Sculio_fun_guy = {
        name = 'Hongo parasitario',
        text = {
          '{C:attention}Al destruir{} una carta,',
          '{C:attention}#1#{} cartas al azar de tu mano',
          'obtienen la {C:attention}categoría{} de',
          'la carta destruida',
        },
      },
      -- 84. Scrawlings
      j_Sculio_scrawlings = {
        name = 'Garabatos',
        text = {
          'Las {C:attention}Cartas Experimentales{}',
          'anotadas tienen una prob. de',
          '{C:green}#1# en #2#{} de crear una',
          '{C:attention}etiqueta doble{}',
        },
      },
      -- 85. Hoarder
      j_Sculio_hoarder = {
        name = 'Bóveda',
        text = {
          'Crea {C:tarot}El Ermitaño{} si',
          'dejas la tienda sin gastar',
          '{C:inactive}(Debe haber espacio){}',
        },
      },
      -- 86. Welcome Mat
      j_Sculio_welcome_mat = {
        name = 'Tapete de Bienvenida',
        text = {
          'Las {C:attention}cartas anotadas{} otorgan',
          '{X:mult,C:white}X#1#{} Multi si la mano jugada',
          'contiene un {C:attention}Full House{}',
        },
      },
      -- 87. Skipping Stones
      j_Sculio_skipping_stones = {
        name = 'Rocas Saltarinas',
        text = {
          'Retrocedes {C:attention}1 Apuesta{}',
          "por cada #2# {C:inactive}(#1#/#2#){} {C:attention}paquetes{}",
          '{C:attention}potenciadores{} omitidos',
        },
      },
      -- 88. Top 10 Joker!!!
      j_Sculio_top_10_joker = {
        name = 'top 10 joker!!!',
        text = {
          'La {C:attention}primera vez{} que anotes un',
          '{C:attention}#1#{}, crea un Comodín',
          '{V:1}#2#{} {C:inactive}(#3#/#4#)',
          '{C:inactive}(Debe haber espacio){}',
        },
      },
      -- 89. Mouse Art
      j_Sculio_mouse_art = {
        name = 'Arte de Paint',
        text = {
          'Las Cartas {C:attention}Versatiles{}',
          'tienen el efecto de otra',
          '{C:attention}Mejora{} al azar',
          '{C:inactive}(Copiando: #1#){}',
        },
      },
      -- 90. Anonymity
      j_Sculio_anonymity = {
        name = 'Anonimato',
        text = {
          'Las {C:attention}cartas de figura{} siempre salen',
          'boca abajo y este comodín obtiene',
          '{C:mult}+#1#{} Multi por cada carta',
          'boca abajo que anota',
          '{C:inactive}(Actualmente {C:mult}+#2#{C:inactive} Multi){}',
        },
      },
      -- 91. Jar of Dill
      j_Sculio_jar_of_dill = {
        name = 'Frasco de Eneldo',
        text = {
          'Al destruir una {C:attention}Carta de la Suerte{},',
          'aumenta en {C:green}+0.25{} a todas',
          "las {C:green}probabilidades{} {C:inactive}(Máx. {C:green}+5{}{C:inactive}){}",
          '{C:inactive}(Actualmente {C:green}+#1#{C:inactive}){}',
        },
      },
      -- 92. Red Dacca
      j_Sculio_red_dacca = { -- This type of banana is so sweet, sometimes I cant handle it
        name = 'Red Dacca',
        text = {
          '{C:mult}+#1#{} Multi',
          'Prob. de {C:green}#2# en #3#{} de',
          'consumirse al final de la ronda',
        },
      },
      -- 93. Joker Hazard
      j_Sculio_joker_hazard = {
        name = 'Comic Cínico',
        text = {
          {
          'Cuando se destruye un {C:attention}Comodín{},',
          'otorga {C:attention}+#3#{} al',
          "{C:attention}tamaño de mano{} {C:inactive}(Máx. {C:attention}#5#{C:inactive})",
          '{C:inactive}(Actualmente {C:attention}+#4#{C:inactive}){}',
          },
          {
          'Prob. de {C:green}#1# en #2#{} de {C:red}destruir{} al {C:attention}Comodín{}',
          'de la izquierda al final de la ronda',
          },
        },
      },
      -- 94. Walk of Fame
      j_Sculio_walk_of_fame = {
        name = 'Paseo de la Fama',
        text = {
          'Al derrotar una {C:attention}Ciega Jefe{},',
          'otorga una {C:dark_edition}Edición{} a un',
          '{C:attention}Comodín{} al azar',
        },
      },
      -- 95. Crossroads
      j_Sculio_crossroads = {
        name = 'Encrucijada',
        text = {
          {
          'Si descartas exactamente {C:attention}1{} carta,',
          'crea un {C:attention}Consumible{} al azar',
          '{C:inactive}(Debe haber espacio){}',
          '{C:inactive,s:0.8}(Solo se activa un efecto por ronda){}',
          },
          {
          'Si tu {C:attention}primera mano{} de la ronda',
          'tiene solo {C:attention}1{} carta, crea un',
          '{C:attention}Comodín{} al azar',
          '{C:inactive}(Debe haber espacio){}',
          '{C:inactive,s:0.8}(Solo se activa un efecto por ronda){}',
          }
        },
      },
      -- 96. Pinball Machine
      j_Sculio_pinball_machine = {
        name = 'Máquina de Pinball',
        text = {
          'Si tu mano jugada contiene un',
          '{C:attention}Color{}, las cartas anotadas otorgan',
          '{C:chips}+#1#{} Fichas, {C:mult}+#2#{} Multi o {C:money}$#3#{}',
        },
      },
      -- 97. Rubberhose Joker
      j_Sculio_rubberhose_joker = {
        name = 'Comodín Rubberhose',
        text = {
          'Obtiene {X:mult,C:white}X#1#{} Multi por cada carta',
          'de {C:spades}Espadas{} o {C:clubs}Tréboles{} en tu Baraja',
          '{C:inactive}(Actualmente {X:mult,C:white}X#2#{}{C:inactive} Multi){}',
        },
      },
      -- 98. Cartomancer?
      j_Sculio_cartomante = {
        name = '¿Cartomante?',
        text = {
          'Crea un {C:inverted}Tarot Invertido{} al',
          'azar al seleccionar una ciega',
          '{C:inactive}(Debe haber espacio){}',
        },
      },
      -- 100. Puck
      j_Sculio_puck = {
        name = 'Puck',
        text = {
          'Anotar cartas con {C:dark_edition}edición{} otorga',
          'sus {C:attention}bonificaciones{} a este comodín',
          '{C:inactive,s:0.8}(Actualmente {C:chips,s:0.8}+#1#{}{C:inactive,s:0.8} Fichas, {C:mult,s:0.8}+#2#{}{C:inactive,s:0.8} Multi, {X:mult,C:white,s:0.8}X#3#{}{C:inactive,s:0.8} Multi)'
        }
      },
      -- Puck XChips
      j_Sculio_puck_xchips = {
        name = 'Puck',
        text = {
          'Anotar cartas con {C:dark_edition}edición{} otorga',
          'sus {C:attention}bonificaciones{} a este comodín',
          '{C:inactive,s:0.8}(Actualmente {C:chips,s:0.8}+#1#{}{C:inactive,s:0.8} Fichas, {C:mult,s:0.8}+#2#{}{C:inactive,s:0.8} Multi, {X:mult,C:white,s:0.8}X#3#{}{C:inactive,s:0.8} Multi y {X:chips,C:white,s:0.8}X#4#{}{C:inactive,s:0.8} Fichas)',
        }
      },
      -- 101. Cuprite
      j_Sculio_cuprite = {
        name = 'Cuprita',
        text = {
          'Obtiene {X:mult,C:white}X#1#{} Multi cada',
          '{C:attention}7 {C:inactive}(#3#/7){} {C:hearts}Corazones{} sacados',
          '{C:inactive}(Actualmente {X:mult,C:white}X#2#{}{C:inactive} Multi)'
        }
      },
      -- 102. Stibnite
      j_Sculio_stibnite = {
        name = 'Estibina',
        text = {
          'Obtiene {C:chips}+#1#{} Fichas cada',
          '{C:attention}7 {C:inactive}(#3#/7){} {C:spades}Espadas{} sacadas',
          '{C:inactive}(Actualmente {C:chips}+#2#{} {C:inactive}Fichas)'
        }
      },
      -- 103. Malachite
      j_Sculio_malachite = {
        name = 'Malaquita',
        text = {
          'Obtiene {C:mult}+#1#{} Multi cada',
          '{C:attention}7 {C:inactive}(#3#/7){} {C:clubs}Tréboles{} sacados',
          '{C:inactive}(Actualmente {C:mult}+#2#{} {C:inactive}Multi)'
        }
      },
      -- 104. Bismuth
      j_Sculio_bismuth = {
        name = 'Bismuto',
        text = {
          'Otorga {C:money}$#1#{} cada',
          '{C:attention}7 {C:inactive}(#2#/7){} {C:diamonds}Diamantes{} sacados'
        }
      },
      -- 105. Ambulance Chaser
      j_Sculio_ambulance_chaser = {
        name = 'Cazador de Ambulancias',
        text = {
          'Crea una carta del {C:tarot}Tarot{} al azar',
          'por cada mano jugada que',
          "no derrote la {C:attention}Ciega{}",
          '{C:inactive}(Debe haber espacio)'
        }
      },
      -- 106. Roll Call
      j_Sculio_roll_call = {
        name = 'Pase de Lista',
        text = {
          '{C:mult}+#1#{} Multi si tu mano contiene',
          'una {C:attention}categoría{} que no has jugado',
          'en esta Apuesta',
          '{C:inactive,s:0.7}(Categorías jugadas:){}',
          "{C:inactive,s:0.7}#2#{}",
        }
      },
      -- 107. Psychosis
      j_Sculio_psychosis = {
        name = 'Psicosis',
        text = { 'Sin efecto' }
      },
      -- 108. Anti-Piracy
      j_Sculio_anti_piracy = {
        name = 'Anti-Piratería',
        text = {
          'Prob. de {C:green}#1# en #2#{} de robar',
          'un {C:attention}Consumible{} o {C:attention}Comodín{}',
          'al entrar en la Tienda o renovarla',
          '{C:inactive}(Ignora cartas con coste $0)'
        }
      },
      -- 109. Keeper
      j_Sculio_keeper = {
        name = 'Guardián',
        text = {
          'Obtiene {X:mult,C:white}X#1#{} Multi y otorga {C:money}$#2#{}',
          'al {C:red}destruir{} una {C:attention}Carta de Oro{}',
          '{C:inactive}(Actualmente {X:mult,C:white}X#3#{C:inactive} Multi)'
        }
      },
      -- 110. Sugary Cereal
      j_Sculio_sugary_cereal = {
        name = 'Cereal Azucarado',
        text = { 'Sin efecto' }
      },
      -- 111. Cheque
      j_Sculio_cheque = {
        name = 'Cheque',
        text = {
          'Las {C:attention}Ciegas{} derrotadas',
          'otorgan {C:money}$4{} adicional'
        }
      },
      -- 112. Shop Sign
      j_Sculio_shop_sign_a = {
        name = 'Letrero de Tienda',
        text = {
          "{C:inactive,s:0.8}Tienda abierta{}",
          'Las cartas anotadas',
          'otorgan {C:money}$3{}',
          '{C:inactive,s:0.8}(Cambia en cada mano){}'
        }
      },
      j_Sculio_shop_sign_b = {
        name = 'Letrero de Tienda',
        text = {
          "{C:inactive,s:0.8}Tienda cerrada{}",
          'Las cartas anotadas',
          'otorgan {X:mult,C:white}X0.75{} Multi',
          '{C:inactive,s:0.8}(Cambia en cada mano){}'
        }
      },
      -- 113. Bermuda Triangle
      j_Sculio_bermuda_triangle = {
        name = 'Triángulo de las Bermudas',
        text = {
          'Jugar exactamente {C:attention}3{} cartas',
          'cuenta como una {C:attention}tercia{}',
        }
      },
      -- 114. Petrified Clover
      j_Sculio_petrified_clover = {
        name = 'Trébol Petrificado',
        text = {
          'Reduce todas las probabilidades',
          'a {C:green}0.25{}',
          'Gana {C:money}$1{} por cada',
          'probabilidad fallida'
        }
      },
      -- 115. Brass Knuckles
      j_Sculio_brass_knuckles = {
        name = 'Puños de Latón',
        text = {
          '{C:mult}+#1#{} Multi por',
          'cada {C:blue}mano{} restante',
          '{C:inactive}(Actualmente {C:mult}+#2#{} Multi)'
        }
      },
      -- 116. Fake ID
      j_Sculio_fake_id = {
        name = 'Identificación Falsa',
        text = {
          'Las primeras {C:attention}3{} cartas anotadas',
          'comparten el efecto de una',
          '{C:attention}Mejora{} al azar',
          '{C:inactive}(Copiará: #1#){}'
        }
      },
      -- 117. Dissimulation
      j_Sculio_dissimulation = {
        name = 'Disimulación',
        text = {
          'Las {C:dark_edition}Ediciones Negativas{}',
          'otorgan {X:mult,C:white}X1.5{} Multi'
        }
      },
      -- 118. Makeshift Explosive
      j_Sculio_makeshift_explosive = {
        name = 'Explosivo Improvisado',
        text = {
          '{X:mult,C:white}X#1#{} Multi',
          '{C:red}Destruye{} los {C:attention}Comodines{} adyacentes',
          'y {C:red}se autodestruye{} al final de la',
          '{C:attention}Apuesta{} si no se omitió ninguna {C:attention}Ciega{}'
        }
      },
    },
Tag = {
      tag_Sculio_unstoppable = {
        name = 'Etiqueta Imparable',
        text = {
          'La tienda tiene a',
          '{C:attention}Fuerza Imparable{}',
          'con {X:mult,C:white}X#1#{} Multi'
        },
      },
      tag_Sculio_visionary = {
        name = 'Etiqueta Visionaria',
        text = {
          'Otorga un {C:inverted}¿Mega{}',
          '{C:inverted}Paquete Arcano?{} gratis',
        },
      },
      tag_Sculio_cloning = {
        name = 'Etiqueta Clonadora',
        text = {
          'La tienda tiene una copia {C:money}gratis{}',
          'de uno de tus {C:attention}Comodines{}',
        },
      },
      -- All in Jest gold tag (Cross mod stuff)
      tag_Sculio_unstoppable_gold = {
        name = 'Etiqueta MUY Imparable',
        text = {
          'La tienda tiene a',
          '{C:attention}Fuerza Imparable{} {C:money}gratis{}',
          'y agrega {X:mult,C:white}X#1#{} Multi'
        },
      },
      tag_Sculio_visionary_gold = {
        name = 'Etiqueta Nostradámica',
        text = {
          'Crea {C:attention}5{} copias {C:dark_edition}Negativas{}',
          'de un {C:inverted}Tarot Invertido{}',
          'a tu elección'
        },
      }
    },
    Voucher = {
      v_Sculio_inverted_merchant = {
        name = 'Falsificador de Tarots',
        text = {
          'Los {C:inverted}Tarots Invertidos{}',
          'aparecen en la tienda',
        },
      },
      v_Sculio_inverted_tycoon = {
        name = 'Contrabandista de Tarots',
        text = {
          'Los {C:inverted}Tarots Invertidos{}',
          'aparecen en la tienda,',
          '{C:attention}#1#X{} más seguido',
        },
      },
      v_Sculio_droste_effect = {
        name = 'Efecto Droste',
        text = {
          'Los {C:inverted}Paquetes Arcanos Invertidos{}',
          'contienen {C:attention}1{} carta y {C:attention}1{}',
          'elección extra',
        },
      },
      v_Sculio_distorted_flow = {
        name = 'Flujo Distorsionado',
        text = {
          "Potencia los efectos de los",
          "{C:inverted}Tarots Invertidos{}."
        },
      },
    },
    Back = {
      b_Sculio_cetonic = {
        name = 'Baraja Ctónica',
        text = {
          'Los {C:tarot}Paquetes Arcanos{} no',
          'aparecerán en la tienda',
          'Comienzas con {T:v_Sculio_inverted_merchant,C:attention}Falsificador de Tarots{}',
        },
      },
      b_Sculio_mint = {
        name = 'Baraja de Menta',
        text = {
          'Al final de la ronda:',
          'Ganas {C:money}dinero{} igual al valor',
          'de venta de tus {C:attention}Comodines{}',
          'No ganas {C:attention}interés{}',
        },
      },
      b_Sculio_lunar = {
        name = 'Baraja Lunar',
        text = {
          'Al inicio de cada Apuesta:',
          'Aparece gratis un',
          '{T:p_celestial_mega_1,C:planet}Mega Paquete Celestial{}',
        },
      },
      b_Sculio_sculio = {
        name = 'Baraja Sculio',
        text = {
          'Los {C:attention}Comodines de Sculio{}',
          'son X#1# más comunes',
        },
      },
    },
    Sleeve = {
      sleeve_Sculio_cetonic = {
        name = 'Funda Ctónica',
        text = {
          'Los {C:tarot}Paquetes Arcanos{}',
          'no aparecen en la Tienda',
          'Comienzas con {T:v_Sculio_inverted_merchant,C:attention}Falsificador de Tarots{}',
        },
      },
      sleeve_Sculio_cetonic_alt = {
        name = 'Funda Ctónica',
        text = {
          'Comienzas con {T:v_Sculio_droste_effect,C:attention}Efecto Droste{}',
        },
      },
      sleeve_Sculio_mint = {
        name = 'Funda de Menta',
        text = {
          'Al final de la ronda:',
          'Ganas {C:money}dinero{} igual al valor',
          'de venta de tus {C:attention}Comodines{}',
          'No ganas {C:attention}interés{}',
        },
      },
      sleeve_Sculio_mint_alt = {
        name = 'Funda de Menta',
        text = {
          'Al derrotar una {C:attention}Ciega Jefe{}, un Comodín',
          'al azar obtiene',
          '{C:money}+$#1#{} de valor de venta',
        },
      },
      sleeve_Sculio_lunar = {
        name = 'Funda Lunar',
        text = {
          'Al inicio de cada Apuesta:',
          'Aparece gratis un',
          '{T:p_celestial_mega_1,C:planet}Mega Paquete Celestial{}',
        },
      },
      sleeve_Sculio_lunar_alt = {
        name = 'Funda Lunar',
        text = {
          'Las manos jugadas tienen',
          "una prob. de {C:green}#1# en #2#{} de subir",
          'de {C:planet}nivel{}',
        },
      },
      sleeve_Sculio_sculio = {
        name = 'Funda Sculio',
        text = {
          'Los {C:attention}Comodines de Sculio{}',
          'son X#1# más comunes',
        },
      },
      sleeve_Sculio_sculio_alt = {
        name = 'Funda Sculio',
        text = {
          'Comienzas con',
          "{T:v_overstock_norm,C:attention}Excedente{} y {C:money}$#2#{}",
        },
      },
    },
    Enhanced = {
      m_Sculio_experimental = {
        name = 'Carta Experimental',
        text = {
          'Tras anotar {C:attention}#2# veces{} {C:inactive}(#1#/#2#){},',
          'crea una {C:attention}Etiqueta{} al azar',
          'y se convierte en {C:attention}Carta de Plomo{}',
        },
      },
      m_Sculio_experimental_distorted_flow = {
        name = 'Carta Experimental',
        text = {
          'Tras anotar {C:attention}#2# veces{} {C:inactive}(#1#/#2#){},',
          'crea una {C:attention}Etiqueta{} al azar,',
          'se convierte en {C:attention}Carta de Plomo{}',
          'y paga {C:money}$#3#{}',
        },
      },
      m_Sculio_lead = {
        name = 'Carta de Plomo',
        text = {
          'Siempre está al fondo',
          'de la {C:attention}Baraja{}',
        },
      },
      m_Sculio_wandering = {
        name = 'Carta Errante',
        text = {
          "{C:mult}+#1# Multi{} al descartarse.",
          "Se {C:red}descarta{} al jugar una mano",
        },
      },
      m_Sculio_profane = {
        name = 'Carta Profana',
        text = {
          'Drena {C:chips}#1# Fichas{} de una carta',
          'en mano y gana {C:chips}+#2# Fichas{}',
          'al anotar',
          "{C:inactive,s:0.7}(No drena otras cartas profanas)",
        },
      },
      m_Sculio_profane_distorted_flow = {
        name = 'Carta Profana',
        text = {
          'Gana {C:chips}+#1# Fichas{} al anotar',
        },
      },
      m_Sculio_punched = {
        name = 'Carta Perforada',
        text = {
          '{X:mult,C:white}X#1#{} Multi al anotar,',
          'se destruye al descartarse',
        },
      },
      m_Sculio_smeared = {
        name = 'Carta Difuminada',
        text = {
          {
            "{X:mult,C:white}X#1#{} Multi antes y",
            "después de jugar la mano",
          },
          {
            "Se {C:red}autodestruye{}",
            "si se juega con otra",
            "carta difuminada",
          }
        },
      },
      m_Sculio_phalanx = {
        name = 'Carta Falange',
        text = {
          '{X:mult,C:white}X#1#{} Multi, aumenta',
          'en {X:mult,C:white}X#2#{} por cada',
          'carta falange anotada',
          "{C:inactive,s:0.8}(Se reinicia al final de la mano){}"
        },
      },
      m_Sculio_phalanx_distorted_flow = {
        name = 'Carta Falange',
        text = {
          {
          '{X:mult,C:white}X#1#{} Multi, aumenta',
          'en {X:mult,C:white}X#2#{} por cada',
          'carta falange anotada',
          "{C:inactive,s:0.8}(Se reinicia al final de la mano){}"
          },
          {
            "Se reactiva {C:attention}1 vez{}"
          }
        },
      },
      m_Sculio_divine = {
        name = 'Carta Divina',
        text = {
          'Al anotar, otorga',
          'a un {C:attention}Comodín{} al azar',
          '{C:money}$#1# o $#2#{} de valor de venta',
        },
      },
      m_Sculio_berserk = {
        name = 'Carta Berserk',
        text = {
          'Sin categoría ni palo,',
          'no puede debilitarse',
          'Gana {C:money}$#1#, $#2# o $#3#{} si forma parte de',
          'la mano que derrota a la Ciega',
          '{C:inactive}(Ciega Pequeña, Ciega Grande, Ciega Jefe){}',
        },
      },
    },
    Spectral = {
      c_Sculio_snuff = {
        name = 'Sofocar',
        text = {
          'Agrega un {C:inverted}Sello Invertido{}',
          'a {C:attention}1{} carta seleccionada',
        },
      },
      c_Sculio_transfix = {
        name = 'Atravesar',
        text = {
          'Mejora #1# {C:attention}cartas al azar{}',
          'en {C:attention}Cartas Perforadas{}',
        },
      },
      c_Sculio_quincunx = {
        name = 'Quincunce',
        text = {
          'Otorga un {C:attention}Sello{} y una {C:dark_edition}Edición{}',
          'a {C:attention}#1#{} cartas al azar de tu mano;',
          'vuelve {C:attention}Eternos{} a todos tus {C:attention}Comodines{}',
        },
      },
      c_Sculio_antumbra = {
        name = 'Antumbra',
        text = {
          'Un {C:attention}Comodín{} al azar obtiene',
          'edición {C:dark_edition}Negativa{} y se',
          'remueven todos los {C:planet}niveles{} de mano',
          '{C:inactive}(Requiere todas las manos en',
          '{C:attention}Nivel #1#{C:inactive} o más){}',
        },
      },
      c_Sculio_revelatio = {
        name = 'Revelación',
        text = {
          'Agrega un {C:attention}Sello Buscador{}',
          'a {C:attention}1{} carta seleccionada',
        },
      },
      c_Sculio_eidolon = {
        name = 'Eidolon',
        text = {
          'Prob. de {C:green}#1# en #2#{} de crear',
          'una {C:attention}Etiqueta Clonadora{}',
        },
      },
      c_Sculio_conctiunctio = {
        name = 'Conctiunctio',
        text = {
          'Todas las cartas de tu mano',
          'ganan la misma {C:attention}Mejora{}',
          'al azar',
          '{C:red}-#1# Descarte{}',
        },
      },
      c_Sculio_iterum = {
        name = 'Iterum',
        text = {
          'Agrega un {C:attention}Sello Naranja{}',
          'a {C:attention}1{} carta seleccionada',
        },
      },
      c_Sculio_resonance = {
        name = 'Resonancia',
        text = {
          'Agrega un {C:attention}Sello Negro{}',
          'a {C:attention}1{} carta seleccionada',
        },
      },
    },
    inverted_tarot_sculio = {
      c_Sculio_sane = {
        name = 'El Sensato',
        text = {
          'Copia el último {C:inverted}Tarot Invertido{} usado',
          '{C:inactive}(Actualmente: #1#){}',
          '{C:inactive,s:0.8}Se convierte en {C:tarot,s:0.8}El Loco{} {C:inactive,s:0.8}Si no hay nada que copiar',
        },
      },
      c_Sculio_sane_distorted_flow = {
        name = 'El Sensato',
        text = {
          'Copia el último {C:inverted}Tarot Invertido{} usado',
          "y también crea su contraparte",
          'del {C:tarot}tarot{}',
          '{C:inactive}(Actualmente: #1#){}',
        },
      },
      c_Sculio_scholar = {
        name = 'El Erudito',
        text = {
          'Mejora {C:attention}#1#{} cartas seleccionadas',
          'en {C:attention}Cartas Experimentales{}',
        },
      },
      c_Sculio_secularist = {
        name = 'La Laica',
        text = {
          'Sube de {C:planet}nivel{} entre {C:attention}#1#{} y',
          '{C:attention}#2#{} manos de póker al azar',
        },
      },
      c_Sculio_exiled = {
        name = 'La Exiliada',
        text = {
          'Mejora {C:attention}#1#{} cartas seleccionadas',
          'en {C:attention}Cartas Errantes{}',
        },
      },
      c_Sculio_regicide = {
        name = 'Regicidio',
        text = {
          'Crea hasta {C:attention}#1#{} {C:inverted}Tarots{}',
          "{C:inverted}Invertidos{} al azar",
          '{C:inactive}(Debe haber espacio){}',
        },
      },
      c_Sculio_regicide_distorted_flow = {
        name = 'Regicidio',
        text = {
          'Crea hasta {C:attention}#1#{} {C:inverted}Tarots{}',
          "{C:inverted}Invertidos{} al azar",
        },
      },
      c_Sculio_apostate = {
        name = 'El Apóstata',
        text = {
          'Mejora {C:attention}#1#{} cartas seleccionadas',
          'en {C:attention}Cartas Profanas{}',
        },
      },
      c_Sculio_adversaries = {
        name = 'Los Adversarios',
        text = {
          'Mejora {C:attention}#1#{} cartas seleccionadas',
          'en {C:attention}Cartas Difuminadas{}',
          '{C:inactive,s:0.7}(Siempre debes seleccionar 3 cartas){}',
        },
      },
      c_Sculio_pikeman = {
        name = 'El Piquero',
        text = {
          'Mejora {C:attention}#1#{} cartas seleccionadas',
          'en {C:attention}Cartas Falange{}',
        },
      },
      c_Sculio_mundane = {
        name = 'El Mundano',
        text = {
          'Recupera el {C:money}#1#%{} del dinero gastado',
          'en la apuesta actual, hasta {C:money}$#2#{}',
          '{C:inactive}(Actualmente: $#3#){}',
        },
      },
      c_Sculio_immutable_wheel = {
        name = 'La Rueda Inmutable',
        text = {
          'Activa el efecto de una carta del',
          '{C:tarot}Tarot{} o {C:inverted}Tarot Invertido{} al azar',
          '{C:inactive,s:0.7}Siempre hace algo{}',
        },
      },
      c_Sculio_immutable_wheel_distorted_flow = {
        name = 'La Rueda Inmutable',
        text = {
          'Activa el efecto de una carta del {C:tarot}Tarot{}',
          'y {C:inverted}Tarot Invertido{} al azar',
          '{C:inactive,s:0.7}Siempre hace algo{}',
        },
      },
      c_Sculio_weakness = {
        name = 'La Debilidad',
        text = {
          'Reduce la categoría de hasta',
          '{C:attention}#1#{} cartas seleccionadas en {C:attention}1{}',
        },
      },
      c_Sculio_atoned = {
        name = 'El Expiado',
        text = {
          'Copia la Mejora de la última carta',
          'destruida en {C:attention}#2#{} cartas seleccionadas',
          '{C:inactive}(#1#){}',
        },
      },
      c_Sculio_rebirth = {
        name = 'El Renacido',
        text = {
          'Selecciona {C:attention}#1#{} cartas. Las destruye y copia',
          'sus modificadores al azar en otras {C:attention}#2#{} cartas',
          'de tu mano',
        },
      },
      c_Sculio_rebirth_distorted_flow = {
        name = 'El Renacido',
        text = {
          'Selecciona {C:attention}#1#{} cartas. Copia sus modificadores',
          'al azar en otras {C:attention}#2#{} cartas de tu mano',
          'sin destruirlas',
        },
      },
      c_Sculio_impatient = {
        name = 'El Impaciente',
        text = {
          'Otorga el {C:money}valor de venta{} de tus',
          '{C:attention}Comodines{} + {C:money}$#2#{}',
          'Los Comodines pierden {C:money}$#3#{}',
          'de {C:money}valor de venta{} {C:inactive}(Otorgará: {C:money}$#1#{C:inactive}){}',
        },
      },
      c_Sculio_archangel = {
        name = 'El Arcángel',
        text = {
          'Mejora {C:attention}1{} carta seleccionada',
          'en {C:attention}Carta Divina{}',
        },
      },
      c_Sculio_siege = {
        name = 'El Asedio',
        text = {
          'Mejora {C:attention}1{} carta seleccionada',
          'en {C:attention}Carta Berserk{}',
        },
      },
      c_Sculio_collapse = {
        name = 'El Colapso',
        text = {
          'Por cada {C:diamonds}10 Diamantes{} en tu baraja,',
          'otorga una {C:dark_edition}Edición{} al azar',
          "a una carta en mano",
          '{C:inactive}(Actualmente: {C:dark_edition}+#1#{C:inactive} Ediciones){}',
        },
      },
      c_Sculio_collapse_distorted_flow = {
        name = 'El Colapso',
        text = {
          {
          'Por cada {C:diamonds}5 Diamantes{} en tu baraja,',
          'otorga una {C:dark_edition}Edición{} al azar',
          "a una carta en mano",
          '{C:inactive}(Actualmente: {C:dark_edition}+#1#{C:inactive} Ediciones){}',
          },
          {
          'Las cartas afectadas orotgan {C:money}+$1{} al anotar',
          },
        },
      },
      c_Sculio_eclipse = {
        name = 'El Eclipse',
        text = {
          'Por cada {C:clubs}10 Tréboles{} en tu',
          'baraja, las cartas en mano',
          "obtienen {C:mult}+#3# Multi{}",
          '{C:inactive}(Actualmente: {C:red}+#2#{C:inactive} Multi){}',
        },
      },
      c_Sculio_twilight = {
        name = 'El Crepúsculo',
        text = {
          'Por cada {C:hearts}10 Corazones{} en tu',
          'baraja, {C:attention}#3#{} cartas al azar en mano',
          "reciben una mejora",
          '{C:inactive}(Actualmente: {C:attention}#2#{C:inactive} Mejoras){}',
        },
      },
      c_Sculio_twilight_distorted_flow = {
        name = 'El Crepúsculo',
        text = {
          {
          'Por cada {C:hearts}10 Corazones{} en tu',
          'baraja, {C:attention}#3#{} cartas al azar en mano',
          "reciben una mejora",
          '{C:inactive}(Actualmente: {C:attention}#2#{C:inactive} Mejoras){}',
          },
          {
          'Y tienen una prob. de {C:attention}#4# en #5#{}',
          'de obtener un Sello',
          },
        },
      },
      c_Sculio_cave = {
        name = 'La Cueva',
        text = {
          'Por cada {C:spades}10 Espadas{} en tu',
          'baraja, las cartas en mano',
          "obtienen {C:chips}+#3# Fichas{}",
          '{C:inactive}(Actualmente: {C:blue}+#2#{C:inactive} Fichas){}',
        },
      },
      c_Sculio_mercy = {
        name = 'Piedad',
        text = {
          'Crea una copia {C:dark_edition}Negativa{} perecedera',
          'de un Comodín {C:money}vendido{} o {C:red}destruido{}',
          '{C:inactive}(Actualmente {C:attention}#1#{C:inactive} Comodines disponibles){}',
        },
      },
      c_Sculio_mercy_distorted_flow = {
        name = 'Piedad',
        text = {
          {
          'Crea una copia {C:dark_edition}Negativa{} perecedera',
          'de un Comodín {C:money}vendido{} o {C:red}destruido{}',
          "{C:inactive}(Actualmente {C:attention}#1#{C:inactive} Comodines disponibles){}",
          },
          {
          'Prob. de {C:green}#2# en #3#{C:inactive} de no',
          "tener sticker perecedero"
          }
        },
      },
    },
  },
  misc = {
    dictionary = {
      k_Sculio_binary_scale_chips = '01000011',
      k_Sculio_binary_scale_mult = '01001101',
      k_Sculio_shop_sign_open = '¡Tienda abierta!',
      k_Sculio_shop_sign_closed = '¡Tienda cerrada!',
      k_Sculio_makeshift_explosive_boom = '¡Bum!',
      k_Sculio_makeshift_explosive_disarmed = '¡Desarmado!',
      k_Sculio_makeshift_explosive_armed = '¡Armado!',
      k_Sculio_crime_scene = '¡+Multi!',
      k_Sculio_mad_scientist_spawn = '¡Ciencia!',
      k_Sculio_beyond_reach_saved = '¡No estaba fuera de alcance!',
      k_Sculio_cloning_vat_active = '¡Clonado!',
      k_Sculio_sticky_keys_changed = '¡Multi cambiado!',
      k_Sculio_bad_trip_randomized = '¡Baraja cambiada!',
      k_Sculio_getaway_win = '¡Fuga!',
      k_Sculio_ecg_discard = '+1 Descarte',
      k_Sculio_kfc_stole = 'Robó $#1#',
      k_Sculio_stolen = '¡Robado!',
      k_Sculio_compatible = 'Compatible',
      k_Sculio_incompatible = 'Incompatible',
      k_Sculio_none = 'Nada',
      k_Sculio_profane_drain = 'Dranada',
      k_Sculio_plus_inverted = '+1 Tarot Invertido',
      k_inverted_tarot_sculio = 'Tarot Invertido',
      b_inverted_tarot_sculio_cards = 'Tarots Invertidos',
      k_booster_group_sculio_inverted = '¿Paquete arcano?',
      k_Sculio_plus_hermit = '+1 El Ermitaño',
      k_Sculio_skipped = '¡Omitido!',
      k_Sculio_top_10_common = 'Común',
      k_Sculio_top_10_uncommon = 'Inusual',
      k_Sculio_top_10_rare = 'Raro',
      k_Sculio_top_10_negative = 'Negativo',
      k_Sculio_plus_tag = '+1 Etiqueta',
      k_Sculio_select = 'Elegir',
      k_Sculio_choose_prefix = 'Elige ',
      k_Sculio_choose_suffix = ' carta(s)',
    },
    v_dictionary = {
      k_Sculio_crooked_stole = 'Robó $#1#',
      k_Sculio_crooked_bailed = 'Robó $#1#, ¡huyó!',
      k_Sculio_plus_sell = '+#1# valor de venta',
      k_Sculio_minus_sell = '-#1# valor de venta',
    },
    labels = {
      inverted_tarot_sculio = 'Tarot Invertido',
      sculio_inverted_seal = 'Sello Invertido',
      sculio_seeking_seal = 'Sello Buscador',
      sculio_orange_seal = 'Sello Naranja',
      sculio_black_seal = 'Sello Negro',
    },
  },
}
