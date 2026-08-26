%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int tempCount = 1;

char *newTemp(void)
{
    char buffer[20];
    sprintf(buffer, "t%d", tempCount++);
    return strdup(buffer);
}

int yylex(void);
int yyerror(const char *s);
%}

%union {
    char *str;
}

%token <str> ID NUM
%type <str> expr

%left '+' '-'
%left '*' '/'

%%

stmt:
    ID '=' expr ';'
    {
        printf("%s = %s\n", $1, $3);
    }
    ;

expr:
      expr '+' expr
      {
          char *t = newTemp();
          printf("%s = %s + %s\n", t, $1, $3);
          $$ = t;
      }

    | expr '-' expr
      {
          char *t = newTemp();
          printf("%s = %s - %s\n", t, $1, $3);
          $$ = t;
      }

    | expr '*' expr
      {
          char *t = newTemp();
          printf("%s = %s * %s\n", t, $1, $3);
          $$ = t;
      }

    | expr '/' expr
      {
          char *t = newTemp();
          printf("%s = %s / %s\n", t, $1, $3);
          $$ = t;
      }

    | '(' expr ')'
      {
          $$ = $2;
      }

    | ID
      {
          $$ = $1;
      }

    | NUM
      {
          $$ = $1;
      }
    ;

%%

int main(void)
{
    printf("Enter expression:\n");
    yyparse();
    return 0;
}

int yyerror(const char *s)
{
    printf("Error: %s\n", s);
    return 0;
}