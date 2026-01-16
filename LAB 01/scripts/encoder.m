[file, path] = uigetfile({'*.jpg;*.png;*.bmp'}, 'Image: ');
img = imread(fullfile(path, file));


if size(img,3) == 3
    R = img(:,:,1);
    G = img(:,:,2);
    B = img(:,:,3);
    img = uint8((R +G+B)/3);
end


[h,w] = size(img);
min1 = min(h,w);
R1 = floor((h-min1)/2) + 1;
C1 = floor((w-min1)/2) + 1;
centerimg = img(R1:R1+min1-1, C1:C1+min1-1);

disp('spatial resolution: ');
disp('0 : 100 x 100');
disp('1 : 200 x 200');
disp('2 : 400 x 400');
disp('3 : 800 x 800');
spa=input('Enter choice (0-3): ');

res = [100 200 400 800];
N = res(spa+1);


disp('intensity resolution: ');
disp('0 : 1 ');
disp('1 : 2');
disp('2 : 4');
disp('3 : 8');
intind=input('Enter choice (0-3): ');

bitarr=[1 2 4 8];
bits=bitarr(intind+1);
levels=2^bits;

[M, ~]=size(centerimg);
newimg = zeros(N, N, 'uint8');

for i = 1:N
    for j = 1:N
        x=round((i-1)*(M-1)/(N-1))+1;
        y=round((j-1)*(M-1)/(N-1))+1;
        newimg(i,j) = centerimg(x,y);
    end
end

final=floor(double(newimg) * levels / 256);

header=uint8(bitshift(spa, 2) + intind);
disp('encoding over');


save('encoded_image.mat', 'header', 'final');

