% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_r(X1, X1) | (![Y2, Y3, Y4] : ((p_s(X1, Y2) & ((Y2 = i_a)) & p_s(X1, Y3) & ((Y3 = i_a)) & p_s(X1, Y4) & ((Y4 = i_a))) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))))))).
fof(ax_2, axiom, (![X5] : ~(p_r(X5, X5) & (![Y6, Y7, Y8] : ((p_s(X5, Y6) & ((Y6 = i_a)) & p_s(X5, Y7) & ((Y7 = i_a)) & p_s(X5, Y8) & ((Y8 = i_a))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
