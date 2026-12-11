% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(X1, Y3) & (?[Y4] : (p_r(Y4, Y3) & p_r(Y4, Y4))))) & (![Y5, Y6] : ((p_r(X1, Y5) & (?[Y7] : (p_r(Y7, Y5) & p_r(Y7, Y7))) & p_r(X1, Y6) & (?[Y8] : (p_r(Y8, Y6) & p_r(Y8, Y8)))) => ((Y5 = Y6)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
