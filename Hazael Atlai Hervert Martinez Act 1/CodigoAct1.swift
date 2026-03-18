import Foundation

// Primero, definí esta estructura para modelar qué datos necesita cada producto de la tienda.
struct Articulo {
    var nombre: String
    var precio: Int
    var stock: Int
}

// Aquí inicialicé el inventario con los 4 artículos específicos y las cantidades que se solicitan en la actividad.
var inventario = [
    Articulo(nombre: "Zapatos", precio: 250, stock: 150),
    Articulo(nombre: "Playeras", precio: 100, stock: 700),
    Articulo(nombre: "Pantalones", precio: 200, stock: 20),
    Articulo(nombre: "Sombreros", precio: 300, stock: 100)
]

// Utilicé esta variable como un interruptor para controlar que mi menú se siga mostrando hasta que yo decida salir.
var continuar = true

while continuar {

    print("\n----------------------Articulos----------------------")

    // Implementé este ciclo para recorrer mi lista y mostrar automáticamente los detalles de cada producto.
    for (index, item) in inventario.enumerated() {
        
        print("\n-----------------------")
        
        // Usé el index para enumerar las opciones y el objeto 'item' para extraer el nombre, precio y stock.
        print("Opción: \(index + 1)")
        print("Artículo: \(item.nombre)")
        print("Precio: \(item.precio)")
        print("Stock: \(item.stock)")
    }

    print("\n-----------------------")
    print("1. Comprar artículo")
    print("2. Salir")
    print("Seleccione: ", terminator: "")

    // Aquí capturo la decisión del usuario y la convierto a un número entero para validarla.
    if let entradaPrincipal = readLine(), let seleccionMenu = Int(entradaPrincipal) {

        if seleccionMenu == 1 {
            
            print("Ingrese el numero de articulo a comprar: ", terminator: "")
            
            // Verifico que el número de artículo esté dentro del rango de mi inventario (1 al 4).
            if let entradaArt = readLine(), let numArt = Int(entradaArt), numArt >= 1 && numArt <= 4 {
                
                // Accedo al artículo seleccionado restando 1 al índice, ya que mi arreglo inicia en 0.
                let articuloElegido = inventario[numArt - 1]
                
                print("Ingrese la cantidad de articulos que desea comprar: ", terminator: "")

                if let entradaCant = readLine(), let cantidad = Int(entradaCant) {

                    // Valido si cuento con el stock suficiente antes de proceder con la venta.
                    if cantidad <= articuloElegido.stock {
                        
                        // Calculo el total de la compra multiplicando el precio unitario por la cantidad.
                        let total = articuloElegido.precio * cantidad
                        
                        // Muestro el resumen final de la compra con el formato solicitado.
                        print("\nUsted ha comprado: \(articuloElegido.nombre) X \(cantidad)")
                        print("Total: \(total)")
                        print("\n\n\n\n\n\n\n")

                        // Finalmente, actualizo el inventario restando la cantidad vendida del stock actual.
                        inventario[numArt - 1].stock -= cantidad

                    } else {
                        // Si la cantidad supera mi existencia, muestro este mensaje de error.
                        print("\nNo hay suficiente stock, lo sentimos")
                        print("\n\n\n\n\n\n\n")
                    }
                }
            } else {
                print("Ese artículo no existe.")
                print("\n\n\n\n\n\n\n")
            }

        } else if seleccionMenu == 2 {
            // Si elijo la opción 2, cambio mi variable de control a falso para cerrar el programa.
            print("Saliendo del programa...")
            continuar = false
            
        } else {
            print("Opción no válida.")
            print("\n\n\n\n\n\n\n")
        }
    }
}