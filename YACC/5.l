%{
# include "5.tab.h"
%}

%option noyywrap

%%
[a-zA-Z]  {return id;}
[0-9]+    {return num;}
[+\-*/()] {return yytext[0];}
[ \t\n]   {}
.         {printf("Invalid Character: %s\n", yytext);}
%%
