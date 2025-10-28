%{
# include <stdio.h>
FILE *fp;
%}

%option noyywrap

%%
"int"|"float"|"char"|"if"|"else"|"for"|"while"|"return"|"void" {printf("Keyword: %s\n", yytext);}
[0-9]+                                                         {printf("Number: %s\n", yytext);}
[a-zA-z_][a-zA-Z0-9_]*                                         {printf("Identifier: %s\n", yytext);}
"=="|"!="|"<="|">="|"="|"+"|"-"|"*"|"/"|"++"|"--"|"&&"|"||"    {printf("Operators: %s\n", yytext);}
[;:,{}()\[\]]                                                  {printf("Special Symbols: %s\n", yytext);}
\"([^"\n]*)\"                                                          {printf("String: %s\n", yytext);}
[\n\t ]+                                                       {}
.                                                              {}
%%

int main(int argc, char *argv[]){
	if(argc < 2){
		printf("Usage: %s <filename>\n", argv[0]);
		return 1;	
	}

	fp = fopen(argv[1], "r");
	if(!fp){
		printf("Error opening file\n");
		return 1;
	}
	yyin = fp;
	yylex();
	return 0;
}
