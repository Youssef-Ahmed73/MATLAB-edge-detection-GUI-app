function output=convolution(input,kernel,varargin)
[r,c]=size(input);
[r_k,c_k]=size(kernel);

output=zeros(r-r_k+1,c-c_k+1);

total = (r-r_k+1) * (c-c_k+1); % total iterations
count = 0;

    if nargin > 2
        wb      = varargin{1};  % waitbar handle
        minVal  = varargin{2};
        maxVal  = varargin{3};
        useWait = true;
    else
        useWait = false;
    end


for i=r_k-1:r-r_k+1
    for j=c_k-1:c-c_k+1
        temp=kernel.* input(i:i+r_k-1,j:j+c_k-1);
        output(i-r_k+2,j-c_k+2)=sum(temp(1:end));
        count = count + 1;
    end
    if useWait
            progress = minVal + (count/total) * (maxVal - minVal);
            waitbar(progress, wb, 'In progress');
    end
end