% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2] : ($false & p_r(Y2, i_b))))))).
fof(ax_2, axiom, (![X3] : ~($true & (?[Y4] : ($false & p_r(Y4, i_b)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
