clear;
addpath readonly
load readonly/E2model.mat

G = getParamESC('GParam',35,model)

display(G)

