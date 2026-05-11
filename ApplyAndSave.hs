import System.Random (randomRIO)
import System.IO (writeFile)
import Data.List (intercalate)

-- | Función de orden superior que aplica una función a una lista
-- y guarda el resultado en un archivo con nombre aleatorio
-- Devuelve el nombre del archivo creado
applyAndSave :: (Show a, Show b) => (a -> b) -> [a] -> IO FilePath
applyAndSave f xs = do
    -- Generar un número aleatorio para el nombre del archivo
    randomNum <- randomRIO (100000, 999999) :: IO Int
    let fileName = "resultado_" ++ show randomNum ++ ".txt"
        -- Aplicar la función a cada elemento de la lista
        resultados = map f xs
        -- Convertir los resultados a texto
        contenido = intercalate "\n" (map show resultados)
    
    -- Escribir el contenido al archivo
    writeFile fileName contenido
    
    return fileName

-- | Ejemplo de uso
main :: IO ()
main = do
    -- Ejemplo 1: Aplicar la función doble a una lista de números
    let numeros = [1, 2, 3, 4, 5]
        doble x = x * 2
    
    archivo1 <- applyAndSave doble numeros
    putStrLn $ "Archivo creado: " ++ archivo1
    
    -- Ejemplo 2: Aplicar una función que convierte a mayúsculas
    let palabras = ["hola", "mundo", "haskell"]
        aMayusculas = map toUpper
    
    archivo2 <- applyAndSave aMayusculas palabras
    putStrLn $ "Archivo creado: " ++ archivo2

-- | Función auxiliar para convertir caracteres a mayúsculas
toUpper :: Char -> Char
toUpper c
    | c >= 'a' && c <= 'z' = toEnum (fromEnum c - 32)
    | otherwise = c
