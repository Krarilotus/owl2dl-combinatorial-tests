% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2, Y3] : (p_s(X1, Y2) & p_r(Y2, i_b) & p_s(X1, Y3) & p_r(Y3, i_b) & (Y2 != Y3))))))).
fof(ax_2, axiom, (![X4] : ~($true & (?[Y5, Y6] : (p_s(X4, Y5) & p_r(Y5, i_b) & p_s(X4, Y6) & p_r(Y6, i_b) & (Y5 != Y6)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
