data Entero = Zero | Succ Entero | Neg Entero deriving (Eq, Show)


{-
 Función: sumaEnt
 Descripción: Calcula la suma de dos enteros
 Uso 1: sumaEnt (Succ (Succ ( Succ Zero))) (Neg ( Succ ( Succ Zero))) = Succ Zero
 Uso 2: sumaEnt (Neg(Succ (Succ ( Succ Zero)))) (Neg ( Succ ( Succ Zero))) = Neg (Succ (Succ (Succ (Succ (Succ Zero)))))
-}
sumaEnt :: Entero -> Entero -> Entero
-- Casos Base (Identidad)
sumaEnt Zero m = m
sumaEnt n Zero = n

-- Casos Recursivos
sumaEnt (Succ n) (Succ m) = Succ (sumaEnt n (Succ m))
sumaEnt (Neg n) (Neg m) = Neg (sumaEnt n m)
sumaEnt (Succ n) (Neg m) =  resta_ent (Succ n) m
sumaEnt (Neg n) (Succ m) = resta_ent (Succ m) n


{-
 Función: restaEnt
 Descripción: Calcula la resta de dos enteros.
-}

restaEnt :: Entero -> Entero -> Entero
-- Casos Base
restaEnt n Zero = n
restaEnt Zero (Succ m) = Neg (Succ m)
restaEnt Zero (Neg m) =  m


-- Casos Recursivos
restaEnt (Succ n) (Succ m) = restaEnt n m
restaEnt (Neg n) (Neg m) = restaEnt m n
restaEnt n (Neg m) = sumaEnt n m
restaEnt (Neg n) (Succ m) = Neg (Succ (sumaEnt n m))