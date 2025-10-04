clc
clear 
close all
%--------------------------------------------------------------------------
B_nodes = [ 1,   2,   3,   4,   5,   6,   7,   8,   9,  10,  11,  12,  13, ...
    14,  15,  16, 17,  18,  19,  20,  21,  22,  23,  24,  25,  26,  27, ...
    28,  29,  30,  31,  35, 36,  40,  41,  45,  46,  47,  48,  49,  50,...
    51,  52,  53,  54,  55,  56,  60, 61,  65,  66,  70,  71,  72,  73, ...
    74,  75,  76,  77,  78,  79,  80,  81,  85, 86,  90,  91,  95,  96, ...
    97,  98,  99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, ...
    111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125];
%--------------------------------------------------------------------------
EAAD = 102:104;
EBBD = 2:4;
EDDD = 122:124;
EAB =  76:-25:26;
ECD = 96:-25:46;
ECDDD = 100:-25:50;
EADBD = 80:-25:30;
ECCD = 22:24;
EBC = 6:5:16;
EAD = 106:5:116;
EBDCD = 10:5:20;
EADDD = 110:5:120;
%--------------------------------------------------------------------------
FAADBBD = [27, 28, 29, 52, 53, 54, 77, 78, 79];
FABCD = [31, 36, 41, 56, 61, 66, 81, 86, 91];
FADBDCDDD = [35, 40, 45, 60, 65, 70, 85, 90, 95];
FBBDCCD = [7,  8,  9, 12, 13, 14, 17, 18, 19];
FCCDDDD =[47, 48, 49, 72, 73, 74, 97, 98, 99];
FDDDAAD = [107, 108, 109, 112, 113, 114, 117, 118, 119];
%--------------------------------------------------------------------------
fid = fopen('PBC3D.inp', 'w');
% Create node sets to write constraint equations
for i = 1:length(B_nodes(1,:))
    fprintf(fid, '*Nset, nset=N%d, instance=Part-1-1\n', B_nodes(1,i));
    fprintf(fid, '%d,\n', B_nodes(1,i));
end
%--------------------------------------------------------------------------
% Top and Bottom Faces
%--------------------------------------------------------------------------
for i = 1: length(FABCD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', FABCD(i));
    fprintf(fid, 'N%d, 1, -1.\n', FADBDCDDD(i));
    fprintf(fid, 'RP1, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', FABCD(i));
    fprintf(fid, 'N%d, 2, -1.\n', FADBDCDDD(i));
    fprintf(fid, 'RP3, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', FABCD(i));
    fprintf(fid, 'N%d, 3, -1.\n', FADBDCDDD(i));
    fprintf(fid, 'RP2, 3, -1.\n');
end
%--------------------------------------------------------------------------
% Right and Left Faces
%--------------------------------------------------------------------------
for i = 1: length(FBBDCCD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 9+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', FBBDCCD(i));
    fprintf(fid, 'N%d, 1, -1.\n', FDDDAAD(i));
    fprintf(fid, 'RP3, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 9+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', FBBDCCD(i));
    fprintf(fid, 'N%d, 2, -1.\n', FDDDAAD(i));
    fprintf(fid, 'RP2, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 9+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', FBBDCCD(i));
    fprintf(fid, 'N%d, 3, -1.\n', FDDDAAD(i));
    fprintf(fid, 'RP1, 3, -1.\n');
end
%--------------------------------------------------------------------------
% Front and Back Faces
%--------------------------------------------------------------------------
for i = 1: length(FAADBBD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 18+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', FAADBBD(i));
    fprintf(fid, 'N%d, 1, -1.\n', FCCDDDD(i));
    fprintf(fid, 'RP2, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 18+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', FAADBBD(i));
    fprintf(fid, 'N%d, 2, -1.\n', FCCDDDD(i));
    fprintf(fid, 'RP1, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 18+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', FAADBBD(i));
    fprintf(fid, 'N%d, 3, -1.\n', FCCDDDD(i));
    fprintf(fid, 'RP3, 3, -1.\n');
end
%--------------------------------------------------------------------------
%Edges
%--------------------------------------------------------------------------
%EAAD and EBBD
%--------------------------------------------------------------------------
for i = 1: length(EAAD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 27+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', EBBD(i));
    fprintf(fid, 'N%d, 1, -1.\n', EAAD(i));
    fprintf(fid, 'RP3, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 27+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', EBBD(i));
    fprintf(fid, 'N%d, 2, -1.\n', EAAD(i));
    fprintf(fid, 'RP2, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 27+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', EBBD(i));
    fprintf(fid, 'N%d, 3, -1.\n', EAAD(i));
    fprintf(fid, 'RP1, 3, -1.\n');
end
%--------------------------------------------------------------------------
%EDDD and EAAD
%--------------------------------------------------------------------------
for i = 1: length(EAAD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 30+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', EAAD(i));
    fprintf(fid, 'N%d, 1, -1.\n', EDDD(i));
    fprintf(fid, 'RP2, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 30+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', EAAD(i));
    fprintf(fid, 'N%d, 2, -1.\n', EDDD(i));
    fprintf(fid, 'RP1, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 30+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', EAAD(i));
    fprintf(fid, 'N%d, 3, -1.\n', EDDD(i));
    fprintf(fid, 'RP3, 3, -1.\n');
end
%--------------------------------------------------------------------------
%ECCD and EDDD
%--------------------------------------------------------------------------
for i = 1: length(EAAD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 33+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', ECCD(i));
    fprintf(fid, 'N%d, 1, -1.\n', EDDD(i));
    fprintf(fid, 'RP3, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 33+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', ECCD(i));
    fprintf(fid, 'N%d, 2, -1.\n', EDDD(i));
    fprintf(fid, 'RP2, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 33+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', ECCD(i));
    fprintf(fid, 'N%d, 3, -1.\n', EDDD(i));
    fprintf(fid, 'RP1, 3, -1.\n');
end
%--------------------------------------------------------------------------
% EAB and ECD
%--------------------------------------------------------------------------
for i = 1: length(EAB(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 36+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', EAB(i));
    fprintf(fid, 'N%d, 1, -1.\n', ECD(i));
    fprintf(fid, 'RP2, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 36+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', EAB(i));
    fprintf(fid, 'N%d, 2, -1.\n', ECD(i));
    fprintf(fid, 'RP1, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 36+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', EAB(i));
    fprintf(fid, 'N%d, 3, -1.\n', ECD(i));
    fprintf(fid, 'RP3, 3, -1.\n');
end
%--------------------------------------------------------------------------
% ECDDD and ECD
%--------------------------------------------------------------------------
for i = 1: length(ECD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 39+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', ECD(i));
    fprintf(fid, 'N%d, 1, -1.\n', ECDDD(i));
    fprintf(fid, 'RP1, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 39+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', ECD(i));
    fprintf(fid, 'N%d, 2, -1.\n', ECDDD(i));
    fprintf(fid, 'RP3, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 39+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', ECD(i));
    fprintf(fid, 'N%d, 3, -1.\n', ECDDD(i));
    fprintf(fid, 'RP2, 3, -1.\n');
end
%--------------------------------------------------------------------------
% EADBD and ECDDD
%--------------------------------------------------------------------------
for i = 1: length(EADBD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 42+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', EADBD(i));
    fprintf(fid, 'N%d, 1, -1.\n', ECDDD(i));
    fprintf(fid, 'RP2, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 42+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', EADBD(i));
    fprintf(fid, 'N%d, 2, -1.\n', ECDDD(i));
    fprintf(fid, 'RP1, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 42+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', EADBD(i));
    fprintf(fid, 'N%d, 3, -1.\n', ECDDD(i));
    fprintf(fid, 'RP3, 3, -1.\n');
end
%--------------------------------------------------------------------------
% EBC and EAD
%--------------------------------------------------------------------------
for i = 1: length(EBC(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 45+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', EBC(i));
    fprintf(fid, 'N%d, 1, -1.\n', EAD(i));
    fprintf(fid, 'RP3, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 45+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', EBC(i));
    fprintf(fid, 'N%d, 2, -1.\n', EAD(i));
    fprintf(fid, 'RP2, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 45+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', EBC(i));
    fprintf(fid, 'N%d, 3, -1.\n', EAD(i));
    fprintf(fid, 'RP1, 3, -1.\n');
end
%--------------------------------------------------------------------------
% EAD and EADDD
%--------------------------------------------------------------------------
for i = 1: length(EAD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 48+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', EAD(i));
    fprintf(fid, 'N%d, 1, -1.\n', EADDD(i));
    fprintf(fid, 'RP1, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 48+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', EAD(i));
    fprintf(fid, 'N%d, 2, -1.\n', EADDD(i));
    fprintf(fid, 'RP2, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 48+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', EAD(i));
    fprintf(fid, 'N%d, 3, -1.\n', EADDD(i));
    fprintf(fid, 'RP3, 3, -1.\n');
end
%--------------------------------------------------------------------------
% EBDCD and EADDD
%--------------------------------------------------------------------------
for i = 1: length(EBDCD(1,:))
    fprintf(fid, '** Constraint: Eq%dx\n', 51+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 1, 1.\n', EBDCD(i));
    fprintf(fid, 'N%d, 1, -1.\n', EADDD(i));
    fprintf(fid, 'RP3, 1, -1.\n');
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dy\n', 51+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 2, 1.\n', EBDCD(i));
    fprintf(fid, 'N%d, 2, -1.\n', EADDD(i));
    fprintf(fid, 'RP2, 2, -1.\n');  
    %---------------------------------------------------------------------- 
    fprintf(fid, '** Constraint: Eq%dz\n', 51+i);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'N%d, 3, 1.\n', EBDCD(i));
    fprintf(fid, 'N%d, 3, -1.\n', EADDD(i));
    fprintf(fid, 'RP1, 3, -1.\n');
end
%--------------------------------------------------------------------------
% Corners
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dx\n', 55);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NA, 1, 1.\n');
    fprintf(fid, 'ND, 1, -1.\n');
    fprintf(fid, 'RP2, 1, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dy\n', 55);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NA, 2, 1.\n');
    fprintf(fid, 'ND, 2, -1.\n');
    fprintf(fid, 'RP1, 2, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dz\n', 55);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NA, 3, 1.\n');
    fprintf(fid, 'ND, 3, -1.\n');
    fprintf(fid, 'RP3, 3, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dx\n', 56);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NC, 1, 1.\n');
    fprintf(fid, 'ND, 1, -1.\n');
    fprintf(fid, 'RP3, 1, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dy\n', 56);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NC, 2, 1.\n');
    fprintf(fid, 'ND, 2, -1.\n');
    fprintf(fid, 'RP2, 2, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dz\n', 56);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NC, 3, 1.\n');
    fprintf(fid, 'ND, 3, -1.\n');
    fprintf(fid, 'RP1, 3, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dx\n', 57);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NB, 1, 1.\n');
    fprintf(fid, 'NC, 1, -1.\n');
    fprintf(fid, 'RP2, 1, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dy\n', 57);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NB, 2, 1.\n');
    fprintf(fid, 'NC, 2, -1.\n');
    fprintf(fid, 'RP1, 2, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dz\n', 57);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NB, 3, 1.\n');
    fprintf(fid, 'NC, 3, -1.\n');
    fprintf(fid, 'RP3, 3, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dx\n', 59);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NAD, 1, 1.\n');
    fprintf(fid, 'NDD, 1, -1.\n');
    fprintf(fid, 'RP2, 1, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dy\n', 59);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NAD, 2, 1.\n');
    fprintf(fid, 'NDD, 2, -1.\n');
    fprintf(fid, 'RP1, 2, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dz\n', 59);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NAD, 3, 1.\n');
    fprintf(fid, 'NDD, 3, -1.\n');
    fprintf(fid, 'RP3, 3, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dx\n', 58);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NBD, 1, 1.\n');
    fprintf(fid, 'NAD, 1, -1.\n');
    fprintf(fid, 'RP3, 1, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dy\n', 58);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NBD, 2, 1.\n');
    fprintf(fid, 'NAD, 2, -1.\n');
    fprintf(fid, 'RP2, 2, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dz\n', 58);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NBD, 3, 1.\n');
    fprintf(fid, 'NAD, 3, -1.\n');
    fprintf(fid, 'RP1, 3, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dx\n', 60);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NCD, 1, 1.\n');
    fprintf(fid, 'NDD, 1, -1.\n');
    fprintf(fid, 'RP3, 1, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dy\n', 60);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NCD, 2, 1.\n');
    fprintf(fid, 'NDD, 2, -1.\n');
    fprintf(fid, 'RP2, 2, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dz\n', 60);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'NCD, 3, 1.\n');
    fprintf(fid, 'NDD, 3, -1.\n');
    fprintf(fid, 'RP1, 3, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dx\n', 61);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'ND, 1, 1.\n');
    fprintf(fid, 'NDD, 1, -1.\n');
    fprintf(fid, 'RP1, 1, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dy\n', 61);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'ND, 2, 1.\n');
    fprintf(fid, 'NDD, 2, -1.\n');
    fprintf(fid, 'RP3, 2, -1.\n');
%--------------------------------------------------------------------------
    fprintf(fid, '** Constraint: Eq%dz\n', 61);
    fprintf(fid, '*Equation\n');
    fprintf(fid, '3\n');
    fprintf(fid, 'ND, 3, 1.\n');
    fprintf(fid, 'NDD, 3, -1.\n');
    fprintf(fid, 'RP2, 3, -1.\n');
%--------------------------------------------------------------------------

fclose(fid);
