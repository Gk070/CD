%{
# include "7.tab.h"
%}

%option noyywrap

%%
[0-9]+    {yylval = atoi(yytext); return num;}
[+\-*/()] {return yytext[0];}
\n        { return '\n'; }
.         {}
%%

