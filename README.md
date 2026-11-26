# Lexical Analyzer & Syntax Parser — Compilers Course Project (2024)

A lexical analyzer (scanner) and context-free grammar parser built with **Flex**, **Bison**, and **C** for a custom Java-inspired object-oriented programming language. Developed for the *Principles of Programming Languages and Compilers* university course.

## Supported Language Features (`BNF.txt`)

The grammar specifies a strongly-typed, class-based language supporting:

* **Classes & Scoping:** Top-level and nested class declarations (`public` / `private` modifiers), object instantiation (`new ClassName()`), and member access.
* **Data Types & Literals:** `int`, `char`, `double` (suffixed with `d`, e.g., `3.14d`), `boolean` (`true` / `false`), and `String`.
* **Methods & Variables:** Typed variable declarations, parameterized methods, `void` and typed return values, and dot-notation method calls.
* **Control Flow & Loops:** `if` / `else if` / `else` branches, `switch` / `case` / `default` blocks with `break`, `for` loops, and `do-while` loops.
* **Expressions & I/O:** Arithmetic (`+`, `-`, `*`, `/`), comparison (`>`, `<`, `==`, `!=`), and logical (`&&`, `||`) operators, plus `out.print(...)` statements.
* **Comments:** Single-line (`// ...`) and multi-line (`/* ... */`) comments.

## Architecture & Pipeline

1. **Lexical Analysis (`<lexer>.l`):** Tokenizes keywords, identifiers, numeric/character/string literals, operators, and punctuation using regular expressions while stripping whitespace and comments.
2. **Syntax Analysis (`<parser>.y`):** Consumes tokens from `yylex()` via a Bison LALR(1) grammar with a `%union` semantic value stack (`int`, `double`, `char`, `char*`) and validates source files against the BNF rules.
3. **Sample Input (`input.txt`):** Demonstrates class definitions, nested classes, method invocations, `for` loops, `if-else` branching, `switch` statements, and multi-line comments.

## Repository Structure

├── <lexer>.l      # Flex lexical specification and token rules
├── <parser>.y     # Bison grammar specification and parser entry point
├── BNF.txt        # Formal Backus-Naur Form (BNF) language specification
├── input.txt      # Sample source program used to test the parser
├── .gitignore
└── README.md