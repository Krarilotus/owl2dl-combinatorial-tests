% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ($false <=> $false))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(Y6, X5) => (?[Y7, Y8] : (p_r(Y7, X5) & (![Y9] : ($true => p_s(Y9, Y9))) & p_r(Y8, X5) & (![Y10] : ($true => p_s(Y10, Y10))) & (Y7 != Y8)))))).
fof(ax_4, axiom, (![X11, Y12] : (p_r(Y12, X11) => ~(p_r(X11, Y12))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
