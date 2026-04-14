import Foundation

/// Protocolo para dispositivos conectables en Swift
protocol ConnectableDevice {
    /// Identificador único del dispositivo
    var deviceId: String { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Estado de conexión
    var isConnected: Bool { get }
    
    /// Conecta el dispositivo
    /// - Returns: True si la conexión fue exitosa
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    func disconnect()
    
    /// Envía datos al dispositivo
    /// - Parameter data: Datos a enviar
    /// - Throws: Error si falla el envío
    func send(data: Data) throws
    
    /// Recibe datos del dispositivo
    /// - Returns: Datos recibidos
    func receive() -> Data?
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func disconnect() {
        print("Desconectando dispositivo \(name)")
    }
}
