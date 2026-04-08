rectArea :: Double -> Double -> Double
rectArea a b = a * b

triangleArea :: Double -> Double -> Double
triangleArea a b = a * b / 2

askForInput :: IO ()
askForInput = do
  putStrLn "What would you like to calculate?"
  putStrLn "Triangle Area [0]"
  putStrLn "Rectangle Area [1]"

main :: IO ()
main = do
  askForInput
  line <- getLine
  let selectedNum = read line :: Int

  if selectedNum == 0
    then do
      putStrLn "Calculating Triangle Area..."
      putStrLn "Provide triangle base"
      line <- getLine
      let a = read line :: Double

      putStrLn "Provide triangle height"
      line <- getLine
      let b = read line :: Double
      print (triangleArea a b)
    else
      if selectedNum == 1
        then do
          putStrLn "Calculating Rectangle Area..."
          putStrLn "Provide rectangle a"
          line <- getLine
          let a = read line :: Double

          putStrLn "Provide rectangle b"
          line <- getLine
          let b = read line :: Double
          print (rectArea a b)
        else do
          putStrLn
            "Provide valid number"
