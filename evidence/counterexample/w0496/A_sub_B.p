% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ($true & (![Y3] : ~(p_r(Y2, Y3) & $false)))))).
fof(ax_2, axiom, p_r(i_a, i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
