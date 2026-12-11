% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (($true & (![Y2] : ~(p_r(X1, Y2) & $false))) => p_r(i_a, X1)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
