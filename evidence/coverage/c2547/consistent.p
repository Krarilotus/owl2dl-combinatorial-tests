% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (c_B(X1) <=> (p_s(i_b, X1) | (?[Y2] : ($false & p_s(Y2, i_a))))))).
fof(ax_2, axiom, (![X3] : ~(p_s(i_b, X3) & (?[Y4] : ($false & p_s(Y4, i_a)))))).
fof(ax_3, axiom, (![X5, X6, X7] : ((p_r(X5, X6) & p_r(X6, X7)) => p_s(X7, X5)))).
fof(ax_4, axiom, (![X8, Y9] : ($true => (c_A(Y9) & $false)))).
fof(ax_5, axiom, (![X10, Y11] : (p_r(Y11, X10) => ~(p_r(X10, Y11))))).
