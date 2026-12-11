% Question: a_in_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((![Y2] : ($true => $false)) | $true)))).
fof(ax_2, axiom, (![X3] : ~((![Y4] : ($true => $false)) & $true))).
fof(query, axiom, (~c_B(i_a))).
