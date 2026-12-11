% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(X1, Y3) & (?[Y4] : ($true & p_r(Y4, i_a))))) & (![Y5, Y6] : ((p_r(X1, Y5) & (?[Y7] : ($true & p_r(Y7, i_a))) & p_r(X1, Y6) & (?[Y8] : ($true & p_r(Y8, i_a)))) => ((Y5 = Y6)))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
