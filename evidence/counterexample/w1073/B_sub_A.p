% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ($true & (![Y3] : ~(p_r(X1, Y3) & ((?[Y4, Y5] : (p_r(Y3, Y4) & $false & p_r(Y3, Y5) & $false & (Y4 != Y5))) & (![Y6, Y7, Y8] : ((p_r(Y3, Y6) & $false & p_r(Y3, Y7) & $false & p_r(Y3, Y8) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
