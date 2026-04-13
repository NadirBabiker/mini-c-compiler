%option noyywrap

%{
#include "tokens.h"
%}


%option yylineno

%%

break 		{ return BREAK;		}
continue        { return CONTINUE;      }
const           { return CONST;         }
do              { return DO;            }
else            { return ELSE;          }
float           { return FLOAT;         }
for             { return FOR;           }
if              { return IF;            }
int             { return INT;           }
readint         { return READINT;       }
return          { return RETURN;        }
while           { return WHILE;         }
writeint        { return WRITEINT;      }
writestring     { return WRITESTRING;   }



"("		{ return LPAREN;	}
")"             { return RPAREN;        }
"{"             { return LBRACE;        }
"}"             { return RBRACE;        }
":"             { return COLON;         }
";"             { return SEMICOLON;     }
"="             { return EQUALS;        }
","             { return COMMA;         }
"+"             { return PLUS;          }
"-"             { return MINUS;         }
"*"             { return AND;           }
"/"             { return DIVIDE;        }
"%"             { return MOD;           }
"<="            { return LE;            }
">="            { return GE;            }
"<"             { return LESS;          }
">"             { return GREATER;       }
"=="            { return EQUALS_EQUALS; }
"!="            { return NE;            }
"++"            { return PLUS_PLUS;     }
"--"            { return MINUS_MINUS;   }
"?"             { return QUESTION;      }
"!"             { return BANG;          }
"|"             { return OR;            }
"||"            { return OR_OR;         }
"&&"            { return AND_AND;       }
"&"             { return AND;           }

\"([^\"\\]|\\.)*\"     { return STRING_CONST;   }

[-+]?[0-9]+\.[0-9]+	{ return FLOAT;	}
	
[a-zA-Z_][a-zA-Z0-9_]*    { return IDENTIFIER;  }
 
[-+]?[0-9]+                { return INT_CONST; } 

"\n"		{ return NEWLINE; }

^"#".*

"//".*

[  \t\f\r]  
	
 "."		{ printf("%d: Lexical Error: '%c'\n", yylineno, yytext[0]); }

%%


