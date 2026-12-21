% this program produces the vector codes for two input variables


function [phsang] = VectCodeTrials(joint1,joint2)

% find the difference between each point in time
% this will leave you with one less point that the entry matrix
xd=diff(joint1);
yd=diff(joint2);


% find the vector magnitude between each xd-yd pair
% use ./ to do the operation on each pt instantly
vmag =sqrt(xd.^2+yd.^2);

% cosine and sine for each xd yd pair
cosang=xd./vmag;
sinang=yd./vmag;

%find the phase angle for all 99 points
%this is a matrix
phsang=atan2(sinang, cosang)*(180/pi);




[r,c]=size(phsang);
for j = 1:r
      if phsang(j,1) < 0
          phsang(j,1) = phsang(j,1) + 360;
%         phsang(j,1) = phsang(j,1) + 180;
      end
   end
end

