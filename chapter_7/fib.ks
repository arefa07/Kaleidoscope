# Chapter 7: mutable variables
def binary : 1 (x y) y;

# recursive version (Chapter 5 style)
def fib(x)
  if (x < 3) then 1 else fib(x-1)+fib(x-2);

# iterative version using mutable variables
def fibi(x)
  var a = 1, b = 1, c in
  (for i = 3, i < x in
     c = a + b :
     a = b :
     b = c) :
  b;

fib(10);
fibi(10);
fibi(30);