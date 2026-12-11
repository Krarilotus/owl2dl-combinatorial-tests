% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (p_r(X1, i_a) <=> (![Y2, Y3, Y4] : ((p_r(X1, Y2) & c_B(Y2) & p_r(X1, Y3) & c_B(Y3) & p_r(X1, Y4) & c_B(Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
fof(ax_2, axiom, (![X5, Y6] : (p_s(Y6, X5) => p_r(X5, Y6)))).
fof(ax_3, axiom, ~($true)).
fof(ax_4, axiom, (i_a = i_b)).
