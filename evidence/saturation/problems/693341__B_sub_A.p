% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3] : (p_r(Y3, Y2) & c_A(Y3)))))).
fof(ax_2, axiom, (![X4, Y5, Y6] : ((p_r(X4, Y5) & p_r(X4, Y6)) => (Y5 = Y6)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
