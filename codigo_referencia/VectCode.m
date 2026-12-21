% entire matrices are being entered here for X and y
% X and Y are joint angles
% each has 100 rows
% each column of X and Y are trials

function [mnvmag,sdvmag,mnphsang] = VectCode(joint1,joint2)

% find the difference between each point in time
% this will leave you with one less point than the entry matrix
xd=diff(joint1);
yd=diff(joint2);
   
% find the vector magnitude between each xd-yd pair
% use ./ to do the operation on each pt instantly
vmag =sqrt(xd.^2+yd.^2);

% cosine and sine for each xd yd pair
cosang=xd./vmag;    %cosine theta=adj/hypo      % eqn 2 Chang et al. 2008
sinang=yd./vmag;    % since theta= opp/hypo     % eqn 3 Chang et al. 2008

%find the phase angle for all 99 points
%this is a matrix
phsangle=atan2(sinang, cosang)*(180/pi);        % eqn 1 Chang et al. 2008

%----------------------------------------
% Find the means
% use the 2 to get the mean across columns (means over the entire stride)
mncosang=mean(cosang,2);
mnsinang=mean(sinang,2);


mnphsang=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

%Bats rules about less than mean x <0  
coslogic= mncosang < 0;                 % if value is less than zero, make it 1
coslogic=coslogic*180;                  % turns 1's from above into 180's
mnphsang=mnphsang + coslogic;         % adds 180 to the mean phase angle


[r,c]=size(mnphsang);
for j = 1:r
    if mnphsang(j,1) < 0
        mnphsang(j,1) = mnphsang(j,1) + 360;
%        mnphsang(j,1) = mnphsang(j,1) + 180;
    end
end

%find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
mnvmag=sqrt(mncosang.^2+mnsinang.^2);
%coordination variability is the standard deviation of the vector 
%The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
%a transformation of the mean vector into a variance score in degree units 

sdvmag=sqrt(2*(1-mnvmag))*(180/pi);

