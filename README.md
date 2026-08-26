# Compiler Design Laboratory (CD_Lab)

A comprehensive collection of Compiler Design Lab experiments covering Lexical Analysis, Syntax Analysis, Semantic Analysis, Intermediate Code Generation, Code Optimization, and Target Code Generation implemented using **FLEX (Fast Lexical Analyzer Generator)** and **BISON (GNU Parser Generator)** in C/C++.

---

## 🛠️ Prerequisites & Setup

Ensure the following development tools are installed in your environment (Linux / WSL / macOS / MinGW):

* **FLEX**: Lexical analyzer generator
* **BISON / YACC**: Parser generator
* **GCC**: GNU Compiler Collection
* **Make** (optional)

### Verification
```bash
flex --version
bison --version
gcc --version
```

### Installation Guide (Ubuntu / Debian / WSL)
```bash
sudo apt update
sudo apt install flex bison build-essential -y
```

---

## 📑 Experiments Overview

| Exp # | Experiment Title | Tools Used | Key Files |
|:---:|:---|:---:|:---|
| **1** | Lexical Analyzer with Symbol Table | FLEX | `exp1program.l`, `exp1input.c` |
| **2** | Tokenizer / Lexical Analyzer for C | FLEX | `exp2program.l`, `exp2input.c` |
| **3** | Arithmetic Expression Validation | FLEX & BISON | `exp3program.l`, `exp3program.y` |
| **4** | Valid Variable / Identifier Recognition | FLEX & BISON | `exp4program.l`, `exp4program.y` |
| **5** | C Control Structures Syntax Validation | FLEX & BISON | `exp5program.l`, `exp5program.y` |
| **6** | Desktop Calculator with Operator Precedence | FLEX & BISON | `exp6program.l`, `exp6program.y` |
| **7** | Intermediate Code Generation (Three-Address Code) | FLEX & BISON | `experiment7.l`, `experiment7.y` |
| **8** | Type Checking & Semantic Analysis | FLEX & BISON | `experiment8.l`, `experiment8.y` |
| **9** | Code Optimization (Constant Folding) | FLEX & BISON | `experiment9.l`, `experiment9.y` |
| **10** | Target Code Generation (Assembly Code Gen) | FLEX & BISON | `experiment10.l`, `experiment10.y` |

---

## 🚀 Execution Guide

### Experiment 1: Lexical Analyzer with Symbol Table
**Aim:** Recognize identifiers, constants, comments, and operators while maintaining an in-memory symbol table.
```bash
flex exp1program.l
gcc lex.yy.c -o exp1 -lfl
./exp1 < exp1input.c
```

---

### Experiment 2: Tokenizer for C Programs
**Aim:** Identify language tokens including keywords, preprocessor directives, header files, delimiters, and operators.
```bash
flex exp2program.l
gcc lex.yy.c -o exp2 -lfl
./exp2 < exp2input.c
```

---

### Experiment 3: Arithmetic Expression Validation
**Aim:** Validate arithmetic expressions with operator precedence (`+`, `-`, `*`, `/`, `()`) using context-free grammar.
```bash
flex exp3program.l
bison -d exp3program.y
gcc lex.yy.c exp3program.tab.c -o exp3 -lfl
./exp3
```

---

### Experiment 4: Valid Variable / Identifier Recognition
**Aim:** Recognize valid identifiers adhering to standard identifier rules (starts with letter/underscore, followed by alphanumerics).
```bash
flex exp4program.l
bison -d exp4program.y
gcc lex.yy.c exp4program.tab.c -o exp4 -lfl
./exp4
```

---

### Experiment 5: C Control Structures Validation
**Aim:** Parse and validate control statements such as `if`, `if-else`, `while`, `for`, and `switch-case`.
```bash
flex exp5program.l
bison -d exp5program.y
gcc lex.yy.c exp5program.tab.c -o exp5 -lfl
./exp5
```

---

### Experiment 6: Calculator with Operator Precedence
**Aim:** Evaluate arithmetic expressions considering operator precedence, parentheses, and associativity.
```bash
flex exp6program.l
bison -d exp6program.y
gcc lex.yy.c exp6program.tab.c -o exp6 -lfl
./exp6
```

---

### Experiment 7: Three-Address Code (TAC) Generation
**Aim:** Generate intermediate Three-Address Code (TAC) with temporary variables for arithmetic statements.
```bash
flex experiment7.l
bison -d experiment7.y
gcc lex.yy.c experiment7.tab.c -o exp7 -lfl
./exp7
```

---

### Experiment 8: Type Checking & Semantic Analysis
**Aim:** Perform static type checking and report type mismatch errors or undefined variables during assignment.
```bash
flex experiment8.l
bison -d experiment8.y
gcc lex.yy.c experiment8.tab.c -o exp8 -lfl
./exp8
```

---

### Experiment 9: Code Optimization (Constant Folding)
**Aim:** Implement compile-time constant folding and expression simplification during parsing.
```bash
flex experiment9.l
bison -d experiment9.y
gcc lex.yy.c experiment9.tab.c -o exp9 -lfl
./exp9
```

---

### Experiment 10: Target Code Generation (Assembly)
**Aim:** Translate Three-Address Code (TAC) statements into target assembly instructions (`MOV`, `ADD`, `SUB`, `MUL`, `DIV`).
```bash
flex experiment10.l
bison -d experiment10.y
gcc lex.yy.c experiment10.tab.c -o exp10 -lfl
./exp10
```

---

## 📌 Standard Compilation Recipe

For any FLEX + BISON combination:
```bash
flex <filename>.l
bison -d <filename>.y
gcc lex.yy.c <filename>.tab.c -o <output_binary> -lfl
./<output_binary>
```

---

## 📚 Viva & Conceptual Notes

- **FLEX**: Generates Deterministic Finite Automata (DFA) based lexical analyzers from regular expressions.
- **BISON**: LALR(1) parser generator producing syntax analyzers from Context-Free Grammars (CFG).
- **`yytext`**: Pointer to the matched string in the input stream.
- **`yylval`**: Value associated with a token passed from scanner to parser.
- **`yylex()`**: The scanner routine called repeatedly by `yyparse()`.
- **`yyparse()`**: The parsing engine checking tokens against grammar rules.
- **`yywrap()`**: Called at EOF. Returning `1` terminates scanning.
- **`bison -d`**: Produces `<filename>.tab.h` header containing `%token` declarations for FLEX.
