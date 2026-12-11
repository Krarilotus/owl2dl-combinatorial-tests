% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) => (?[Y3, Y4] : (p_s(X1, Y3) & $true & p_s(X1, Y4) & $true & (Y3 != Y4)))))).
fof(ax_2, axiom, p_s(i_a, i_a)).
fof(ax_3, axiom, ~($false)).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
