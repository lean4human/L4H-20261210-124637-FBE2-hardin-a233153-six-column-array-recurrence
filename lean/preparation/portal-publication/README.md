# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s OEIS A233153 recurrence conjecture for six-column arrays

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times 6$ arrays with entries in $\{0,1,2\}$ in which no horizontally adjacent or antidiagonally adjacent pair has sum $2$. Does the recurrence hold for every integer $n\ge 4$?
    
    $$a(n)=25a(n-1)-90a(n-2)+81a(n-3).$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233153 (2013), FORMULA, first line, together with NAME and OFFSET. https://oeis.org/A233153

## Definitions and assumptions

    Rows and columns are indexed from $1$. The pairs tested are $(i,j),(i,j+1)$ and $(i,j+1),(i+1,j)$ whenever both cells are in the array. Count each admissible array once, with its entries in their specified positions. Both sides of the recurrence are evaluated over the integers.
