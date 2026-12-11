% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2] : ($false & $true)) <=> $false))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) <=> p_s(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6, Z7] : ((p_s(Y6, X5) & p_s(Z7, Y6)) => p_s(Z7, X5)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
