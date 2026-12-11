% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (((?[Y2, Y3] : (p_r(Y2, X1) & $true & p_r(Y3, X1) & $true & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(Y4, X1) & $true & p_r(Y5, X1) & $true & p_r(Y6, X1) & $true) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) <=> ((X1 = i_a) | (X1 = i_b))))).
fof(ax_2, axiom, (![X7, Y8] : (p_r(X7, Y8) <=> p_r(Y8, X7)))).
fof(ax_3, axiom, (![X9, Y10] : ($false => $false))).
fof(ax_4, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
