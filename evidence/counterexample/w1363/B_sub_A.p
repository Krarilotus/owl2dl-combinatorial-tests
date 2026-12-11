% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : ((![Y2, Y3, Y4] : ((p_r(X1, Y2) & $false & p_r(X1, Y3) & $false & p_r(X1, Y4) & $false) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))) => p_r(i_a, X1)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
