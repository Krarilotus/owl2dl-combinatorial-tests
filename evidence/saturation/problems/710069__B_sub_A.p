% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(X1, Y3) & c_A(Y3))) & (![Y4, Y5] : ((p_r(X1, Y4) & c_A(Y4) & p_r(X1, Y5) & c_A(Y5)) => ((Y4 = Y5)))))))).
fof(ax_2, axiom, (![X6, X7, Y8] : ((p_r(X6, Y8) & p_r(X7, Y8)) => (X6 = X7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
