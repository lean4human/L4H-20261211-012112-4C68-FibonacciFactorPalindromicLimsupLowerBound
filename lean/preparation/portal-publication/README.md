# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ambrož–Pelantová Conjecture 5 on the logarithmic lower bound for Fibonacci factors

## Original statement

    Let $f=0100101001001\cdots$ be the one-sided infinite Fibonacci word, the fixed point of the substitution $0\mapsto 01$, $1\mapsto 0$. For a finite word $v$, let $|v|_{\mathrm{pal}}$ be the least number of nonempty palindromes whose concatenation is $v$. For each positive integer $n$, define
    $$
    \mathrm{PL}_f(n)=\max\{|v|_{\mathrm{pal}}:v\text{ is a factor of length }n\text{ in }f\}.
    $$
    With $\tau=(1+\sqrt{5})/2$ the golden ratio, establish Conjecture 5 of Ambrož and Pelantová:
    $$
    \limsup_{n\to\infty}\frac{\mathrm{PL}_f(n)}{\ln n}\geq \frac{1}{3\ln\tau}.
    $$

## Source or original work

    Petr Ambrož and Edita Pelantová. A note on palindromic length of Sturmian sequences. arXiv:1808.08879v1 (27 August 2018). Section 1, Conjecture 5, printed page 2. Definitions on printed pages 1–3. Remark 11 and equation (5) on printed pages 6–7.

## Definitions and assumptions

    The alphabet is $\{0,1\}$. A factor is any contiguous block of exactly $n$ letters, beginning at an arbitrary nonnegative integer position. A palindrome reads the same forwards and backwards. The empty word has palindromic length zero. The maximum is over the finite nonempty set of factors of each length. The natural logarithm is denoted by $\ln$, and the upper limit is taken as $n\to\infty$ through integers $n\geq 2$.
