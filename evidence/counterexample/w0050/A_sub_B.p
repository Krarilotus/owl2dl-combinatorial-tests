% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (![Y2, Y3] : ((p_r(X1, Y2) & ((Y2 = i_a)) & p_r(X1, Y3) & ((Y3 = i_a))) => ((Y2 = Y3))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
