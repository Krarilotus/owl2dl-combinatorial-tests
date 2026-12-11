% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ((?[Y1] : (p_r(i_a, Y1) & (![Y2] : ($true => c_A(Y2))))) & (![Y3, Y4] : ((p_r(i_a, Y3) & (![Y5] : ($true => c_A(Y5))) & p_r(i_a, Y4) & (![Y6] : ($true => c_A(Y6)))) => ((Y3 = Y4)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
