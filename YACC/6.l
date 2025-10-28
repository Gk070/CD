%{
# include "6.tab.h"
%}

%option noyywrap

%%
[a-zA-Z_][a-zA-Z0-9_]* {return id;}
.                      {return invalid;}
\n                     {}
%%
