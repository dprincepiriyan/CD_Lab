%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct Symbol {
    char name[30];
    char type[10];
};

struct Symbol table[100];
int count = 0;

void insert(char *name, const char *type)
{
    strcpy(table[count].name, name);
    strcpy(table[count].type, type);
    count++;
}

char *getType(char *name)
{
    for (int i = 0; i < count; i++)
        if (strcmp(table[i].name, name) == 0)
            return table[i].type;

    return "undefined";
}

int yylex(void);
int yyerror(const char *s);
%}

%union {
    char *str;
}

%token <str> ID NUM
%token INT FLOAT

%type <str> expr

%%

program:
    statements
    ;

statements:
      statements statement
    | statement
    ;

statement:
      declaration
    | assignment
    ;

declaration:
      INT ID ';'
      {
          insert($2, "int");
          printf("Declared %s as int\n", $2);
      }

    | FLOAT ID ';'
      {
          insert($2, "float");
          printf("Declared %s as float\n", $2);
      }
    ;

assignment:
    ID '=' expr ';'
    {
        char *leftType = getType($1);

        if (strcmp(leftType, "undefined") == 0)
            printf("Undefined variable: %s\n", $1);

        else if (strcmp(leftType, $3) == 0)
            printf("No type mismatch in expression: %s = ...\n", $1);

        else
            printf("Type mismatch in assignment to %s\n", $1);
    }
    ;

expr:
      ID
      {
          $$ = getType($1);

          if (strcmp($$, "undefined") == 0)
              printf("Undefined variable: %s\n", $1);
      }

    | NUM
      {
          $$ = "int";
      }

    | expr '+' expr
      {
          $$ = (strcmp($1, $3) == 0) ? $1 : "mismatch";
      }

    | expr '-' expr
      {
          $$ = (strcmp($1, $3) == 0) ? $1 : "mismatch";
      }

    | expr '*' expr
      {
          $$ = (strcmp($1, $3) == 0) ? $1 : "mismatch";
      }

    | expr '/' expr
      {
          $$ = (strcmp($1, $3) == 0) ? $1 : "mismatch";
      }
    ;

%%

int main(void)
{
    printf("Enter declarations and expressions:\n");
    return yyparse();
}

int yyerror(const char *s)
{
    printf("Syntax Error: %s\n", s);
    return 0;
}