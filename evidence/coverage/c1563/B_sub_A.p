% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : (($true & (![Y2] : ~(p_r(Y2, X1) & p_r(i_b, Y2)))) <=> ((X1 = i_b))))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) <=> p_r(X3, Y4)))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(Y6, X5) => (![Y7, Y8, Y9] : ((p_s(X5, Y7) & (![Y10] : ~(p_s(Y7, Y10) & p_r(Y10, Y10))) & p_s(X5, Y8) & (![Y11] : ~(p_s(Y8, Y11) & p_r(Y11, Y11))) & p_s(X5, Y9) & (![Y12] : ~(p_s(Y9, Y12) & p_r(Y12, Y12)))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
fof(ax_4, axiom, (![X13, Y14] : (p_r(Y14, X13) => (![Y15, Y16, Y17] : ((p_r(Y14, Y15) & (~(p_s(i_b, Y15))) & p_r(Y14, Y16) & (~(p_s(i_b, Y16))) & p_r(Y14, Y17) & (~(p_s(i_b, Y17)))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))))).
fof(ax_5, axiom, (![X18, Y19] : (p_s(X18, Y19) => ~(p_s(Y19, X18))))).
fof(ax_6, axiom, (![X20, Y21, Z22] : ((named(X20) & named(Y21) & (p_r(i_b, X20) & $false) & (p_r(i_b, Y21) & $false) & named(Z22) & p_s(X20, Z22) & p_s(Y21, Z22)) => (X20 = Y21)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
