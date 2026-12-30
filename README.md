# Projet LUMI

Analyseur lexical du langage LUMI, ecrit avec Flex (L3 INFO, Universite Lumiere Lyon 2).

## Compilation et execution

```
flex -o lumi.c lumi.l && gcc lumi.c -o lumi
./lumi < programme.lumi
```

## Tests

Chaque test `tests/tNN.lumi` a sa sortie attendue `tests/tNN.attendu`.
