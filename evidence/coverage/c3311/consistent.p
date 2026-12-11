% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((![Y2] : (p_r(X1, Y2) => $true)) | p_s(X1, X1))))).
fof(ax_2, axiom, (![X3] : ~((![Y4] : (p_r(X3, Y4) => $true)) & p_s(X3, X3)))).
fof(ax_3, axiom, (![X5, X6, Y7] : ((p_r(X5, Y7) & p_r(X6, Y7)) => (X5 = X6)))).
fof(ax_4, axiom, (![X8] : ~(p_r(X8, X8)))).
fof(ax_5, axiom, p_r(i_b, i_b)).
