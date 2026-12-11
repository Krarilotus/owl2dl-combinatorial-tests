% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false => (![Y3, Y4] : ((p_s(Y3, X1) & (![Y5, Y6, Y7] : ((p_r(Y5, Y3) & p_r(Y5, Y5) & p_r(Y6, Y3) & p_r(Y6, Y6) & p_r(Y7, Y3) & p_r(Y7, Y7)) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))) & p_s(Y4, X1) & (![Y8, Y9, Y10] : ((p_r(Y8, Y4) & p_r(Y8, Y8) & p_r(Y9, Y4) & p_r(Y9, Y9) & p_r(Y10, Y4) & p_r(Y10, Y10)) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))) => ((Y3 = Y4))))))).
fof(ax_2, axiom, (![X11, Y12] : (p_s(Y12, X11) => (![Y13, Y14, Y15] : ((p_s(X11, Y13) & p_s(i_b, Y13) & p_s(X11, Y14) & p_s(i_b, Y14) & p_s(X11, Y15) & p_s(i_b, Y15)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))))).
fof(ax_3, axiom, (![X16, Y17, Y18] : ((p_r(X16, Y17) & p_r(X16, Y18)) => (Y17 = Y18)))).
fof(ax_4, axiom, (![X19, X20, Y21] : ((p_s(X19, Y21) & p_s(X20, Y21)) => (X19 = X20)))).
fof(ax_5, axiom, p_r(i_b, i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
