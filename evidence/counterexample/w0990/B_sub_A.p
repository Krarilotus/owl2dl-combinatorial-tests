% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ($true & (![Y3] : ~(p_r(X1, Y3) & (?[Y4, Y5] : (p_r(Y3, Y4) & $false & p_r(Y3, Y5) & $false & (Y4 != Y5))))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
