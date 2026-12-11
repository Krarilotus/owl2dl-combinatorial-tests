% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, X1) & (?[Y4] : (p_r(Y3, Y4) & p_r(Y4, Y4))))) & (![Y5, Y6] : ((p_r(Y5, X1) & (?[Y7] : (p_r(Y5, Y7) & p_r(Y7, Y7))) & p_r(Y6, X1) & (?[Y8] : (p_r(Y6, Y8) & p_r(Y8, Y8)))) => ((Y5 = Y6)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
