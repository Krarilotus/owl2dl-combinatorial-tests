% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_r(X1, X1) | (![Y2, Y3] : ((p_r(Y2, X1) & ((Y2 = i_a) | (Y2 = i_b)) & p_r(Y3, X1) & ((Y3 = i_a) | (Y3 = i_b))) => ((Y2 = Y3)))))))).
fof(ax_2, axiom, (![X4] : ~(p_r(X4, X4) & (![Y5, Y6] : ((p_r(Y5, X4) & ((Y5 = i_a) | (Y5 = i_b)) & p_r(Y6, X4) & ((Y6 = i_a) | (Y6 = i_b))) => ((Y5 = Y6))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
