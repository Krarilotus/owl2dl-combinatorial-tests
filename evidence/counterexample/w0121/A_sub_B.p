% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_r(X1, X1) | (![Y2, Y3] : ((p_s(X1, Y2) & ((Y2 = i_a)) & p_s(X1, Y3) & ((Y3 = i_a))) => ((Y2 = Y3)))))))).
fof(ax_2, axiom, (![X4] : ~(p_r(X4, X4) & (![Y5, Y6] : ((p_s(X4, Y5) & ((Y5 = i_a)) & p_s(X4, Y6) & ((Y6 = i_a))) => ((Y5 = Y6))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
