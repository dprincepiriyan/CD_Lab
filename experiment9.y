%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

int yylex(void);
int yyerror(const char *s);

int isNumber(const char *s)
{
    if (*s == '\0')
        return 0;

    for (int i = 0; s[i]; i++)
        if (!isdigit((unsigned char)s[i]))
            return 0;

    return 1;
}

char *makeString(const char *fmt, const char *a, const char *b)
{
    char buffer[100];
    snprintf(buffer, sizeof(buffer), fmt, a, b);
    return strdup(buffer);
}
%}

%union {
    char *str;
}

%token <str> ID NUM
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
        printf("%s = %s\n", $1, $3);
    }
    ;

expr:
      NUM
      {
          $$ = $1;
      }

    | ID
      {
          $$ = $1;
      }

    | expr '+' expr
      {
          if (isNumber($1) && isNumber($3))
          {
              char result[30];
              sprintf(result, "%d", atoi($1) + atoi($3));

              printf("// Constant Folding: %s + %s -> %s\n",
                     $1, $3, result);

              $$ = strdup(result);
          }
          else if (strcmp($3, "0") == 0)
          {
              printf("// Algebraic Simplification: x + 0 -> x\n");
              $$ = $1;
          }
          else if (strcmp($1, "0") == 0)
          {
              printf("// Algebraic Simplification: 0 + x -> x\n");
              $$ = $3;
          }
          else
              $$ = makeString("%s + %s", $1, $3);
      }

    | expr '-' expr
      {
          if (isNumber($1) && isNumber($3))
          {
              char result[30];
              sprintf(result, "%d", atoi($1) - atoi($3));

              printf("// Constant Folding: %s - %s -> %s\n",
                     $1, $3, result);

              $$ = strdup(result);
          }
          else if (strcmp($3, "0") == 0)
          {
              printf("// Algebraic Simplification: x - 0 -> x\n");
              $$ = $1;
          }
          else
              $$ = makeString("%s - %s", $1, $3);
      }

    | expr '*' expr
      {
          if (isNumber($1) && isNumber($3))
          {
              char result[30];
              sprintf(result, "%d", atoi($1) * atoi($3));

              printf("// Constant Folding: %s * %s -> %s\n",
                     $1, $3, result);

              $$ = strdup(result);
          }
          else if (strcmp($3, "1") == 0)
          {
              printf("// Algebraic Simplification: x * 1 -> x\n");
              $$ = $1;
          }
          else if (strcmp($1, "1") == 0)
          {
              printf("// Algebraic Simplification: 1 * x -> x\n");
              $$ = $3;
          }
          else if (strcmp($3, "2") == 0)
          {
              printf("// Strength Reduction: x * 2 -> x + x\n");
              $$ = makeString("%s + %s", $1, $1);
          }
          else
              $$ = makeString("%s * %s", $1, $3);
      }

    | expr '/' expr
      {
          if (isNumber($1) && isNumber($3))
          {
              if (atoi($3) == 0)
              {
                  yyerror("Division by zero");
                  $$ = strdup("0");
              }
              else
              {
                  char result[30];
                  sprintf(result, "%d", atoi($1) / atoi($3));

                  printf("// Constant Folding: %s / %s -> %s\n",
                         $1, $3, result);

                  $$ = strdup(result);
              }
          }
          else if (strcmp($3, "1") == 0)
          {
              printf("// Algebraic Simplification: x / 1 -> x\n");
              $$ = $1;
          }
          else
              $$ = makeString("%s / %s", $1, $3);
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
    printf("Error: %s\n", s);
    return 0;
}