% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2, Y3] : (p_r(X1, Y2) & $false & p_r(X1, Y3) & $false & (Y2 != Y3))))))).
fof(ax_2, axiom, (![X4] : ~($true & (?[Y5, Y6] : (p_r(X4, Y5) & $false & p_r(X4, Y6) & $false & (Y5 != Y6)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
