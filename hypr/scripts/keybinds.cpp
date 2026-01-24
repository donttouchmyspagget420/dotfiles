#include <fstream>
#include <iostream>
#include <string>

std::ifstream file("../hyprland.conf");

int main() {
  int i = 0;
  std::string ln;
  if (!file.is_open()) {
    return -1;
  }

  while (getline(file, ln)) {
    i++;
    if (ln.empty()) {
      continue;
    }

    if (ln.find("#") != std::string::npos) {
      continue;
    }

    if (!ln.substr(0,ln.find(' ')).compare("bind") || !ln.substr(0,ln.find(' ')).compare("binde")) {
      std::cout << ln << "\n";
    }
  }
  return 0;
}
