%option noyywrap
%option yylineno
%{
/* =========================================================
   Projet LUMI -- squelette de départ
   Compilation : flex -o lumi.c lumi.l && gcc lumi.c -o lumi
   Exécution   : ./lumi < programme.lumi
   ========================================================= */
#include <stdio.h>

/* Affiche un token au format imposé : <ligne> <TYPE> <lexème> */
void token(const char *type) {
    printf("%d %s %s\n", yylineno, type, yytext);
}

/* Affiche une erreur au format imposé : <ligne> ERREUR <code> <lexème> */
void erreur(const char *code) {
    printf("%d ERREUR %s %s\n", yylineno, code, yytext);
}
%}

%%
  /* ---- Exemple déjà écrit : les délimiteurs ---- */
[(),;]          { token("DELIM"); }
[-+*/]          {token("OP_ARITH");}
"=="|"!="|"<"|"<="|">"|">="  {token("OP_COMP");}
[=]  {token("AFFECT");}
[0-9]+  {token("ENTIER");}
[0-9]+\.[0-9]+ {token("REEL");}
"var"|"si"|"alors"|"sinon"|"fin"|"tantque"|"faire"|"afficher"  {token("MOT_CLE");}
[a-zA-Z][a-zA-Z0-9_]*  {token("IDENT");}



  /* ---- À FAIRE : mots-clés, identificateurs, nombres, opérateurs ---- */

  /* ---- Espaces, tabulations et retours à la ligne : ignorés ---- */
[ \t\n]+        { }

  /* ---- Tout autre caractère : erreur (à garder en DERNIER) ---- */
.               { erreur("caractere_inconnu"); }
%%

int main(void) {
    yylex();
    return 0;
}

