# The case where two disjoint cyclic subgroups fill the inducing subgroup

Let $P$ be a finite metabelian $p$-group for odd $p$, and let $\chi$ be a faithful irreducible character of degree $p^a$. Write $|P|=p^n$. Use the abelian normal inducing subgroup $A$ supplied by Wilde's Lemma 2.1. Suppose $\chi(x)\ne 0$, $|x|=p^e$ with $e>0$, and $2e=n-a$. Then $e\le n-2a$. In particular, at $n=3a-4$ the only exponent left for a possible counterexample is $e=a-3$. [Wilde, Lemmas 2.1 and 2.7](https://arxiv.org/pdf/1307.5780v1#page=5) · [Frozen target](https://github.com/lean4human/L4H-20261217-170544-1655-ElementOrderCharacterDegreeSquare/blob/8bce3d9a98bfd01323417946d98ad2544bb788ae/lean/targets/proposition/Target.lean)

For a contradiction, suppose $e>n-2a$. Write $H=P/A$ and $\chi=\operatorname{Ind}_A^P\lambda$. Since $\chi(x)\ne0$, we have $x\in A$. Lemma 2.7 gives an $h\in H$ with $\langle x\rangle\cap\langle hx\rangle=1$. The product of these cyclic subgroups has order $p^{2e}=|A|$, so $A$ is free of rank two over $R=\mathbb Z/p^e\mathbb Z$ with basis $x,hx$. Here and below $A$ is written additively. Irreducibility makes the inertia quotient of $\lambda$ in $H$ trivial, so the action of $H$ on $A$ is faithful. It is abelian because $A$ contains the derived subgroup.

Every $R$-linear map commuting with $h$ is $rI+sh$ for a unique pair $(r,s)\in R^2$. Its value $rx+s hx$ on $x$ determines its value on $hx$ and therefore on all of $A$. In the reduction modulo $p$, $h$ is a nonidentity unipotent since it has $p$-power order and sends the first basis vector to the second. Each polynomial map acts with eigenvalue $\bar r+\bar s$ on the fixed line. Thus $S=\{rI+sh:\bar r+\bar s=1\}$ is an abelian group of units of size $p^{2e-1}$. Indeed, multiplication preserves its fixed-line eigenvalue, and determinant one modulo $p$ implies invertibility over $R$. Finiteness gives closure under inversion. The subgroup $H$ lies in $S$, since the image of each of its elements on this line has order dividing both a power of $p$ and $p-1$.

The assumed violation is $e>n-2a=2e-a$, so $a\ge e+1$, while $a\le 2e-1$ since $H\subseteq S$. This already excludes $e=1$. For $e\ge 2$, the order of $S/H$ divides $p^{e-2}$. For each $M=rI+sh$, the congruence unit $1+pM$ lies in $S$. For odd $p$ and $j\ge1$ the binomial expansion gives

$$
(1+p^jM)^p\equiv 1+p^{j+1}M\pmod{p^{j+2}}.
$$

The same expansion lifts a congruence modulo $p^k$ to one modulo $p^{k+1}$ when taking the $p$th power of two commuting matrices congruent to the identity modulo $p$. Induction gives $(1+pM)^{p^{e-2}}=1+p^{e-1}M$ over $R$. Hence $H$ contains the subgroup $U=\{1+p^{e-1}(rI+sh):r,s\in R\}$. Its orbit of $x$ is exactly $x+p^{e-1}A$, with each point occurring once.

The common fixed line in $p^{e-1}A$ is central in $P$. The inducing character $\lambda$ is nontrivial there. If it were trivial on the line, every conjugate would be trivial there and the line would lie in the kernel of $\chi$. For each conjugate $\nu$ of $\lambda$ this makes $\sum_{z\in p^{e-1}A}\nu(z)=0$. Summing the induction formula over $U$-cosets now gives $\chi(x)=0$, a contradiction. At $n=3a-4$, the disjoint-conjugate bound gives $e\le a-2$ and a violation would require $e\ge a-3$. The result above excludes $e=a-2$.

Run `python3 check-homocyclic-pair.py` beside this note. The replay checks the lifting of congruence units and the cancellation on each coset for $(p,e,a)=(3,2,3),(3,3,4),(5,2,3)$. It reports $(|S|,|H|,|U|)$ of $(27,27,9)$, $(243,81,9)$ and $(125,125,25)$ and respectively 3, 9 and 5 cancelling cosets. Each cancellation is checked in exact primitive-root exponents. The general character-theoretic implication above is a written proof. [Replay](check-homocyclic-pair.py)
