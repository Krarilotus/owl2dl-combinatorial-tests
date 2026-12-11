% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) => (?[Y5] : (p_s(Y5, X3) & ((?[Y6, Y7] : (p_s(Y5, Y6) & p_r(Y6, Y6) & p_s(Y5, Y7) & p_r(Y7, Y7) & (Y6 != Y7))) & (![Y8, Y9, Y10] : ((p_s(Y5, Y8) & p_r(Y8, Y8) & p_s(Y5, Y9) & p_r(Y9, Y9) & p_s(Y5, Y10) & p_r(Y10, Y10)) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))))))))).
fof(ax_3, axiom, (![X11, Y12] : ($true => (p_r(X11, i_b) | p_s(i_b, X11))))).
fof(ax_4, axiom, (![X13, Y14, Y15] : ((p_s(X13, Y14) & p_s(X13, Y15)) => (Y14 = Y15)))).
fof(ax_5, axiom, (![X16] : ~(p_r(X16, X16)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
