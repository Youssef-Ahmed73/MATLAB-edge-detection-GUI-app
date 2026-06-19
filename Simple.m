Gx=[-1 0 1;-1 0 1;-1 0 1];
Gy=[-1 -1 -1;0 0 0;1 1 1];

image=imread('TestImage.jpg');
%image=imread('TestImage2.jpeg');
[r,c,l]=size(image);
red=image(:,:,1);
green=image(:,:,2);
blue=image(:,:,3);
grey=(red.*0.299)+(0.587.*green)+(0.114.*blue);
%imshow(grey);
grey_n=double(grey)/255.0;
padded=padding(grey_n,0);
h=waitbar(0,'Please wait');
Ix=convolution(padded,Gx,h,0,0.5);
Iy=convolution(padded,Gy,h,0.5,1);
close(h);
% Ix=convolution(padded,Gx);
% Iy=convolution(padded,Gy);

edge_strength=sqrt(Ix.^2 + Iy.^2);
imshow(edge_strength);

