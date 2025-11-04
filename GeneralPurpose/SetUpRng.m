% SetUpRng.m
%
% Set up the random number generator and get the base seed.
%
% INPUT
% n/a
%
% OUTPUT
% baseSeed          - seed at which number generator starts
%
% written by C. Teufel (teufelc@cardiff.ac.uk), 06/16

function baseSeed = SetUpRng

rng(sum(100*clock));
baseSeed = floor(rand*2^32);
rng(baseSeed, 'twister'); 