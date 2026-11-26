%{
#include "y.tab.h"
#include <stdio.h>
%}

%%
"public class"          { return CLASS; }
"int"                   { return INT; }
"char"                  { return CHAR; }
"double"                { return DOUBLE; }
"boolean"               { return BOOLEAN; }
"String"                { return STRING; }
"void"                  { return VOID; }
"public"                { return PUBLIC; }
"private"               { return PRIVATE; }
"if"                    { return IF; }
"else"                  { return ELSE; }
"while"                 { return WHILE; }
"do"                    { return DO; }
"for"                   { return FOR; }
"switch"                { return SWITCH; }
"case"                  { return CASE; }
"default"               { return DEFAULT; }
"break"                 { return BREAK; }
"true"                  { return TRUE; }
"false"                 { return FALSE; }
"return"                { return RETURN; }
"new"                   { return NEW; }
"out.print"             { return OUT_PRINT; }

"{"                     { return LBRACE; }
"}"                     { return RBRACE; }
"("                     { return LPAREN; }
")"                     { return RPAREN; }
";"                     { return SEMICOLON; }
","                     { return COMMA; }
"="                     { return ASSIGN; }
"+"                     { return PLUS; }
"-"                     { return MINUS; }
"*"                     { return MULT; }
"/"                     { return DIV; }
">"                     { return GT; }
"<"                     { return LT; }
"=="                    { return EQ; }
"!="                    { return NEQ; }
"&&"                    { return AND; }
"||"                    { return OR; }

[0-9]+                  { yylval.intval = atoi(yytext); return INT_VAL; }
[0-9]+"."[0-9]+["d"]    { yylval.dblval = atof(yytext); return DOUBLE_VAL; }
\'[a-zA-Z0-9]\'         { yylval.charval = yytext[1]; return CHAR_VAL; }
\"([^\"]*)\"            { yylval.strval = strdup(yytext); return STRING_VAL; }

[a-zA-Z_][a-zA-Z0-9_]*  { yylval.id = strdup(yytext); return IDENTIFIER; }

"//".*                  { /* skip single-line comments */ }
"/*"(.|\n)*"*/"         { /* skip multi-line comments */ }

[ \t\n]+                { /* skip whitespace */ }

%%

int yywrap() {
    return 1;
}