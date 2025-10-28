%{
# include <stdio.h>
# include <stdlib.h>
int yylex(void);
void yyerror(const char *s);
%}

%token id num
%left '+' '-'
%left '*' '/'
%%
E : E '+' E
  | E '-' E
  | E '*' E
  | E '/' E
  | '('E')'
  | id
  | num
  ;
%%

void yyerror(const char *s){
	printf("Invalid Aritmetic Expression\n");
}

int main()
{
	printf("Enter an arithmetic expression: ");
	if(yyparse() == 0){
		printf("Valid aritmetic expression\n");
	}	
	return 0;
}

