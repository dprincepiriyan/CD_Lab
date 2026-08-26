%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);
int yyerror(const char *s);
%}

%union {
    char *str;
}

%token <str> ID
%type <str> expr

%left '+' '-'
%left '*' '/'

%%

program:
    statements
    ;

statements:
      statements statement
    | statement
    ;

statement:
    ID '=' expr ';'
    {
        printf("MOV %s, AX\n\n", $1);
    }
    ;

expr:
      ID
      {
          printf("MOV AX, %s\n", $1);
          $$ = $1;
      }

    | expr '+' ID
      {
          printf("ADD AX, %s\n", $3);
          $$ = $1;
      }

    | expr '-' ID
      {
          printf("SUB AX, %s\n", $3);
          $$ = $1;
      }

    | expr '*' ID
      {
          printf("MOV BX, %s\n", $3);
          printf("MUL BX\n");
          $$ = $1;
      }

    | expr '/' ID
      {
          printf("MOV DX, 0\n");
          printf("MOV BX, %s\n", $3);
          printf("DIV BX\n");
          $$ = $1;
      }
    ;

%%

int main(void)
{
    printf("Enter TAC statements (Ctrl+D to exit):\n");
    return yyparse();
}

int yyerror(const char *s)
{
    printf("Syntax Error: %s\n", s);
    return 0;
}