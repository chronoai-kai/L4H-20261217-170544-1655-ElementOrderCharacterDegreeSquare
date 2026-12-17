# The metabelian character-degree boundary

Suppose $P$ is a finite metabelian $p$-group for an odd prime $p$ and $\chi$ is a faithful irreducible complex character. Write $|P|=p^n$, $\chi(1)=p^a$ and $\operatorname{ord}(x)=p^e$. If $\chi(x)\ne0$ and $e>n-2a$, then $n\le 3a-4$. The prior discussion established $n\le 3a-3$ and ruled out one of the two possible inducing subgroups at equality. The argument here handles the other one. [Frozen target](https://github.com/lean4human/L4H-20261217-170544-1655-ElementOrderCharacterDegreeSquare/blob/8bce3d9a98bfd01323417946d98ad2544bb788ae/lean/targets/proposition/Target.lean) · [Prior discussion](https://github.com/lean4human/L4H-20261217-170544-1655-ElementOrderCharacterDegreeSquare/issues/2)

## Inducing subgroup

At $n=3a-3$, Wilde's Lemmas 2.1 and 2.7 give an abelian normal inducing subgroup $A$, a linear character $\lambda$ with $\chi=\operatorname{Ind}_A^P\lambda$, an abelian quotient $H=P/A$ of order $p^a$, and a conjugate of $\langle x\rangle$ intersecting it trivially. Both cyclic subgroups lie in $A$ because $\chi(x)\ne0$. Thus $2e\le n-a$ and $e\ge n-2a+1$, which force $e=a-2$ and $|A|=p^{2e+1}$. The prior degree bound gives $a\ge5$. The independent order-$p$ multiples of the two cyclic generators force two cyclic summands of length at least $e$. The unequal lengths $e+1,e$ were handled in the prior discussion. [Wilde](https://arxiv.org/pdf/1307.5780v1) · [Unequal lengths](https://github.com/lean4human/L4H-20261217-170544-1655-ElementOrderCharacterDegreeSquare/issues/2#issuecomment-7820759211)

Take the remaining case $A=R^2\oplus k$ with $R=\mathbb Z/p^e\mathbb Z$ and $k=\mathbb F_p$. Use additive notation on $A$. Irreducibility of the induced character gives a free $H$-orbit of $\lambda$, so the action embeds $H$ in $\operatorname{Aut}(A)$. Choose $h\in H$ with $\langle x\rangle\cap\langle hx\rangle=0$. The long projections of $x,hx$ are a basis because their reductions modulo $p$ are independent, as seen by multiplying by $p^{e-1}$. With a short generator $s$, they give coordinates on $A$.

Write $h^2x=A_1x+B_1hx+c s$ and $hs=s+p^{e-1}u$ with $c\in k$ and $u\in k^2$. The coefficient on $s$ is one because $h$ has $p$-power order. On $p^{e-1}A\simeq k^2$ the matrix $L$ has columns $(0,1)$ and $(\bar A_1,\bar B_1)$. It is nonidentity unipotent, so $\bar A_1=-1$, $\bar B_1=2$ and $N=L-I$ has $\ker N=\operatorname{im}N=W$ of dimension one.

## Centralizer calculation

Let $S$ be the subgroup of the centralizer of $h$ in $\operatorname{Aut}(A)$ acting with eigenvalue one on $p^{e-1}A$ and trivially on $A[p]/p^{e-1}A$. The centralizer of $L$ on the first space consists of linear polynomials in $L$, so taking its eigenvalue is a multiplicative character. Both restrictions define subgroups and $H\subseteq S$ because $H$ is a $p$-group.

For $X\in S$, let $a_0,b_0$ be the long coordinates of $Xx$. Its long reduction is $\bar a_0I+\bar b_0L$ with $\bar a_0+\bar b_0=1$. Subtract the polynomial part, writing $Y=X-a_0I-b_0h$. The conditions on $S$ and commutation at $x$ give

$$
Yx=d s,\qquad Y(hx)=d(s+p^{e-1}u),\qquad Ys=p^{e-1}v
$$

for $d\in k$ and $v\in k^2$. The map $Y$ kills $p^{e-1}A$. Commutation at $s$ gives $v\in W$. At $hx$, the value of $hY(hx)$ is $d(s+p^{e-1}(u+Lu))$, and $Yh(hx)=d s+p^{e-1}(2du+c v)$. Hence $c v=d Nu$.

If either $c$ or $Nu$ is nonzero, the residual pairs lie on one line in $k\oplus W$. The residual endomorphisms are scalar multiples of a single endomorphism killed by $p$, so they commute with each other. They also commute with the polynomial part. Thus $S$ is abelian of order at most $p^{2e}$, from the $p^{2e-1}$ polynomial coefficient pairs and at most $p$ residual pairs.

If $c=0$ and $Nu=0$, choose $t$ with $Nt=-u$ and replace $s$ by $s+p^{e-1}t$. Now $hs=s$ and $h$ preserves the long part. In these coordinates $Y(d,v)$ sends both long basis vectors to $d s$, and sends $s$ to $p^{e-1}v$. Two residual endomorphisms commute precisely when $d'v=dv'$. Since $H$ is abelian, its residual pairs lie on a line. The elements of $S$ with pairs on that line form an abelian subgroup of order at most $p^{2e}$. For closure, the polynomial parts act as the identity on $W$ and on the short generator. The row functional $(1,1)$ is fixed by their long reductions. The cross terms therefore add the pairs. The product of two residual maps kills $s$ and sends each long basis vector to the same top-layer vector in $W$. Such a map is a multiple of $p^{e-1}(h-I)$, so it contributes to the polynomial part. Identity and closure in the finite unit group give the subgroup.

In both cases this yields an abelian group $S_0$ of order at most $p^{2e}$ containing $H$ and every $1+pM$ with $M$ a linear polynomial in $h$ over the integers. The group $S$ is a $p$-group. On $A/pA$ its long block is unipotent in the centralizer of $L$, the short diagonal is one and the matrix is lower block triangular. These matrices form a $p$-group. The kernel on $A/pA$ is a $p$-group by the successive congruence subgroups on $A/p^j A$, whose quotients embed in additive groups of exponent $p$. Thus $S_0$ is a $p$-group too.

## Character cancellation

Here $|H|=p^{e+2}$, so the exponent of $S_0/H$ divides $p^{e-2}$. For odd $p$, the binomial expansion gives $(1+p^j M)^p\equiv1+p^{j+1}M\pmod{p^{j+2}}$ for $j\ge1$. Iteration shows $(1+pM)^{p^{e-2}}=1+p^{e-1}M$ on $A$. Consequently $H$ contains the subgroup

$$
U=\{1+p^{e-1}(rI+t h):r,t\in\mathbb Z\}.
$$

The orbit of $x$ under $U$ is $x+p^{e-1}A$, bijectively. Every element of $H$ fixes the nonzero line $W\subseteq p^{e-1}A$ pointwise. Thus $W$ is central in $P$. Faithfulness of $\chi$ forces $\lambda$ to be nontrivial on $W$, since otherwise all its conjugates would be trivial there. For every conjugate $\nu$ of $\lambda$, the sum of $\nu(ux)$ over $u\in U$ is zero by character orthogonality on $p^{e-1}A$. Grouping the induction formula over $U$-cosets gives $\chi(x)=0$. This contradicts the boundary hypotheses.

## Verification

Lean 4.35.0 with Mathlib at 56a005855ea17e0b0958f73ec801ae140b0a1679 verifies the determinant lemma placing the residual pairs on a line. The application to character degrees is the written proof above. Run python3 check-mixed-centralizers.py here to enumerate centralizing units by their action on the basis for $p=3,e=3$. The split example gives 2,187 units and the two nonsplit examples give 729 each. Cubing the indicated congruence units gives all nine top translations in each example. [Lean source](IsotropicLine.lean) · [Replay](check-mixed-centralizers.py)

The general target still includes metabelian cases below this boundary and nonmetabelian groups.
