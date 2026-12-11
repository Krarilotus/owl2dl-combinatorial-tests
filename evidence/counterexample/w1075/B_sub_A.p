% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ($true & (![Y3] : ~(p_s(X1, Y3) & ((?[Y4] : (p_r(Y3, Y4) & $false)) & (![Y5, Y6] : ((p_r(Y3, Y5) & $false & p_r(Y3, Y6) & $false) => ((Y5 = Y6))))))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
