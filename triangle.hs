main :: IO ()
main = do
  print "Provide triangle's base"
  line <- getLine
  let a = read line :: Double
  print "Provide triangle's height"
  line <- getLine
  let h = read line :: Double
  print $ "Triangle's area is " ++ show (a * h / 2)

  pure ()