% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3] : (p_r(Y3, Y2) & (![Y4, Y5, Y6] : ((p_r(Y3, Y4) & $true & p_r(Y3, Y5) & $true & p_r(Y3, Y6) & $true) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
