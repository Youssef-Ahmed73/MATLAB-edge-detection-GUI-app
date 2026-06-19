function output=padding(input,type)
[r,c]=size(input);
output=ones(r+2,c+2);
if isnumeric(type)
    output = output * type;
end
output(2:end-1 , 2:end-1)=input;
