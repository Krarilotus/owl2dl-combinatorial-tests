% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2] : (p_r(X1, Y2) & p_s(Y2, Y2))))))).
fof(ax_2, axiom, (![X3] : ~($true & (?[Y4] : (p_r(X3, Y4) & p_s(Y4, Y4)))))).
fof(ax_3, axiom, (![X5, Y6, Y7] : ((p_r(Y6, X5) & p_r(Y7, X5)) => (Y6 = Y7)))).
fof(ax_4, axiom, (![X8] : p_r(X8, X8))).
fof(ax_5, axiom, (![X9, Y10, Z23] : ((named(X9) & named(Y10) & (![Y11, Y12, Y13] : ((p_s(X9, Y11) & (![Y14] : ($true => ((Y14 = i_b)))) & p_s(X9, Y12) & (![Y15] : ($true => ((Y15 = i_b)))) & p_s(X9, Y13) & (![Y16] : ($true => ((Y16 = i_b))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & (![Y17, Y18, Y19] : ((p_s(Y10, Y17) & (![Y20] : ($true => ((Y20 = i_b)))) & p_s(Y10, Y18) & (![Y21] : ($true => ((Y21 = i_b)))) & p_s(Y10, Y19) & (![Y22] : ($true => ((Y22 = i_b))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & named(Z23) & p_s(X9, Z23) & p_s(Y10, Z23)) => (X9 = Y10)))).
fof(ax_6, axiom, (![X24, Y25, Z46] : ((named(X24) & named(Y25) & ((?[Y26, Y27] : (p_s(Y26, X24) & (?[Y28] : (p_s(Y28, Y26) & p_s(i_b, Y28))) & p_s(Y27, X24) & (?[Y29] : (p_s(Y29, Y27) & p_s(i_b, Y29))) & (Y26 != Y27))) & (![Y30, Y31, Y32] : ((p_s(Y30, X24) & (?[Y33] : (p_s(Y33, Y30) & p_s(i_b, Y33))) & p_s(Y31, X24) & (?[Y34] : (p_s(Y34, Y31) & p_s(i_b, Y34))) & p_s(Y32, X24) & (?[Y35] : (p_s(Y35, Y32) & p_s(i_b, Y35)))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & ((?[Y36, Y37] : (p_s(Y36, Y25) & (?[Y38] : (p_s(Y38, Y36) & p_s(i_b, Y38))) & p_s(Y37, Y25) & (?[Y39] : (p_s(Y39, Y37) & p_s(i_b, Y39))) & (Y36 != Y37))) & (![Y40, Y41, Y42] : ((p_s(Y40, Y25) & (?[Y43] : (p_s(Y43, Y40) & p_s(i_b, Y43))) & p_s(Y41, Y25) & (?[Y44] : (p_s(Y44, Y41) & p_s(i_b, Y44))) & p_s(Y42, Y25) & (?[Y45] : (p_s(Y45, Y42) & p_s(i_b, Y45)))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z46) & p_r(Z46, X24) & p_r(Z46, Y25)) => (X24 = Y25)))).
fof(ax_7, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
