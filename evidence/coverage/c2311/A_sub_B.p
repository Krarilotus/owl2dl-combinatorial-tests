% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : ($false => (![Y2, Y3] : ((p_s(Y2, X1) & p_r(Y2, i_b) & p_s(Y3, X1) & p_r(Y3, i_b)) => ((Y2 = Y3))))))).
fof(ax_2, axiom, (![X4] : (((?[Y5] : (p_s(Y5, X4) & c_A(Y5))) & (![Y6, Y7] : ((p_s(Y6, X4) & c_A(Y6) & p_s(Y7, X4) & c_A(Y7)) => ((Y6 = Y7))))) <=> p_s(X4, i_a)))).
fof(ax_3, axiom, (![X8, Y9] : (p_s(Y9, X8) => p_s(X8, Y9)))).
fof(ax_4, axiom, (![X10, Y11] : (p_s(Y11, X10) => ~(p_s(X10, Y11))))).
fof(ax_5, axiom, (![X12, Y13, Z14] : ((named(X12) & named(Y13) & (p_s(X12, i_b) & ((X12 = i_b))) & (p_s(Y13, i_b) & ((Y13 = i_b))) & named(Z14) & p_r(Z14, X12) & p_r(Z14, Y13)) => (X12 = Y13)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
