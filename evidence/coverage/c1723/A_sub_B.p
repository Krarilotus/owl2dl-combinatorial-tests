% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => (![Y3] : (p_s(Y2, Y3) => (![Y4, Y5] : ((p_s(Y4, Y3) & $false & p_s(Y5, Y3) & $false) => ((Y4 = Y5))))))))).
fof(ax_2, axiom, (![X6, X7, Y8] : ((p_s(Y8, X6) & p_s(Y8, X7)) => (X6 = X7)))).
fof(ax_3, axiom, (![X9] : p_s(X9, X9))).
fof(ax_4, axiom, p_s(i_a, i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
