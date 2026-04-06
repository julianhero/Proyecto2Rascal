module Main

import IO;
import ParseTree;
import Syntax;

void main() {
  loc file = |project://verilang/instance/example.verilang|;
  println("Parsing: <file>");
  parse(#start[Module], file);
  println("Parse successful!");
}
