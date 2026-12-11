% Question: a_in_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((~($true)) | $false)))).
fof(ax_2, axiom, (![X2] : ~((~($true)) & $false))).
fof(query, axiom, (~c_A(i_a))).
