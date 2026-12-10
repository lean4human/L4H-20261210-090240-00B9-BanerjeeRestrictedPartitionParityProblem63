# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Banerjee et al., Problem 6.3 on parity bias in restricted partitions

## Original statement

    For a finite set $S$ of forbidden part sizes, let $p_o^S(n)$ and $p_e^S(n)$ count partitions of $n$ avoiding all sizes in $S$ that have a strict majority of odd and even parts, respectively.
    
    Show that for every integer $k>2$ there is a common nonnegative integer cutoff $N$ such that for every integer $n>N$,
    $$p_o^{\{k\}}(n)>p_e^{\{k\}}(n),\qquad p_e^{\{1,k\}}(n)>p_o^{\{1,k\}}(n).$$
    
    Write $N(k)$ for the least such cutoff. Prove that $N(k)=7$ for all sufficiently large $k$, giving the asymptotic behavior asked for in Problem 6.3.

## Source or original work

    Koustav Banerjee, Sreerupa Bhattacharjee, Manosij Ghosh Dastidar, Pankaj Jyoti Mahanta, and Manjil P. Saikia, Parity Biases in Partitions and Restricted Partitions. arXiv:2111.10590v2 (29 March 2022). Journal DOI 10.1016/j.ejc.2022.103522. §6, p. 17 (printed and PDF), Problem 6.3 and the immediately following sentence on the asymptotics of the threshold. §1, pp. 1–2, the partition convention, Definitions 1.1–1.2, and the forbidden-set counts immediately before Theorem 1.6 on p. 2.

## Definitions and assumptions

    A partition of a nonnegative integer $n$ is a multiset of positive integers summing to $n$. Each copy of a part contributes to its parity count. A partition with equally many odd and even parts counts toward neither strict majority.
