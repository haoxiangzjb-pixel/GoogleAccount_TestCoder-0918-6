{-# LANGUAGE OverloadedStrings #-}

import qualified Data.ByteString.Char8 as BS
import System.Random
import Control.Monad
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func xs = do
    randomName <- generateRandomName
    let result = map func xs
    let content = intercalate "\n" (map show result)
    BS.writeFile (randomName ++ ".txt") (BS.pack content)
    putStrLn $ "Datos guardados en " ++ randomName ++ ".txt"

-- Genera un nombre aleatorio para el archivo
generateRandomName :: IO String
generateRandomName = do
    gen <- getStdGen
    let (n, newGen) = randomR (1000, 9999) gen
    setStdGen newGen
    return $ "archivo_" ++ show n

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1..10]
    applyAndSaveRandom (^2) numbers  -- Aplica la función cuadrado a la lista de números