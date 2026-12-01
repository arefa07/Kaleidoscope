// Calls the Kaleidoscope function compiled into output.o
#include <iostream>

extern "C" double average(double, double);

int main() {
  std::cout << "average of 3.0 and 4.0: " << average(3.0, 4.0) << std::endl;
}