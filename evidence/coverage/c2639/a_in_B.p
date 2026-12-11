% Question: a_in_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false => p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) => p_r(Y4, X3)))).
fof(ax_3, axiom, $true).
fof(query, axiom, (~c_B(i_a))).
