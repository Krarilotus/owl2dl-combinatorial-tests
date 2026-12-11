% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_s(X1, Y3) & ($true & (![Y4] : ~(p_r(Y3, Y4) & $false))))) & (![Y5, Y6] : ((p_s(X1, Y5) & ($true & (![Y7] : ~(p_r(Y5, Y7) & $false))) & p_s(X1, Y6) & ($true & (![Y8] : ~(p_r(Y6, Y8) & $false)))) => ((Y5 = Y6)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
