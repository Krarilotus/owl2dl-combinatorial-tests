% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (p_r(X1, i_a) <=> (![Y2, Y3, Y4] : ((p_r(Y2, X1) & $false & p_r(Y3, X1) & $false & p_r(Y4, X1) & $false) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
