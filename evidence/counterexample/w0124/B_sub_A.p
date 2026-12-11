% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (($true & (![Y2] : ~(p_r(X1, Y2) & $false))) <=> ((X1 = i_a) | (X1 = i_b))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
