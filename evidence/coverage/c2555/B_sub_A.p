% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y3, X1) & (![Y5, Y6] : ((p_s(Y3, Y5) & $false & p_s(Y3, Y6) & $false) => ((Y5 = Y6)))) & p_r(Y4, X1) & (![Y7, Y8] : ((p_s(Y4, Y7) & $false & p_s(Y4, Y8) & $false) => ((Y7 = Y8)))) & (Y3 != Y4)))))).
fof(ax_2, axiom, (![X9, Y10] : ($true => $true))).
fof(ax_3, axiom, (![X11, Y12] : (p_s(Y12, X11) => ($false | ((Y12 = i_a) | (Y12 = i_b)))))).
fof(ax_4, axiom, (![X13] : p_s(X13, X13))).
fof(ax_5, axiom, (![X14, Y15] : ($true => $true))).
fof(ax_6, axiom, (![X16, Y17, Z18] : (($false & $false) => $false))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
