clear;
close all;
w_bin=[8 4 2 1];
w_ther=[16 16 16 16 16 16 16];
code=(0:127).'; 
msb=floor(code/16);
lsb=mod(code,16);

ther=msb>=(1:7);
bin=dec2bin(lsb)-'0';
out=ther*w_ther.'+bin*w_bin.';

figure
stairs(code,out);

