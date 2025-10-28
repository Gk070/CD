%{
# include <stdio.h>
int vow = 0, con = 0;
%}

%option noyywrap

%%
[aeiouAEIOU] {vow++;}
[a-zA-Z]     {con++;}
.|\n         {}
%%

int main(){
	yylex();
	printf("Vowels count are: %d\n", vow);
	printf("Consonants count are: %d\n", con);
	return 0;
}
