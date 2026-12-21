% variability.m
% Rotina para calcular a variabilidade do coupling angle - estudo1
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%% ANTES DE RODAR A ROTINA, VERIFICAR:
%%% Qual grupo que ira considerar;
%%% Trocar no loop dos graficos (linha: 167): D ou E / P ou NP  -- De
%%% acordo com o grupo controle ou AVE

%%% Do mesmo modo que anteriormente, verificar os loops de relacionamento
%%% Relacionamento entre coxa e perna e perna e pe 
%%% Isso devera ser feito pois essa rotina foi desenvolvida para rodar um lado
%%% por vez.


% Melissa Leandro Celestino
% 28 marco 2018

% Preparando para carregar os arquivos
close all
clear all
clc


grupo=input('Grupo (ex: gcon (controle), gave (ave)): ', 's');

    
sujeitos_gcon={'aa';'an';'dm';'ea';'ec';'gc';'is';'jr';'ma';'mc';'me';'mh';'mi';'mt';'re';'rs';'rt';'zb'};
trial_gcon= [11 12 13 14 15; ...      % aa #1
    12 20 21 22 23; ...               % an #2
    9 10 11 13 14; ...                % dm #3
    8 15 16 17 18; ...                % ea #4
    13 15 19 29 31; ...               % ec #5
    15 17 21 22 23; ...               % gc #6
    15 16 17 18 26; ...               % is #7
    11 14 16 19 21; ...               % jr #8
    10 25 27 28 29; ...               % ma #9
    12 13 21 22 26; ...               % mc #10
    12 14 15 16 17; ...               % me #11
    13 15 17 19 21; ...               % mh #12 
    8 11 13 15 17; ...                % mi #13
    9 10 11 12 19; ...                % mt #14
    12 15 17 18 19; ...               % re #15
    13 15 17 25 27; ...               % rs #16
    14 17 21 26 29; ...               % rt #17
    11 18 20 21 22];                  % zb #18 

sujeitos_ave = {'ao';'ar';'cc';'cm';'cp';'eb';'fa';'ff';'ge';'gf';'jm';'kk';'lm';'ma';'md';'mg';'mu';'na';'no';...
    'oa';'rc';'rt';'sf';'ss';'st'};
trial_ave = [14 15 16 17 23;...  % ao #1
    15 17 19 21 16;...           % ar #2
    14 16 18 20 24;...           % cc #3
    10 12 14 15 17;...           % cm #4
    14 15 16 17 19;...           % cp #5
    14 15 23 28 31;...           % eb #6
    18 19 16 21 27;...           % fa #7
    15 21 26 17 19;...           % ff #8 
    20 21 22 23 24;...           % ge #9
    11 12 17 21 23;...           % gf #10  
    16 19 20 32 33;...           % jm #11
    4 5 6 7 10;...               % kk #12
    13 15 15 23 28;...           % lm #13
    13 14 15 16 26;...           % ma #14
    10 12 14 15 19;...            % md #15
    13 14 17 18 22; ...          % mg #16
    20 21 22 23 29;...           % mu #17
    12 14 15 16 17;...           % na #18
    13 17 19 22 23;...           % no #19
    8 9 10 11 12;...            % oa #20
    11 12 13 14 15;...          % rc #21
    14 16 18 19 21;...          % rt #22
    14 23 25 30 33;...          % sf #23
    18 20 30 32 34;...          % ss #24
    13 19 23 24 27];            % st #25      

% Input para identificar o direotiro
path1 = ['/Users/melissacelestino/Desktop/defesa_melissa/estudo1/dados_ave/output_vector/'];
% Para grupo controle (GC)
path2 = ['/Users/melissacelestino/Desktop/defesa_melissa/estudo1/dados_controle/output_vector/'];


    if grupo=='gcon'
        sub = sujeitos_gcon;
        trials = trial_gcon;
    else
        sub = sujeitos_ave;
        trials = trial_ave;
    end
    
      
    for s=1:size(sub)
        for t=1:size(trials,2)
            
            trial=[num2str(trials(s,t))];
            disp([char(sub(s)) '_' trial])

            if grupo=='gcon'
                
                %Carregando os arquivos
                coxa_d = load([path2 char(sub(s)) '_' num2str(trials(s,t)) 'd_seg.txt']);
                thigh_d(:,t,s)=coxa_d(:,1);
                thigh_d_st(:,t,s)=coxa_d(:,2);
                thigh_d_sw(:,t,s)=coxa_d(:,3);
  
                coxa_e = load([path2 char(sub(s)) '_' num2str(trials(s,t)) 'e_seg.txt']);
                thigh_e(:,t,s)=coxa_e(:,1);
                thigh_e_st(:,t,s)=coxa_e(:,2);
                thigh_e_sw(:,t,s)=coxa_e(:,3);
                
                perna_d = load([path2 char(sub(s)) '_' num2str(trials(s,t)) 'd_seg.txt']);
                shank_d(:,t,s)=perna_d(:,4);
                shank_d_st(:,t,s)=perna_d(:,5);
                shank_d_sw(:,t,s)=perna_d(:,6);
  
                perna_e = load([path2 char(sub(s)) '_' num2str(trials(s,t)) 'e_seg.txt']);
                shank_e(:,t,s)=perna_e(:,4);
                shank_e_st(:,t,s)=perna_e(:,5);
                shank_e_sw(:,t,s)=perna_e(:,6);
                
                pe_d = load([path2 char(sub(s)) '_' num2str(trials(s,t)) 'd_seg.txt']);
                foot_d(:,t,s)=pe_d(:,7);
                foot_d_st(:,t,s)=pe_d(:,8);
                foot_d_sw(:,t,s)=pe_d(:,9);
  
                pe_e = load([path2 char(sub(s)) '_' num2str(trials(s,t)) 'e_seg.txt']);
                foot_e(:,t,s)=pe_e(:,7);
                foot_e_st(:,t,s)=pe_e(:,8);
                foot_e_sw(:,t,s)=pe_e(:,9);
                
            else   
 
                %Carregando os arquivos
                coxa_p = load([path1 char(sub(s)) '_' num2str(trials(s,t)) 'p_seg.txt']);
                thigh_p(:,t,s)=coxa_p(:,1);
                thigh_p_st(:,t,s)=coxa_p(:,2);
                thigh_p_sw(:,t,s)=coxa_p(:,3);
  
                coxa_np = load([path1 char(sub(s)) '_' num2str(trials(s,t)) 'np_seg.txt']);
                thigh_np(:,t,s)=coxa_np(:,1);
                thigh_np_st(:,t,s)=coxa_np(:,2);
                thigh_np_sw(:,t,s)=coxa_np(:,3);
                
                perna_p = load([path1 char(sub(s)) '_' num2str(trials(s,t)) 'p_seg.txt']);
                shank_p(:,t,s)=perna_p(:,4);
                shank_p_st(:,t,s)=perna_p(:,5);
                shank_p_sw(:,t,s)=perna_p(:,6);
  
                perna_np = load([path1 char(sub(s)) '_' num2str(trials(s,t)) 'np_seg.txt']);
                shank_np(:,t,s)=perna_np(:,4);
                shank_np_st(:,t,s)=perna_np(:,5);
                shank_np_sw(:,t,s)=perna_np(:,6);
                
                pe_p = load([path1 char(sub(s)) '_' num2str(trials(s,t)) 'p_seg.txt']);
                foot_p(:,t,s)=pe_p(:,7);
                foot_p_st(:,t,s)=pe_p(:,8);
                foot_p_sw(:,t,s)=pe_p(:,9);
  
                pe_np = load([path1 char(sub(s)) '_' num2str(trials(s,t)) 'np_seg.txt']);
                foot_np(:,t,s)=pe_np(:,7);
                foot_np_st(:,t,s)=pe_np(:,8);
                foot_np_sw(:,t,s)=pe_np(:,9);
            end
        end
    end
     
            
%%%%%% VOLTANDO PARA MFILES %%%%%%%%%%%%%
cd ..
cd mfiles
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Representacao grafica de cada tentativa
% nota: ordem das cores, conforme as tentativas: 1(blue),2(green),3(red)
x = linspace(0,100,100);

% angulos articulares
% joint angles
for s = 1:size(sub)
    figure
    subplot(3,2,1)
    plot(x,thigh_d(:,:,s)),grid % = (todas as linhas, todas as tentativas, suj.1)
    ylabel 'Thigh'
    title 'Right/Paretic'
    subplot(3,2,2)
    plot(x,thigh_e(:,:,s)),grid
    title 'Left/Non-paretic'
    subplot(3,2,3)
    plot(x,shank_d(:,:,s)),grid
    ylabel 'Shank'
    subplot(3,2,4)
    plot(x,shank_e(:,:,s)),grid
    legend('1','2','3','4','5','Location','Best')
    subplot(3,2,5)
    plot(x,foot_d(:,:,s)),grid
    ylabel 'Foot'
    subplot(3,2,6)
    plot(x,foot_e(:,:,s)),grid
    pause
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
              % CALCULANDO A VARIABILIDADE DE CADA SUJEITO %
              % CALCULATING THE VARIABILITY OF EACH SUBJECT %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% COXA / PERNA %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


if grupo == 'gcon'
    
    %%%%% CICLO TODO
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(thigh_d(:,:,:));
    yd=diff(shank_d(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_ts=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_ts=mnphsang_ts + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_ts);
    for j = 1:r
        if mnphsang_ts(j,1) < 0
            mnphsang_ts(j,1) = mnphsang_ts(j,1) + 360;
    %        mnphsang_ts(j,1) = mnphsang_ts(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_ts=sqrt(2*(1-mnvmag))*(180/pi);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%% STANCE PHASE
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(thigh_d_st(:,:,:));
    yd=diff(shank_d_st(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_ts_st=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_ts_st=mnphsang_ts_st + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_ts_st);
    for j = 1:r
        if mnphsang_ts_st(j,1) < 0
            mnphsang_ts_st(j,1) = mnphsang_ts_st(j,1) + 360;
    %        mnphsang_ts_st(j,1) = mnphsang_ts_st(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_st=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_ts_st=sqrt(2*(1-mnvmag_st))*(180/pi);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%% SWING PHASE
    
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(thigh_d_sw(:,:,:));
    yd=diff(shank_d_sw(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_ts_sw=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_ts_sw=mnphsang_ts_sw + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_ts_sw);
    for j = 1:r
        if mnphsang_ts_sw(j,1) < 0
            mnphsang_ts_sw(j,1) = mnphsang_ts_sw(j,1) + 360;
    %        mnphsang_ts_sw(j,1) = mnphsang_ts_sw(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_sw=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_ts_sw=sqrt(2*(1-mnvmag_sw))*(180/pi);
    
else    

    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(thigh_p(:,:,:));
    yd=diff(shank_p(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_ts=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_ts=mnphsang_ts + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_ts);
    for j = 1:r
        if mnphsang_ts(j,1) < 0
            mnphsang_ts(j,1) = mnphsang_ts(j,1) + 360;
    %        mnphsang_ts(j,1) = mnphsang_ts(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_ts=sqrt(2*(1-mnvmag))*(180/pi);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%% STANCE PHASE
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(thigh_p_st(:,:,:));
    yd=diff(shank_p_st(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_ts_st=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_ts_st=mnphsang_ts_st + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_ts_st);
    for j = 1:r
        if mnphsang_ts_st(j,1) < 0
            mnphsang_ts_st(j,1) = mnphsang_ts_st(j,1) + 360;
    %        mnphsang_ts_st(j,1) = mnphsang_ts_st(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_st=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_ts_st=sqrt(2*(1-mnvmag_st))*(180/pi);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%% SWING PHASE
        % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(thigh_p_sw(:,:,:));
    yd=diff(shank_p_sw(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_ts_sw=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_ts_sw=mnphsang_ts_sw + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_ts_sw);
    for j = 1:r
        if mnphsang_ts_sw(j,1) < 0
            mnphsang_ts_sw(j,1) = mnphsang_ts_sw(j,1) + 360;
    %        mnphsang_ts_sw(j,1) = mnphsang_ts_sw(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_sw=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_ts_sw=sqrt(2*(1-mnvmag_sw))*(180/pi);
    
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% PERNA / PE %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if grupo == 'gcon'

    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(shank_d(:,:,:));
    yd=diff(foot_d(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_sf=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_sf=mnphsang_sf + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_sf);
    for j = 1:r
        if mnphsang_sf(j,1) < 0
            mnphsang_sf(j,1) = mnphsang_sf(j,1) + 360;
    %        mnphsang_sf(j,1) = mnphsang_sf(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_sf=sqrt(2*(1-mnvmag))*(180/pi);
    
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%% STANCE PHASE
    
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(shank_d_st(:,:,:));
    yd=diff(foot_d_st(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_sf_st=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_sf_st=mnphsang_sf_st + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_sf_st);
    for j = 1:r
        if mnphsang_sf_st(j,1) < 0
            mnphsang_sf_st(j,1) = mnphsang_sf_st(j,1) + 360;
    %        mnphsang_sf_st(j,1) = mnphsang_sf_st(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_st=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_sf_st=sqrt(2*(1-mnvmag_st))*(180/pi);
    
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%% SWING PHASE
    
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(shank_d_sw(:,:,:));
    yd=diff(foot_d_sw(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_sf_sw=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_sf_sw=mnphsang_sf_sw + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_sf_sw);
    for j = 1:r
        if mnphsang_sf_sw(j,1) < 0
            mnphsang_sf_sw(j,1) = mnphsang_sf_sw(j,1) + 360;
    %        mnphsang_sf_sw(j,1) = mnphsang_sf_sw(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_sw=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_sf_sw=sqrt(2*(1-mnvmag_sw))*(180/pi);
        
else    

    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(shank_p(:,:,:));
    yd=diff(foot_p(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_sf=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_sf=mnphsang_sf + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_sf);
    for j = 1:r
        if mnphsang_sf(j,1) < 0
            mnphsang_sf(j,1) = mnphsang_sf(j,1) + 360;
    %        mnphsang_sf(j,1) = mnphsang_sf(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_sf=sqrt(2*(1-mnvmag))*(180/pi);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%% STANCE PHASE
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(shank_p_st(:,:,:));
    yd=diff(foot_p_st(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_sf_st=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_sf_st=mnphsang_sf_st + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_sf_st);
    for j = 1:r
        if mnphsang_sf_st(j,1) < 0
            mnphsang_sf_st(j,1) = mnphsang_sf_st(j,1) + 360;
    %        mnphsang_sf_st(j,1) = mnphsang_sf_st(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_st=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_sf_st=sqrt(2*(1-mnvmag_st))*(180/pi);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%% SWING PHASE
    % find the difference between each point in time
    % this will leave you with one less point than the entry matrix
    xd=diff(shank_p_sw(:,:,:));
    yd=diff(foot_p_sw(:,:,:));

    % find the vector magnitude between each xd-yd pair
    % use ./ to do the operation on each pt instantly
    vmag=sqrt(xd.^2+yd.^2);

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


    mnphsang_sf_sw=atan(mnsinang./mncosang)*(180/pi);    % eqn 1 Chang et al. 2008 calc'd for the MEAN

    % Bats rules about less than mean x <0  
    coslogic= mncosang < 0;                 % if value is less than zero, make it 1
    coslogic=coslogic*180;                  % turns 1's from above into 180's
    mnphsang_sf_sw=mnphsang_sf_sw + coslogic;         % adds 180 to the mean phase angle


    [r,c]=size(mnphsang_sf_sw);
    for j = 1:r
        if mnphsang_sf_sw(j,1) < 0
            mnphsang_sf_sw(j,1) = mnphsang_sf_sw(j,1) + 360;
    %        mnphsang_sf_sw(j,1) = mnphsang_sf_sw(j,1) + 180;
        end
    end

    %find the mean vector magnitude (at each percent of stance), needed to get the stadard deviation.
    mnvmag_sw=sqrt(mncosang.^2+mnsinang.^2);
    %coordination variability is the standard deviation of the vector 
    %The standard deviation of the coupling angle provides a measure of variability.  sdvmag is
    %a transformation of the mean vector into a variance score in degree units 

    sdvmag_sf_sw=sqrt(2*(1-mnvmag_sw))*(180/pi);
    
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                 % CONCATENANDO AS COLUNAS DA VARIABILIDADE %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if grupo == 'gcon'
    
    mnphsang_ts_group=[mnphsang_ts(:,:,[1]) mnphsang_ts(:,:,[2]) mnphsang_ts(:,:,[3]) mnphsang_ts(:,:,[4]) ...
        mnphsang_ts(:,:,[5]) mnphsang_ts(:,:,[6]) mnphsang_ts(:,:,[7]) mnphsang_ts(:,:,[8]) mnphsang_ts(:,:,[9]) ...
        mnphsang_ts(:,:,[10]) mnphsang_ts(:,:,[11]) mnphsang_ts(:,:,[12]) mnphsang_ts(:,:,[13]) mnphsang_ts(:,:,[14]) ...
        mnphsang_ts(:,:,[15]) mnphsang_ts(:,:,[16]) mnphsang_ts(:,:,[17]) mnphsang_ts(:,:,[18])];
    mnphsang_sf_group=[mnphsang_sf(:,:,[1]) mnphsang_sf(:,:,[2]) mnphsang_sf(:,:,[3]) mnphsang_sf(:,:,[4]) ...
        mnphsang_sf(:,:,[5]) mnphsang_sf(:,:,[6]) mnphsang_sf(:,:,[7]) mnphsang_sf(:,:,[8]) mnphsang_sf(:,:,[9]) ...
        mnphsang_sf(:,:,[10]) mnphsang_sf(:,:,[11]) mnphsang_sf(:,:,[12]) mnphsang_sf(:,:,[13]) mnphsang_sf(:,:,[14]) ...
        mnphsang_sf(:,:,[15]) mnphsang_sf(:,:,[16]) mnphsang_sf(:,:,[17]) mnphsang_sf(:,:,[18])];  
    mnphsang_ts_st_group=[mnphsang_ts_st(:,:,[1]) mnphsang_ts_st(:,:,[2]) mnphsang_ts_st(:,:,[3]) mnphsang_ts_st(:,:,[4]) ...
        mnphsang_ts_st(:,:,[5]) mnphsang_ts_st(:,:,[6]) mnphsang_ts_st(:,:,[7]) mnphsang_ts_st(:,:,[8]) mnphsang_ts_st(:,:,[9]) ...
        mnphsang_ts_st(:,:,[10]) mnphsang_ts_st(:,:,[11]) mnphsang_ts_st(:,:,[12]) mnphsang_ts_st(:,:,[13]) mnphsang_ts_st(:,:,[14]) ...
        mnphsang_ts_st(:,:,[15]) mnphsang_ts_st(:,:,[16]) mnphsang_ts_st(:,:,[17]) mnphsang_ts_st(:,:,[18])];
    mnphsang_sf_st_group=[mnphsang_sf_st(:,:,[1]) mnphsang_sf_st(:,:,[2]) mnphsang_sf_st(:,:,[3]) mnphsang_sf_st(:,:,[4]) ...
        mnphsang_sf_st(:,:,[5]) mnphsang_sf_st(:,:,[6]) mnphsang_sf_st(:,:,[7]) mnphsang_sf_st(:,:,[8]) mnphsang_sf_st(:,:,[9]) ...
        mnphsang_sf_st(:,:,[10]) mnphsang_sf_st(:,:,[11]) mnphsang_sf_st(:,:,[12]) mnphsang_sf_st(:,:,[13]) mnphsang_sf_st(:,:,[14]) ...
        mnphsang_sf_st(:,:,[15]) mnphsang_sf_st(:,:,[16]) mnphsang_sf_st(:,:,[17]) mnphsang_sf_st(:,:,[18])];  
    mnphsang_ts_sw_group=[mnphsang_ts_sw(:,:,[1]) mnphsang_ts_sw(:,:,[2]) mnphsang_ts_sw(:,:,[3]) mnphsang_ts_sw(:,:,[4]) ...
        mnphsang_ts_sw(:,:,[5]) mnphsang_ts_sw(:,:,[6]) mnphsang_ts_sw(:,:,[7]) mnphsang_ts_sw(:,:,[8]) mnphsang_ts_sw(:,:,[9]) ...
        mnphsang_ts_sw(:,:,[10]) mnphsang_ts_sw(:,:,[11]) mnphsang_ts_sw(:,:,[12]) mnphsang_ts_sw(:,:,[13]) mnphsang_ts_sw(:,:,[14]) ...
        mnphsang_ts_sw(:,:,[15]) mnphsang_ts_sw(:,:,[16]) mnphsang_ts_sw(:,:,[17]) mnphsang_ts_sw(:,:,[18])];
    mnphsang_sf_sw_group=[mnphsang_sf_sw(:,:,[1]) mnphsang_sf_sw(:,:,[2]) mnphsang_sf_sw(:,:,[3]) mnphsang_sf_sw(:,:,[4]) ...
        mnphsang_sf_sw(:,:,[5]) mnphsang_sf_sw(:,:,[6]) mnphsang_sf_sw(:,:,[7]) mnphsang_sf_sw(:,:,[8]) mnphsang_sf_sw(:,:,[9]) ...
        mnphsang_sf_sw(:,:,[10]) mnphsang_sf_sw(:,:,[11]) mnphsang_sf_sw(:,:,[12]) mnphsang_sf_sw(:,:,[13]) mnphsang_sf_sw(:,:,[14]) ...
        mnphsang_sf_sw(:,:,[15]) mnphsang_sf_sw(:,:,[16]) mnphsang_sf_sw(:,:,[17]) mnphsang_sf_sw(:,:,[18])];  
    
    Mmnphsang_ts_group=mean(mnphsang_ts_group,2);
    Mmnphsang_sf_group=mean(mnphsang_sf_group,2);

    Mmnphsang_ts_st_group=mean(mnphsang_ts_st_group,2);
    Mmnphsang_sf_st_group=mean(mnphsang_sf_st_group,2);
    
    Mmnphsang_ts_sw_group=mean(mnphsang_ts_sw_group,2);
    Mmnphsang_sf_sw_group=mean(mnphsang_sf_sw_group,2);
    
    %%%%%

    sdvmag_ts_group=[sdvmag_ts(:,:,[1]) sdvmag_ts(:,:,[2]) sdvmag_ts(:,:,[3]) sdvmag_ts(:,:,[4]) ...
        sdvmag_ts(:,:,[5]) sdvmag_ts(:,:,[6]) sdvmag_ts(:,:,[7]) sdvmag_ts(:,:,[8]) sdvmag_ts(:,:,[9]) ...
        sdvmag_ts(:,:,[10]) sdvmag_ts(:,:,[11]) sdvmag_ts(:,:,[12]) sdvmag_ts(:,:,[13]) sdvmag_ts(:,:,[14]) ...
        sdvmag_ts(:,:,[15]) sdvmag_ts(:,:,[16]) sdvmag_ts(:,:,[17]) sdvmag_ts(:,:,[18])];
    sdvmag_sf_group=[sdvmag_sf(:,:,[1]) sdvmag_sf(:,:,[2]) sdvmag_sf(:,:,[3]) sdvmag_sf(:,:,[4]) ...
        sdvmag_sf(:,:,[5]) sdvmag_sf(:,:,[6]) sdvmag_sf(:,:,[7]) sdvmag_sf(:,:,[8]) sdvmag_sf(:,:,[9]) ...
        sdvmag_sf(:,:,[10]) sdvmag_sf(:,:,[11]) sdvmag_sf(:,:,[12]) sdvmag_sf(:,:,[13]) sdvmag_sf(:,:,[14]) ...
        sdvmag_sf(:,:,[15]) sdvmag_sf(:,:,[16]) sdvmag_sf(:,:,[17]) sdvmag_sf(:,:,[18])];  

    sdvmag_ts_st_group=[sdvmag_ts_st(:,:,[1]) sdvmag_ts_st(:,:,[2]) sdvmag_ts_st(:,:,[3]) sdvmag_ts_st(:,:,[4]) ...
        sdvmag_ts_st(:,:,[5]) sdvmag_ts_st(:,:,[6]) sdvmag_ts_st(:,:,[7]) sdvmag_ts_st(:,:,[8]) sdvmag_ts_st(:,:,[9]) ...
        sdvmag_ts_st(:,:,[10]) sdvmag_ts_st(:,:,[11]) sdvmag_ts_st(:,:,[12]) sdvmag_ts_st(:,:,[13]) sdvmag_ts_st(:,:,[14]) ...
        sdvmag_ts_st(:,:,[15]) sdvmag_ts_st(:,:,[16]) sdvmag_ts_st(:,:,[17]) sdvmag_ts_st(:,:,[18])];
    sdvmag_sf_st_group=[sdvmag_sf_st(:,:,[1]) sdvmag_sf_st(:,:,[2]) sdvmag_sf_st(:,:,[3]) sdvmag_sf_st(:,:,[4]) ...
        sdvmag_sf_st(:,:,[5]) sdvmag_sf_st(:,:,[6]) sdvmag_sf_st(:,:,[7]) sdvmag_sf_st(:,:,[8]) sdvmag_sf_st(:,:,[9]) ...
        sdvmag_sf_st(:,:,[10]) sdvmag_sf_st(:,:,[11]) sdvmag_sf_st(:,:,[12]) sdvmag_sf_st(:,:,[13]) sdvmag_sf_st(:,:,[14]) ...
        sdvmag_sf_st(:,:,[15]) sdvmag_sf_st(:,:,[16]) sdvmag_sf_st(:,:,[17]) sdvmag_sf_st(:,:,[18])]; 
    
    sdvmag_ts_sw_group=[sdvmag_ts_sw(:,:,[1]) sdvmag_ts_sw(:,:,[2]) sdvmag_ts_sw(:,:,[3]) sdvmag_ts_sw(:,:,[4]) ...
        sdvmag_ts_sw(:,:,[5]) sdvmag_ts_sw(:,:,[6]) sdvmag_ts_sw(:,:,[7]) sdvmag_ts_sw(:,:,[8]) sdvmag_ts_sw(:,:,[9]) ...
        sdvmag_ts_sw(:,:,[10]) sdvmag_ts_sw(:,:,[11]) sdvmag_ts_sw(:,:,[12]) sdvmag_ts_sw(:,:,[13]) sdvmag_ts_sw(:,:,[14]) ...
        sdvmag_ts_sw(:,:,[15]) sdvmag_ts_sw(:,:,[16]) sdvmag_ts_sw(:,:,[17]) sdvmag_ts_sw(:,:,[18])];
    sdvmag_sf_sw_group=[sdvmag_sf_sw(:,:,[1]) sdvmag_sf_sw(:,:,[2]) sdvmag_sf_sw(:,:,[3]) sdvmag_sf_sw(:,:,[4]) ...
        sdvmag_sf_sw(:,:,[5]) sdvmag_sf_sw(:,:,[6]) sdvmag_sf_sw(:,:,[7]) sdvmag_sf_sw(:,:,[8]) sdvmag_sf_sw(:,:,[9]) ...
        sdvmag_sf_sw(:,:,[10]) sdvmag_sf_sw(:,:,[11]) sdvmag_sf_sw(:,:,[12]) sdvmag_sf_sw(:,:,[13]) sdvmag_sf_sw(:,:,[14]) ...
        sdvmag_sf_sw(:,:,[15]) sdvmag_sf_sw(:,:,[16]) sdvmag_sf_sw(:,:,[17]) sdvmag_sf_sw(:,:,[18])];     
    
    msdvmag_ts_group=mean(sdvmag_ts_group,2);
    msdvmag_sf_group=mean(sdvmag_sf_group,2);
    
    msdvmag_ts_st_group=mean(sdvmag_ts_st_group,2);
    msdvmag_sf_st_group=mean(sdvmag_sf_st_group,2);
    
    msdvmag_ts_sw_group=mean(sdvmag_ts_sw_group,2);
    msdvmag_sf_sw_group=mean(sdvmag_sf_sw_group,2);
    
else
    
    mnphsang_ts_group=[mnphsang_ts(:,:,[1]) mnphsang_ts(:,:,[2]) mnphsang_ts(:,:,[3]) mnphsang_ts(:,:,[4]) ...
        mnphsang_ts(:,:,[5]) mnphsang_ts(:,:,[6]) mnphsang_ts(:,:,[7]) mnphsang_ts(:,:,[8]) mnphsang_ts(:,:,[9]) ...
        mnphsang_ts(:,:,[10]) mnphsang_ts(:,:,[11]) mnphsang_ts(:,:,[12]) mnphsang_ts(:,:,[13]) mnphsang_ts(:,:,[14]) ...
        mnphsang_ts(:,:,[15]) mnphsang_ts(:,:,[16]) mnphsang_ts(:,:,[17]) mnphsang_ts(:,:,[18]) mnphsang_ts(:,:,[19]) ...
        mnphsang_ts(:,:,[20]) mnphsang_ts(:,:,[21]) mnphsang_ts(:,:,[22]) mnphsang_ts(:,:,[23]) mnphsang_ts(:,:,[24]) ...
        mnphsang_ts(:,:,[25])];
    mnphsang_sf_group=[mnphsang_sf(:,:,[1]) mnphsang_sf(:,:,[2]) mnphsang_sf(:,:,[3]) mnphsang_sf(:,:,[4]) ...
        mnphsang_sf(:,:,[5]) mnphsang_sf(:,:,[6]) mnphsang_sf(:,:,[7]) mnphsang_sf(:,:,[8]) mnphsang_sf(:,:,[9]) ...
        mnphsang_sf(:,:,[10]) mnphsang_sf(:,:,[11]) mnphsang_sf(:,:,[12]) mnphsang_sf(:,:,[13]) mnphsang_sf(:,:,[14]) ...
        mnphsang_sf(:,:,[15]) mnphsang_sf(:,:,[16]) mnphsang_sf(:,:,[17]) mnphsang_sf(:,:,[18]) mnphsang_sf(:,:,[19]) ...
        mnphsang_sf(:,:,[20]) mnphsang_sf(:,:,[21]) mnphsang_sf(:,:,[22]) mnphsang_sf(:,:,[23]) mnphsang_sf(:,:,[24]) ...
        mnphsang_sf(:,:,[25])];  
    
    
    mnphsang_ts_st_group=[mnphsang_ts_st(:,:,[1]) mnphsang_ts_st(:,:,[2]) mnphsang_ts_st(:,:,[3]) mnphsang_ts_st(:,:,[4]) ...
        mnphsang_ts_st(:,:,[5]) mnphsang_ts_st(:,:,[6]) mnphsang_ts_st(:,:,[7]) mnphsang_ts_st(:,:,[8]) mnphsang_ts_st(:,:,[9]) ...
        mnphsang_ts_st(:,:,[10]) mnphsang_ts_st(:,:,[11]) mnphsang_ts_st(:,:,[12]) mnphsang_ts_st(:,:,[13]) mnphsang_ts_st(:,:,[14]) ...
        mnphsang_ts_st(:,:,[15]) mnphsang_ts_st(:,:,[16]) mnphsang_ts_st(:,:,[17]) mnphsang_ts_st(:,:,[18]) mnphsang_ts_st(:,:,[19]) ...
        mnphsang_ts_st(:,:,[20]) mnphsang_ts_st(:,:,[21]) mnphsang_ts_st(:,:,[22]) mnphsang_ts_st(:,:,[23]) mnphsang_ts_st(:,:,[24]) ...
        mnphsang_ts_st(:,:,[25])];
    mnphsang_sf_st_group=[mnphsang_sf_st(:,:,[1]) mnphsang_sf_st(:,:,[2]) mnphsang_sf_st(:,:,[3]) mnphsang_sf_st(:,:,[4]) ...
        mnphsang_sf_st(:,:,[5]) mnphsang_sf_st(:,:,[6]) mnphsang_sf_st(:,:,[7]) mnphsang_sf_st(:,:,[8]) mnphsang_sf_st(:,:,[9]) ...
        mnphsang_sf_st(:,:,[10]) mnphsang_sf_st(:,:,[11]) mnphsang_sf_st(:,:,[12]) mnphsang_sf_st(:,:,[13]) mnphsang_sf_st(:,:,[14]) ...
        mnphsang_sf_st(:,:,[15]) mnphsang_sf_st(:,:,[16]) mnphsang_sf_st(:,:,[17]) mnphsang_sf_st(:,:,[18]) mnphsang_sf_st(:,:,[19]) ...
        mnphsang_sf_st(:,:,[20]) mnphsang_sf_st(:,:,[21]) mnphsang_sf_st(:,:,[22]) mnphsang_sf_st(:,:,[23]) mnphsang_sf_st(:,:,[24]) ...
        mnphsang_sf_st(:,:,[25])];
    
    
    mnphsang_ts_sw_group=[mnphsang_ts_sw(:,:,[1]) mnphsang_ts_sw(:,:,[2]) mnphsang_ts_sw(:,:,[3]) mnphsang_ts_sw(:,:,[4]) ...
        mnphsang_ts_sw(:,:,[5]) mnphsang_ts_sw(:,:,[6]) mnphsang_ts_sw(:,:,[7]) mnphsang_ts_sw(:,:,[8]) mnphsang_ts_sw(:,:,[9]) ...
        mnphsang_ts_sw(:,:,[10]) mnphsang_ts_sw(:,:,[11]) mnphsang_ts_sw(:,:,[12]) mnphsang_ts_sw(:,:,[13]) mnphsang_ts_sw(:,:,[14]) ...
        mnphsang_ts_sw(:,:,[15]) mnphsang_ts_sw(:,:,[16]) mnphsang_ts_sw(:,:,[17]) mnphsang_ts_sw(:,:,[18]) mnphsang_ts_sw(:,:,[19]) ...
        mnphsang_ts_sw(:,:,[20]) mnphsang_ts_sw(:,:,[21]) mnphsang_ts_sw(:,:,[22]) mnphsang_ts_sw(:,:,[23]) mnphsang_ts_sw(:,:,[24]) ...
        mnphsang_ts_sw(:,:,[25])];
    mnphsang_sf_sw_group=[mnphsang_sf_sw(:,:,[1]) mnphsang_sf_sw(:,:,[2]) mnphsang_sf_sw(:,:,[3]) mnphsang_sf_sw(:,:,[4]) ...
        mnphsang_sf_sw(:,:,[5]) mnphsang_sf_sw(:,:,[6]) mnphsang_sf_sw(:,:,[7]) mnphsang_sf_sw(:,:,[8]) mnphsang_sf_sw(:,:,[9]) ...
        mnphsang_sf_sw(:,:,[10]) mnphsang_sf_sw(:,:,[11]) mnphsang_sf_sw(:,:,[12]) mnphsang_sf_sw(:,:,[13]) mnphsang_sf_sw(:,:,[14]) ...
        mnphsang_sf_sw(:,:,[15]) mnphsang_sf_sw(:,:,[16]) mnphsang_sf_sw(:,:,[17]) mnphsang_sf_sw(:,:,[18]) mnphsang_sf_sw(:,:,[19]) ...
        mnphsang_sf_sw(:,:,[20]) mnphsang_sf_sw(:,:,[21]) mnphsang_sf_sw(:,:,[22]) mnphsang_sf_sw(:,:,[23]) mnphsang_sf_sw(:,:,[24]) ...
        mnphsang_sf_sw(:,:,[25])];  

    
    Mmnphsang_ts_group=mean(mnphsang_ts_group,2);
    Mmnphsang_sf_group=mean(mnphsang_sf_group,2);

    Mmnphsang_ts_st_group=mean(mnphsang_ts_st_group,2);
    Mmnphsang_sf_st_group=mean(mnphsang_sf_st_group,2);
    
    Mmnphsang_ts_sw_group=mean(mnphsang_ts_sw_group,2);
    Mmnphsang_sf_sw_group=mean(mnphsang_sf_sw_group,2);
    
    %%%%%

    sdvmag_ts_group=[sdvmag_ts(:,:,[1]) sdvmag_ts(:,:,[2]) sdvmag_ts(:,:,[3]) sdvmag_ts(:,:,[4]) ...
        sdvmag_ts(:,:,[5]) sdvmag_ts(:,:,[6]) sdvmag_ts(:,:,[7]) sdvmag_ts(:,:,[8]) sdvmag_ts(:,:,[9]) ...
        sdvmag_ts(:,:,[10]) sdvmag_ts(:,:,[11]) sdvmag_ts(:,:,[12]) sdvmag_ts(:,:,[13]) sdvmag_ts(:,:,[14]) ...
        sdvmag_ts(:,:,[15]) sdvmag_ts(:,:,[16]) sdvmag_ts(:,:,[17]) sdvmag_ts(:,:,[18]) sdvmag_ts(:,:,[19]) ...
        sdvmag_ts(:,:,[20]) sdvmag_ts(:,:,[21]) sdvmag_ts(:,:,[22]) sdvmag_ts(:,:,[23]) sdvmag_ts(:,:,[24]) ...
        sdvmag_ts(:,:,[25])];
    sdvmag_sf_group=[sdvmag_sf(:,:,[1]) sdvmag_sf(:,:,[2]) sdvmag_sf(:,:,[3]) sdvmag_sf(:,:,[4]) ...
        sdvmag_sf(:,:,[5]) sdvmag_sf(:,:,[6]) sdvmag_sf(:,:,[7]) sdvmag_sf(:,:,[8]) sdvmag_sf(:,:,[9]) ...
        sdvmag_sf(:,:,[10]) sdvmag_sf(:,:,[11]) sdvmag_sf(:,:,[12]) sdvmag_sf(:,:,[13]) sdvmag_sf(:,:,[14]) ...
        sdvmag_sf(:,:,[15]) sdvmag_sf(:,:,[16]) sdvmag_sf(:,:,[17]) sdvmag_sf(:,:,[18]) sdvmag_sf(:,:,[19]) ...
        sdvmag_sf(:,:,[20]) sdvmag_sf(:,:,[21]) sdvmag_sf(:,:,[22]) sdvmag_sf(:,:,[23]) sdvmag_sf(:,:,[24]) ...
        sdvmag_sf(:,:,[25])];  
    
    sdvmag_ts_st_group=[sdvmag_ts_st(:,:,[1]) sdvmag_ts_st(:,:,[2]) sdvmag_ts_st(:,:,[3]) sdvmag_ts_st(:,:,[4]) ...
        sdvmag_ts_st(:,:,[5]) sdvmag_ts_st(:,:,[6]) sdvmag_ts_st(:,:,[7]) sdvmag_ts_st(:,:,[8]) sdvmag_ts_st(:,:,[9]) ...
        sdvmag_ts_st(:,:,[10]) sdvmag_ts_st(:,:,[11]) sdvmag_ts_st(:,:,[12]) sdvmag_ts_st(:,:,[13]) sdvmag_ts_st(:,:,[14]) ...
        sdvmag_ts_st(:,:,[15]) sdvmag_ts_st(:,:,[16]) sdvmag_ts_st(:,:,[17]) sdvmag_ts_st(:,:,[18]) sdvmag_ts_st(:,:,[19]) ...
        sdvmag_ts_st(:,:,[20]) sdvmag_ts_st(:,:,[21]) sdvmag_ts_st(:,:,[22]) sdvmag_ts_st(:,:,[23]) sdvmag_ts_st(:,:,[24]) ...
        sdvmag_ts_st(:,:,[25])];
    sdvmag_sf_st_group=[sdvmag_sf_st(:,:,[1]) sdvmag_sf_st(:,:,[2]) sdvmag_sf_st(:,:,[3]) sdvmag_sf_st(:,:,[4]) ...
        sdvmag_sf_st(:,:,[5]) sdvmag_sf_st(:,:,[6]) sdvmag_sf_st(:,:,[7]) sdvmag_sf_st(:,:,[8]) sdvmag_sf_st(:,:,[9]) ...
        sdvmag_sf_st(:,:,[10]) sdvmag_sf_st(:,:,[11]) sdvmag_sf_st(:,:,[12]) sdvmag_sf_st(:,:,[13]) sdvmag_sf_st(:,:,[14]) ...
        sdvmag_sf_st(:,:,[15]) sdvmag_sf_st(:,:,[16]) sdvmag_sf_st(:,:,[17]) sdvmag_sf_st(:,:,[18]) sdvmag_sf_st(:,:,[19]) ...
        sdvmag_sf_st(:,:,[20]) sdvmag_sf_st(:,:,[21]) sdvmag_sf_st(:,:,[22]) sdvmag_sf_st(:,:,[23]) sdvmag_sf_st(:,:,[24]) ...
        sdvmag_sf_st(:,:,[25])];  

    sdvmag_ts_sw_group=[sdvmag_ts_sw(:,:,[1]) sdvmag_ts_sw(:,:,[2]) sdvmag_ts_sw(:,:,[3]) sdvmag_ts_sw(:,:,[4]) ...
        sdvmag_ts_sw(:,:,[5]) sdvmag_ts_sw(:,:,[6]) sdvmag_ts_sw(:,:,[7]) sdvmag_ts_sw(:,:,[8]) sdvmag_ts_sw(:,:,[9]) ...
        sdvmag_ts_sw(:,:,[10]) sdvmag_ts_sw(:,:,[11]) sdvmag_ts_sw(:,:,[12]) sdvmag_ts_sw(:,:,[13]) sdvmag_ts_sw(:,:,[14]) ...
        sdvmag_ts_sw(:,:,[15]) sdvmag_ts_sw(:,:,[16]) sdvmag_ts_sw(:,:,[17]) sdvmag_ts_sw(:,:,[18]) sdvmag_ts_sw(:,:,[19]) ...
        sdvmag_ts_sw(:,:,[20]) sdvmag_ts_sw(:,:,[21]) sdvmag_ts_sw(:,:,[22]) sdvmag_ts_sw(:,:,[23]) sdvmag_ts_sw(:,:,[24]) ...
        sdvmag_ts_sw(:,:,[25])];
    sdvmag_sf_sw_group=[sdvmag_sf_sw(:,:,[1]) sdvmag_sf_sw(:,:,[2]) sdvmag_sf_sw(:,:,[3]) sdvmag_sf_sw(:,:,[4]) ...
        sdvmag_sf_sw(:,:,[5]) sdvmag_sf_sw(:,:,[6]) sdvmag_sf_sw(:,:,[7]) sdvmag_sf_sw(:,:,[8]) sdvmag_sf_sw(:,:,[9]) ...
        sdvmag_sf_sw(:,:,[10]) sdvmag_sf_sw(:,:,[11]) sdvmag_sf_sw(:,:,[12]) sdvmag_sf_sw(:,:,[13]) sdvmag_sf_sw(:,:,[14]) ...
        sdvmag_sf_sw(:,:,[15]) sdvmag_sf_sw(:,:,[16]) sdvmag_sf_sw(:,:,[17]) sdvmag_sf_sw(:,:,[18]) sdvmag_sf_sw(:,:,[19]) ...
        sdvmag_sf_sw(:,:,[20]) sdvmag_sf_sw(:,:,[21]) sdvmag_sf_sw(:,:,[22]) sdvmag_sf_sw(:,:,[23]) sdvmag_sf_sw(:,:,[24]) ...
        sdvmag_sf_sw(:,:,[25])]; 
    
    
    msdvmag_ts_group=mean(sdvmag_ts_group,2);
    msdvmag_sf_group=mean(sdvmag_sf_group,2);
    
    msdvmag_ts_st_group=mean(sdvmag_ts_st_group,2);
    msdvmag_sf_st_group=mean(sdvmag_sf_st_group,2);
    
    msdvmag_ts_sw_group=mean(sdvmag_ts_sw_group,2);
    msdvmag_sf_sw_group=mean(sdvmag_sf_sw_group,2);
    
end

% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% FIGURA VARIABILIDADE
x1=linspace(1,99,99);
figure
subplot(2,2,1)
plot(x1,sdvmag_ts_group),grid 
% lgd=legend('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25');
% title(lgd,'Subject')
ylabel ('Degree (°)')
title ('Variability - TS')
subplot(2,2,2)
plot(x1,sdvmag_sf_group),grid
title ('Variability - SF')
subplot(2,2,3)
plot(x1,msdvmag_ts_group),grid
legend('Average')
ylabel ('Degree (°)')
subplot(2,2,4)
plot(x1,msdvmag_sf_group),grid

% FIGURA VARIABILIDADE - STANCE
x1=linspace(1,99,99);
figure
subplot(2,2,1)
plot(x1,sdvmag_ts_st_group),grid 
% lgd=legend('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25');
% title(lgd,'Subject')
ylabel ('Degree (°)')
title ('Variability - TS (Stance period)')
subplot(2,2,2)
plot(x1,sdvmag_sf_st_group),grid
title ('Variability - SF (Stance period)')
subplot(2,2,3)
plot(x1,msdvmag_ts_st_group),grid
legend('Average')
ylabel ('Degree (°)')
subplot(2,2,4)
plot(x1,msdvmag_sf_st_group),grid
    
% FIGURA VARIABILIDADE - STANCE
x1=linspace(1,99,99);
figure
subplot(2,2,1)
plot(x1,sdvmag_ts_st_group),grid 
% lgd=legend('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25');
% title(lgd,'Subject')
ylabel ('Degree (°)')
title ('Variability - TS (Swing period)')
subplot(2,2,2)
plot(x1,sdvmag_sf_st_group),grid
title ('Variability - SF (Swing period)')
subplot(2,2,3)
plot(x1,msdvmag_ts_st_group),grid
legend('Average')
ylabel ('Degree (°)')
subplot(2,2,4)
plot(x1,msdvmag_sf_st_group),grid

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
       % SALVANDO OS DADOS %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
path3=['/Users/melissacelestino/Desktop/defesa_melissa/estudo1/dados_controle/output_variability/'];

path4=['/Users/melissacelestino/Desktop/defesa_melissa/estudo1/dados_ave/output_variability/'];

if grupo == 'gcon'
    
    lado=input('Qual lado analisado (ex: d-direito e-esquerdo): ', 's');
    
    if lado =='d'
        
        save([path3,'mnphsang_ts_d.txt'], 'mnphsang_ts_group', '-ascii', '-tabs');
        save([path3,'mnphsang_sf_d.txt'], 'mnphsang_sf_group', '-ascii', '-tabs');
        save([path3,'mnphsang_ts_st_d.txt'], 'mnphsang_ts_st_group', '-ascii', '-tabs');
        save([path3,'mnphsang_sf_st_d.txt'], 'mnphsang_sf_st_group', '-ascii', '-tabs');
        save([path3,'mnphsang_ts_sw_d.txt'], 'mnphsang_ts_sw_group', '-ascii', '-tabs');
        save([path3,'mnphsang_sf_sw_d.txt'], 'mnphsang_sf_sw_group', '-ascii', '-tabs');

        save([path3,'variability_ts_d.txt'], 'sdvmag_ts_group', '-ascii', '-tabs');
        save([path3,'variability_sf_d.txt'], 'sdvmag_sf_group', '-ascii', '-tabs');
        save([path3,'variability_ts_st_d.txt'], 'sdvmag_ts_st_group', '-ascii', '-tabs');
        save([path3,'variability_sf_st_d.txt'], 'sdvmag_sf_st_group', '-ascii', '-tabs');
        save([path3,'variability_ts_sw_d.txt'], 'sdvmag_ts_sw_group', '-ascii', '-tabs');
        save([path3,'variability_sf_sw_d.txt'], 'sdvmag_sf_sw_group', '-ascii', '-tabs');
    else 
        save([path3,'mnphsang_ts_e.txt'], 'mnphsang_ts_group', '-ascii', '-tabs');
        save([path3,'mnphsang_sf_e.txt'], 'mnphsang_sf_group', '-ascii', '-tabs');
        save([path3,'mnphsang_ts_st_e.txt'], 'mnphsang_ts_st_group', '-ascii', '-tabs');
        save([path3,'mnphsang_sf_st_e.txt'], 'mnphsang_sf_st_group', '-ascii', '-tabs');
        save([path3,'mnphsang_ts_sw_e.txt'], 'mnphsang_ts_sw_group', '-ascii', '-tabs');
        save([path3,'mnphsang_sf_sw_e.txt'], 'mnphsang_sf_sw_group', '-ascii', '-tabs');

        save([path3,'variability_ts_e.txt'], 'sdvmag_ts_group', '-ascii', '-tabs');
        save([path3,'variability_sf_e.txt'], 'sdvmag_sf_group', '-ascii', '-tabs');
        save([path3,'variability_ts_st_e.txt'], 'sdvmag_ts_st_group', '-ascii', '-tabs');
        save([path3,'variability_sf_st_e.txt'], 'sdvmag_sf_st_group', '-ascii', '-tabs');
        save([path3,'variability_ts_sw_e.txt'], 'sdvmag_ts_sw_group', '-ascii', '-tabs');
        save([path3,'variability_sf_sw_e.txt'], 'sdvmag_sf_sw_group', '-ascii', '-tabs');
        
    end
    
else
    
    paretico=input('Qual lado do paciente foi analisado: (ex: p-paretico np-nao paretico): ', 's');
    
    if paretico =='p'
        
        save([path4,'mnphsang_ts_p.txt'], 'mnphsang_ts_group', '-ascii', '-tabs');
        save([path4,'mnphsang_sf_p.txt'], 'mnphsang_sf_group', '-ascii', '-tabs');
        save([path4,'mnphsang_ts_st_p.txt'], 'mnphsang_ts_st_group', '-ascii', '-tabs');
        save([path4,'mnphsang_sf_st_p.txt'], 'mnphsang_sf_st_group', '-ascii', '-tabs');
        save([path4,'mnphsang_ts_sw_p.txt'], 'mnphsang_ts_sw_group', '-ascii', '-tabs');
        save([path4,'mnphsang_sf_sw_p.txt'], 'mnphsang_sf_sw_group', '-ascii', '-tabs');

        save([path4,'variability_ts_p.txt'], 'sdvmag_ts_group', '-ascii', '-tabs');
        save([path4,'variability_sf_p.txt'], 'sdvmag_sf_group', '-ascii', '-tabs');
        save([path4,'variability_ts_st_p.txt'], 'sdvmag_ts_st_group', '-ascii', '-tabs');
        save([path4,'variability_sf_st_p.txt'], 'sdvmag_sf_st_group', '-ascii', '-tabs');
        save([path4,'variability_ts_sw_p.txt'], 'sdvmag_ts_sw_group', '-ascii', '-tabs');
        save([path4,'variability_sf_sw_p.txt'], 'sdvmag_sf_sw_group', '-ascii', '-tabs');
    else       
        save([path4,'mnphsang_ts_np.txt'], 'mnphsang_ts_group', '-ascii', '-tabs');
        save([path4,'mnphsang_sf_np.txt'], 'mnphsang_sf_group', '-ascii', '-tabs');
        save([path4,'mnphsang_ts_st_np.txt'], 'mnphsang_ts_st_group', '-ascii', '-tabs');
        save([path4,'mnphsang_sf_st_np.txt'], 'mnphsang_sf_st_group', '-ascii', '-tabs');
        save([path4,'mnphsang_ts_sw_np.txt'], 'mnphsang_ts_sw_group', '-ascii', '-tabs');
        save([path4,'mnphsang_sf_sw_np.txt'], 'mnphsang_sf_sw_group', '-ascii', '-tabs');

        save([path4,'variability_ts_np.txt'], 'sdvmag_ts_group', '-ascii', '-tabs');
        save([path4,'variability_sf_np.txt'], 'sdvmag_sf_group', '-ascii', '-tabs');
        save([path4,'variability_ts_st_np.txt'], 'sdvmag_ts_st_group', '-ascii', '-tabs');
        save([path4,'variability_sf_st_np.txt'], 'sdvmag_sf_st_group', '-ascii', '-tabs');
        save([path4,'variability_ts_sw_np.txt'], 'sdvmag_ts_sw_group', '-ascii', '-tabs');
        save([path4,'variability_sf_sw_np.txt'], 'sdvmag_sf_sw_group', '-ascii', '-tabs');
    end
end





