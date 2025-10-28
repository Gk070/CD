%{
# include <stdio.h>
int lines = 0, words = 0, chars = 0;
FILE *fp;
%}

%option noyywrap

%%
\n        {lines++; chars++;}
[ \t]+    {chars += yyleng;}
[^ \t\n]+ {words++; chars += yyleng;}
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
	printf("Enter no:of lines: %d\n", lines);
	printf("Enter no:of words: %d\n", words);
	printf("Enter no:of characters: %d\n", chars);
	return 0;
}
