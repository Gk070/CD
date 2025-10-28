%{
# include <stdio.h>
# include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
%}

%token id invalid

%%
S : id      {printf("Valid Identifier\n");}
  | invalid {printf("Invalid Identifier\n");}
  ;
%%

void yyerror(const char *s){
	printf("Invalid Identifier\n");
}

int main(){
	printf("Enter an identifier: ");
	yyparse();
	return 0;
}
