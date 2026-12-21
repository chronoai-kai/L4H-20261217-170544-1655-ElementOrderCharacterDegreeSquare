# Shear constraint in the character-degree argument

Over a field of characteristic other than two, let $S_t$ be the matrix with rows $(1,0)$ and $(t,1)$. If the first column of $S_t M S_{-t}$ lies on the line spanned by $(1,k)$ for every $t$, then $M$ is a scalar multiple of $S_k$. Lean verifies both directions and the determinant formula $\det M=M_{00}^2$. This checks the matrix calculation underlying the one-dimensional bound on the automorphism space in the written degree-four argument. [Wilde’s Kourovka question](https://arxiv.org/html/1401.0300v52#p1097.1) · [Prior degree-four argument](https://github.com/lean4human/L4H-20261217-170544-1655-ElementOrderCharacterDegreeSquare/issues/2#issuecomment-7875406283)

For a matrix with rows $(a,b)$ and $(c,e)$, the first column after conjugation is $(a-bt,c+(a-e)t-bt^2)$. The line condition at $0$ gives $c=ka$. Adding the conditions at $1$ and $-1$ and subtracting twice the condition at $0$ gives $2b=0$. The field hypothesis forces $b=0$, and the condition at $1$ then gives $e=a$. Substitution shows that each resulting matrix satisfies the condition for all $t$.

For a check at the first odd prime, over $\mathbb F_3$ take the all-ones matrix and $k=1$. The first columns at $t=0,1,-1$ are $(1,1),(0,0),(2,0)$, so the first two checks pass and the third fails. Over $\mathbb F_2$, the matrix with rows $(0,1)$ and $(0,1)$ has first columns $(0,0)$ and $(1,0)$ at $t=0,1$. Both lie on the line for $k=0$, and the matrix is outside the asserted scalar family. This verifies the role of the characteristic hypothesis.

## Verification

Run `lean --trust=0 -DwarningAsError=true ShearConstraint.lean` with Lean 4.35.0 and Mathlib at `56a005855ea17e0b0958f73ec801ae140b0a1679`. The audits list `propext`, `Classical.choice` and `Quot.sound`. The remaining steps of the degree-four argument and the general frozen target remain open in Lean. Original files in this directory are available under CC BY 4.0. [Frozen target](../../lean/targets/proposition/Target.lean) · [License](https://creativecommons.org/licenses/by/4.0/)
