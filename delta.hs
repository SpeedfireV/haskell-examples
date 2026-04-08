main :: IO ()
delta :: Double -> Double -> Double -> Double
delta a b c = b ^ 2 - 4 * a * c

x0 b delta a = (-b + sqrt delta) / 2 * a

main = do
  line <- getLine
  let a = read line :: Double
  line <- getLine
  let b = read line :: Double
  line <- getLine
  let c = read line :: Double

  let d = delta a b c
  if d < 0
    then putStr "Brak miejsc zerowych"
    else
      if d == 0
        then putStrLn $ "Jedno miejsce zerowe - " ++ show (x0 b d a)
        else putStrLn $ "Dwa miejsca zerowe - " ++ show (x0 b d a) ++ " i " ++ show (x0 b (-d) a)

  pure ()
