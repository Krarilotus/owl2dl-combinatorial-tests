% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ((?[Y1] : (p_r(Y1, i_a) & (?[Y2] : ($true & p_r(Y2, i_a))))) & (![Y3, Y4] : ((p_r(Y3, i_a) & (?[Y5] : ($true & p_r(Y5, i_a))) & p_r(Y4, i_a) & (?[Y6] : ($true & p_r(Y6, i_a)))) => ((Y3 = Y4)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
