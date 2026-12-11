% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (?[Y1] : (p_r(i_a, Y1) & (![Y2] : ($true => c_A(Y2)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
