% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (?[Y1, Y2] : (p_r(i_a, Y1) & (![Y3] : ($true => c_A(Y3))) & p_r(i_a, Y2) & (![Y4] : ($true => c_A(Y4))) & (Y1 != Y2)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
