% vector_coding.m
% Rotina criada para o calculo do vector coding
% 31/01/2017
% J.A. Barela


%%%%%% PROFESSOR RICHARD, FOLLOW SOME INFORMATIONS TO HELP %%%%%%%%
%%%% THE 'AA' SUBJECT IT'S ONE TRIAL FOR AN NORMAL SUBJECT, 
%%%% AND THE 'AO' IT'S AN STROKE PATIENT (WHICH THE PARETIC SIDE IT'S THE LEFT)%%%%

%%%% ALL TRIALS REPRESENT ONE GAIT CYCLE; EACH FILE WITH THE END 'D' AND
%%%% 'E, MEANS THE SIDES 'RIGHT' FOR D, AND 'LEFT' FOR E %%%%%%

%%%% IN ALL INPUTS YOU CAN INFORM THE SUBJECT INITIAL, THE NUMBER OF TRIAL,
%%%% AND THE NUMBERS OF TOE OFF. FOR THE LAST ONE, FOLLOW THE INFORMATIONS:

%%%%% FOR 'AO' SUBJECT, THE TOE-OFF NUMBERS ARE:
%%%%% RIGHT SIDE (D): trial14: 108; trial15: 97; trial16: 104;
%%%%% LEFT SIDE (E): trial14: 97; trial15: 92; trial16: 106;

%%%%% FOR 'AA' SUBJECT, THE TOE-OFF NUMBERS ARE:
%%%%% RIGHT SIDE (D): trial11: 61; 
%%%%% LEFT SIDE (E): trial11: 62; 

%%%%%%% PLEASE, REMEBER TO CHANGE THE DIRECTORY PART IN LINE 40, 41 TO
%%%%%%% FOLLOW THE FILES. 

%%% ANY DOUBT, PLEASE LET ME KNOW. MELISSA.

close all 
continua = 's';
% Subject informations
% grupo=input('Group (e.g.: stroke, control): ', 's');
iniciais=input('ID subject (e.g.: ao): ', 's');
    
    tent=input('Number of trial (e.g.: 14): ','s') ;
    lado=input('Side to analysis (e.g.: d ): ', 's');
    ITO=input('Instant which happen the toe-off event (e.g.: 107): ');
    
    %%%%%%%% ACCESS TO DIRECTORY %%%%%%%%%%%%% 
    %%%%%%%% Richard, please suit to your directory 
        cd ..
        cd dados_ave
        cd output_matlab
        
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
    % CONCATENATING AND LOADING THE FILES 
    dados=[iniciais, '_', tent, '_', lado, '.txt' ];

    % LOAD THE FILE 
    angulos=dlmread(dados);

    %%%%%% RETURN TO MFILES %%%%%%%%%%%%%
    cd ..
    cd ..
    cd mfiles
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % DEFINED THE SEGMENT COLUMNS ACCORDING WITH SIDE 
    %%% translate to help: side = lado; right = direito; left = esquerdo
    %%% coxa = thigh; perna = shank; pe = foot.
        if lado == 'd'
            coxa=angulos(:,36);
            perna=angulos(:,39);
            pe=angulos(:,42);
        else 
            coxa=angulos(:,27);
            perna=angulos(:,30);
            pe=angulos(:,33);
        end
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%% INITIATION OF VECTOR CODING TEC %%%%%%%%%

    % find the difference between all serie temporal points
    % this will decrease one value in the end of tempral serie
    coxa_diff=diff(coxa); perna_diff=diff(perna); pe_diff=diff(pe);

    % fide the magnitude of vector for each couple  xd-yd - THIGH/SHANK
    % using ./ to do the operation in each point
    coxa_perna_vmag=sqrt(coxa_diff.^2+perna_diff.^2); 
    perna_pe_vmag=sqrt(perna_diff.^2+pe_diff.^2); 
    
    % sine and cosine to each couple xd yd
    cosang_coxa=coxa_diff./coxa_perna_vmag; 
    sinang_perna=perna_diff./coxa_perna_vmag; 

    cosang_perna=perna_diff./perna_pe_vmag; 
    sinang_pe=pe_diff./perna_pe_vmag;
    
    % fide the couple angle for all 99 points
    phsangle_coxa_perna=atan2(sinang_perna, cosang_coxa)*(180/pi);    % eqn 1 Chang et al. 2008
    phsangle_perna_pe=atan2(sinang_pe, cosang_perna)*(180/pi); 
    
    % separate the gait cyle in stance and swing phase
    % Periodo de apoio (stance)
    phsangle_coxa_perna_st=phsangle_coxa_perna(1:ITO); 
    phsangle_perna_pe_st=phsangle_perna_pe(1:ITO); 
    
    % Periodo de balanco (swing)
    phsangle_coxa_perna_sw=phsangle_coxa_perna(ITO:end); % lado D
    phsangle_perna_pe_sw=phsangle_perna_pe(ITO:end);% lado D
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % ploting the figures - FIG 1
    figure
    subplot(3,1,1)
    plot(coxa) 
    hold on; plot([ITO ITO],[min(coxa) max(coxa)],'r')
    ylabel('thigh °')
    title([iniciais,tent,' - Lado: ',lado,'  Toe-off: ',num2str(ITO)])
    grid on
    
    subplot(3,1,2)
    plot(perna)
    hold on; plot([ITO ITO],[min(perna) max(perna)],'r')
    ylabel('shank °')
    grid on
    
    subplot(3,1,3)
    plot(pe)
    hold on; plot([ITO ITO],[min(pe) max(pe)],'r')
    ylabel('foot °')
    grid on
    
    % ploting the figures - FIG 2
    figure
    subplot(2,1,1)
    plot(phsangle_coxa_perna)
    hold on; plot([ITO ITO],[min(phsangle_coxa_perna) max(phsangle_coxa_perna)],'r')
    ylabel('Coupling Angle thigh-shank')
    title([iniciais,tent,' - Lado: ',lado,'  Toe-off: ',num2str(ITO)])
    grid on
    
    subplot(2,1,2)
    plot(phsangle_perna_pe)
    hold on; plot([ITO ITO],[min(phsangle_perna_pe) max(phsangle_perna_pe)],'r')
    ylabel('Coupling Angle shank-foot')
    xlabel('Gait cycle')
    grid on
    