% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2, Y3] : (p_r(X1, Y2) & c_A(Y2) & p_r(X1, Y3) & c_A(Y3) & (Y2 != Y3))))))).
fof(ax_2, axiom, (![X4] : ~($true & (?[Y5, Y6] : (p_r(X4, Y5) & c_A(Y5) & p_r(X4, Y6) & c_A(Y6) & (Y5 != Y6)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
