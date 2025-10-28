%{
# include <stdio.h>

int lines = 0, words = 0, chars = 0;
%}

%option noyywrap

%%
\n        {chars++; lines++;}
[ \t]+    {chars += yyleng;}
[^ \t\n]+ {words++; chars += yyleng;}
.         {chars++;}
%%

int main(){
	yylex();
	printf("No:of lines is: %d\n", lines);
	printf("No:of words is: %d\n", words);
	printf("No:of characters is: %d\n", chars);
	return 0;
}
