%{
# include <stdio.h>
# include <stdlib.h>

int yylex(void);
void yyerror(const char *s);

int result;
%}

%token num
%left '+' '-'
%left '*' '/'
%right UMINUS

%%

input:
    E '\n' {printf("Result is: %d\n", $1);}
  | '\n'
  ;


E : E '+' E            {$$ = $1 + $3;}
  | E '-' E            {$$ = $1 - $3;}
  | E '*' E            {$$ = $1 * $3;}
  | E '/' E            {$$ = $1 / $3;}
  | '('E')'            {$$ = $2;}
  | '-' E %prec UMINUS {$$ = -$2;}
  | num                {$$ = $1;}
  ;
%%

void yyerror(const char *s){
	printf("Invalid Operation\n");
}

int main(){
	printf("Enter expression: ");
    	yyparse();
	return 0;
}
