# Element orders on the support of an irreducible character of a finite p-group

## Original statement

Let $p$ be an odd prime, $P$ a finite $p$-group and $\chi$ an irreducible complex character of $P$. If $x\in P$ and $\chi(x)\ne 0$, must the order of $x$ divide $|P|/\chi(1)^2$?

## Source or original work

T. Wilde posed Problem 19.108 in the Kourovka Notebook. His paper on character supports establishes the assertion for groups of nilpotency class at most three and for groups of order at most the ninth power of the prime. Bespoke Labs supplies the catalog entry.

## Definitions and assumptions

Write $\chi(1)$ for the degree of the character, the dimension of a representation affording it. The divisibility condition means that $\operatorname{ord}(x)\chi(1)^2$ divides $|P|$. The character may have a nontrivial kernel.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Kourovka problem 19.108 (main)

https://raw.githubusercontent.com/bespokelabsai/conjecture-bench/8d494791ace5894b860585d67ba8e69dbfed6376/problems/extended-catalog/kourovka-notebook/kourovka-main-19-108.json

File SHA-256: 32cad461d31652c48005215bfbda9363b9bb505669269a9dd9246cb335d175ce

ConjectureBench, kourovka-main-19-108, statement.text, lines 1 to 3 before the signature

Let P be a finite p-group, where p is an odd prime. Let χ be a complex
irreducible character of P . If χ(x) ̸= 0 for some x ∈ P , is it true that the order of x
must divide |P |/χ(1)2 ?
