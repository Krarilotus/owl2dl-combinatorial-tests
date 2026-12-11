% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2] : (p_r(X1, Y2) & c_A(Y2))) & (![Y3, Y4] : ((p_r(X1, Y3) & c_A(Y3) & p_r(X1, Y4) & c_A(Y4)) => ((Y3 = Y4))))) | $true)))).
fof(ax_2, axiom, (![X5] : ~(((?[Y6] : (p_r(X5, Y6) & c_A(Y6))) & (![Y7, Y8] : ((p_r(X5, Y7) & c_A(Y7) & p_r(X5, Y8) & c_A(Y8)) => ((Y7 = Y8))))) & $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
