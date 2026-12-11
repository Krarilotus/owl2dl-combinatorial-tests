% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2] : (p_r(Y2, X1) & p_r(Y2, Y2))) & (![Y3, Y4] : ((p_r(Y3, X1) & p_r(Y3, Y3) & p_r(Y4, X1) & p_r(Y4, Y4)) => ((Y3 = Y4))))) | $true)))).
fof(ax_2, axiom, (![X5] : ~(((?[Y6] : (p_r(Y6, X5) & p_r(Y6, Y6))) & (![Y7, Y8] : ((p_r(Y7, X5) & p_r(Y7, Y7) & p_r(Y8, X5) & p_r(Y8, Y8)) => ((Y7 = Y8))))) & $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
