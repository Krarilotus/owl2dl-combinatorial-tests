% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, Y2) & (?[Y4] : (p_r(Y4, Y3) & p_r(Y4, Y4))))) & (![Y5, Y6] : ((p_r(Y5, Y2) & (?[Y7] : (p_r(Y7, Y5) & p_r(Y7, Y7))) & p_r(Y6, Y2) & (?[Y8] : (p_r(Y8, Y6) & p_r(Y8, Y8)))) => ((Y5 = Y6)))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
