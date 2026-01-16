load('encoded_image.mat');

spa = bitshift(header, -2);
intind = bitand(header, 3);

res = [100 200 400 800];
bits = [1 2 4 8];

nbits=bits(intind+1);
nb=2^nbits;
img1=uint8(double(final)*(256/nb));
imshow(img1);
title(['final pic: ', ...
    num2str(res(spa+1)), ' x ', ...
    num2str(res(spa+1)), ...
    ', ', num2str(nbits), '-bit']);
