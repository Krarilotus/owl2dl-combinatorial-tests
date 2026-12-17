% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, X1) & c_A(Y3))) & (![Y4, Y5] : ((p_r(Y4, X1) & c_A(Y4) & p_r(Y5, X1) & c_A(Y5)) => ((Y4 = Y5)))))))).
fof(ax_2, axiom, (![X6, Y7, Y8] : ((p_r(X6, Y7) & p_r(X6, Y8)) => (Y7 = Y8)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
