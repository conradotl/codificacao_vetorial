% vector.m
% Rotina criada para o calculo do vector coding
% 31/01/2017
% J.A. Barela
 
continua = 's';

close all


% DADOS DO PARTICIPANTE
grupo=input('Grupo (ex: stroke, contro): ', 's');
iniciais=input('ID subject (e.g.: ao): ', 's');
while continua == 's'
    
    tent=input('Entre com a tentativa a ser analisada(i.e., 14): ','s') ;
    cond=input('Entre com a condicao(i.e., 1=livre ou av1, 2=vl ou av2 e 3=tala ou av3): ', 's') ;
    lado=input('Informe o lado de analise (ex: d ou e): ', 's');
    ITO=input('Informe o instante do toe off (ex: 107): ');
    
    %%%%%%%% ACCESS TO DIRETORY %%%%%%%%%%%%%
    if grupo ==  'stroke'
        cd ..
        cd dados_ave
        cd output_ciclos
    else 
        cd ..
        cd dados_controle
        cd output_ciclos
    end
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
    % CONCATENATING AND LOADING THE FILES 
    dados=[iniciais,'_', cond, '_', tent, '_', 'angles_tempo_', lado, '.txt' ];

    % LOAD THE FILE 
    angulos=dlmread(dados);

    %%%%%% VOLTANDO PARA MFILES %%%%%%%%%%%%%
    cd ..
    cd ..
    cd mfiles
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % DEFINED THE VARIABLE ACCORDING WITH SIDE  
    % Rodando grupo AVE
%     if lado == 'd'
%         coxa=angulos(:,36);
%         perna=angulos(:,39);
%         pe=angulos(:,42);
%     else
%         coxa=angulos(:,27);
%         perna=angulos(:,30);
%         pe=angulos(:,33);
%     end 
%     
% Definindo as variaveis a serem analisadas
    quadril=angulos(:,1);
    joelho=angulos(:,2);
    tornozelo=angulos(:,3);
    coxa=angulos(:,7);
    perna=angulos(:,8);
    pe=angulos(:,9);

%     
%     if perna(1,1) > 20
%             
%         perna = perna - 90;
%     end
%     
%     if pe(1,1) > 20
%             
%         pe = pe - 90;
%     end
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%% INITIATION OF VECTOR CODING TEC %%%%%%%%%

    % find the difference between all serie temporal points
    % this will decrease one value in the end of tempral serie
    quadril_diff=diff(quadril); joelho_diff=diff(joelho); tornozelo_diff=diff(tornozelo); % quadril=hip; joelho=knee; tornozelo=ankle
    coxa_diff=diff(coxa); perna_diff=diff(perna); pe_diff=diff(pe); % coxa=thigh; perna=leg; pe=foot

    % find the magnitude of vector for each couple  xd-yd - THIGH/SHANK
    % using ./ to do the operation in each point
    quadril_joelho_vmag=sqrt(quadril_diff.^2+joelho_diff.^2);
    joelho_tornozelo_vmag=sqrt(joelho_diff.^2+tornozelo_diff.^2);
    
    coxa_perna_vmag=sqrt(coxa_diff.^2+perna_diff.^2); 
    perna_pe_vmag=sqrt(perna_diff.^2+pe_diff.^2); 
    
    % sine and cosine to each couple xd yd
    cosang_quadril=quadril_diff./quadril_joelho_vmag;
    sinang_joelho=joelho_diff./quadril_joelho_vmag;
    
    cosang_coxa=coxa_diff./coxa_perna_vmag; 
    sinang_perna=perna_diff./coxa_perna_vmag; 

    cosang_joelho=joelho_diff./joelho_tornozelo_vmag; 
    sinang_tornozelo=tornozelo_diff./joelho_tornozelo_vmag;
    
    cosang_perna=perna_diff./perna_pe_vmag;
    sinang_pe=pe_diff./perna_pe_vmag;
    
    %%%%%%%%%%%%%%%% SEPARANDO OS SEGMENTOS PELAS FASES DO ANDAR
    % Periodo de apoio (stance)
    quadril_st=quadril(1:ITO);
    joelho_st=joelho(1:ITO);
    tornozelo_st=tornozelo(1:ITO);
    
    coxa_st=coxa(1:ITO); 
    perna_st=perna(1:ITO); 
    pe_st=pe(1:ITO); 

    % Periodo de apoio
    quadril_sw=quadril(ITO:end);
    joelho_sw=joelho(ITO:end);
    tornozelo_sw=tornozelo(ITO:end);
    
    coxa_sw=coxa(ITO:end);
    perna_sw=perna(ITO:end);
    pe_sw=pe(ITO:end);
    
    %%%%%%%%%%%%%%%% SALVAR O SENO E COSENO PARA O CALCULO DA MEDIA E
    %%%%%%%%%%%%%%%% VARIABILIDADE DO COUPLING ANGLE ENTRE TENTATIVAS E
    %%%%%%%%%%%%%%%% ENTRE SUJEITOS
    
    % find the couple angle for all 99 points
    phsangle_quadril_joelho=atan2(sinang_joelho, cosang_quadril)*(180/pi);
    phsangle_joelho_tornozelo=atan2(sinang_tornozelo, cosang_joelho)*(180/pi); 
    
    phsangle_coxa_perna=atan2(sinang_perna, cosang_coxa)*(180/pi);    % eqn 1 Chang et al. 2008
    phsangle_perna_pe=atan2(sinang_pe, cosang_perna)*(180/pi); 
    
    % separate the gait cyle in stance and swing phase
    % Periodo de apoio (stance)
    phsangle_quadril_joelho_st=phsangle_quadril_joelho(1:ITO);
    phsangle_joelho_tornozelo_st=phsangle_joelho_tornozelo(1:ITO);
    
    phsangle_coxa_perna_st=phsangle_coxa_perna(1:ITO); 
    phsangle_perna_pe_st=phsangle_perna_pe(1:ITO); 
    
    % Periodo de balanco (swing)
    phsangle_quadril_joelho_sw=phsangle_quadril_joelho(ITO:end);
    phsangle_joelho_tornozelo_sw=phsangle_joelho_tornozelo(ITO:end);
    
    phsangle_coxa_perna_sw=phsangle_coxa_perna(ITO:end);
    phsangle_perna_pe_sw=phsangle_perna_pe(ITO:end);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
    % ploting the figures - FIG 1
    figure
    subplot(3,1,1)
    plot(quadril) 
    hold on; plot([ITO ITO],[min(quadril) max(quadril)],'r')
    ylabel('hip °')
    title([iniciais,tent,' - Lado: ',lado,'  Toe-off: ',num2str(ITO)])
    grid on
    
    subplot(3,1,2)
    plot(joelho)
    hold on; plot([ITO ITO],[min(joelho) max(joelho)],'r')
    ylabel('knee °')
    grid on
    
    subplot(3,1,3)
    plot(tornozelo)
    hold on; plot([ITO ITO],[min(tornozelo) max(tornozelo)],'r')
    ylabel('ankle °')
    grid on
    
    pause 
    
    % ploting the figures - FIG 2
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
    
    pause 
    
    % ploting the figures - FIG 3
    figure
    subplot(2,1,1)
    plot(phsangle_quadril_joelho)
    hold on; plot([ITO ITO],[min(phsangle_quadril_joelho) max(phsangle_quadril_joelho)],'r')
    ylabel('Coupling Angle hip-knee')
    title([iniciais,tent,' - Lado: ',lado,'  Toe-off: ',num2str(ITO)])
    grid on
    
    subplot(2,1,2)
    plot(phsangle_joelho_tornozelo)
    hold on; plot([ITO ITO],[min(phsangle_joelho_tornozelo) max(phsangle_joelho_tornozelo)],'r')
    ylabel('Coupling Angle shank-foot')
    xlabel('Gait cycle')
    grid on
    
    pause
    
    % ploting the figures - FIG 4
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
    
    pause
    
    
    rsrsrsrsrsrs
    
    
    %%%%%%%%%%% INICIANDO O CALCULO DE FREQUENCIA %%%%%%%%%%%%%%
    % Apresentando os padroes de coordenacao 
    
    % IN- and ANTI- phase
        %%% Thigh and Shank 1 - All cycle
        An_phase1ts=phsangle_coxa_perna(phsangle_coxa_perna>112.5 & phsangle_coxa_perna<157.5);
        In_phase1ts=phsangle_coxa_perna(phsangle_coxa_perna>22.5 & phsangle_coxa_perna<67.5);
        %%% Stance
        An_phase1ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st>112.5 & phsangle_coxa_perna_st<157.5);
        In_phase1ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st>22.5 & phsangle_coxa_perna_st<67.5);
        % Swing
        An_phase1ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw>112.5 & phsangle_coxa_perna_sw<157.5);
        In_phase1ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw>22.5 & phsangle_coxa_perna_sw<67.5);
        
    
        
        %%% Thigh and Shank 2 - All cycle
        An_phase2ts=phsangle_coxa_perna(phsangle_coxa_perna>-67.5 & phsangle_coxa_perna<-22.5);
        In_phase2ts=phsangle_coxa_perna(phsangle_coxa_perna<-112.5 & phsangle_coxa_perna>-157.5);
        %%% Stance
        An_phase2ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st>-67.5 & phsangle_coxa_perna_st<-22.5);
        In_phase2ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st<-112.5 & phsangle_coxa_perna_st>-157.5);
        %%% Swing
        An_phase2ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw>-67.5 & phsangle_coxa_perna_sw<-22.5);
        In_phase2ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw<-112.5 & phsangle_coxa_perna_sw>-157.5);

        
        %%% Shank and Foot 1
        An_phase1sf=phsangle_perna_pe(phsangle_perna_pe>112.5 & phsangle_perna_pe<157.5);
        In_phase1sf=phsangle_perna_pe(phsangle_perna_pe>22.5 & phsangle_perna_pe<67.5);
        %%% Stance
        An_phase1sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st>112.5 & phsangle_perna_pe_st<157.5);
        In_phase1sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st>22.5 & phsangle_perna_pe_st<67.5);
        %%% Swing
        An_phase1sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw>112.5 & phsangle_perna_pe_sw<157.5);
        In_phase1sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw>22.5 & phsangle_perna_pe_sw<67.5);

        
        %%% Shank and Foot 2
        An_phase2sf=phsangle_perna_pe(phsangle_perna_pe>-67.5 & phsangle_perna_pe<-22.5);
        In_phase2sf=phsangle_perna_pe(phsangle_perna_pe<-112.5 & phsangle_perna_pe>-157.5);
        %%% Stance
        An_phase2sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st>-67.5 & phsangle_perna_pe_st<-22.5);
        In_phase2sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st<-112.5 & phsangle_perna_pe_st>-157.5);
        %%% Swing
        An_phase2sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw>-67.5 & phsangle_perna_pe_sw<-22.5);
        In_phase2sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw<-112.5 & phsangle_perna_pe_sw>-157.5);        
    
        
    % Thigh- and Shank- phase
        % Thigh and Shank - 1
        Thigh_phase1ts=phsangle_coxa_perna(phsangle_coxa_perna>-22.5 & phsangle_coxa_perna<22.5);
        Shank_phase1ts=phsangle_coxa_perna(phsangle_coxa_perna>67.5 & phsangle_coxa_perna<112.5);
        
        %%% Stance
        Thigh_phase1ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st>-22.5 & phsangle_coxa_perna_st<22.5);
        Shank_phase1ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st>67.5 & phsangle_coxa_perna_st<112.5);
        
        %%% Swing
        Thigh_phase1ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw>-22.5 & phsangle_coxa_perna_sw<22.5);
        Shank_phase1ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw>67.5 & phsangle_coxa_perna_sw<112.5);

        % Thigh and Shank - 2
        
        Thigh_phase2ts=phsangle_coxa_perna(phsangle_coxa_perna<-157.5 & phsangle_coxa_perna>-180);
        % Uma terceira variavel para considerar os numero posivitos do
        % mesmo range anterior
        Thigh_phase3ts=phsangle_coxa_perna(phsangle_coxa_perna>157.5 & phsangle_coxa_perna<180);
        Shank_phase2ts=phsangle_coxa_perna(phsangle_coxa_perna<-67.5 & phsangle_coxa_perna>-112.5);
        
        %%% Stance
        
        Thigh_phase2ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st<-157.5 & phsangle_coxa_perna_st>-180);
        % Uma terceira variavel para considerar os numero posivitos do
        % mesmo range anterior
        Thigh_phase3ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st>157.5 & phsangle_coxa_perna_st<180);
        Shank_phase2ts_st=phsangle_coxa_perna_st(phsangle_coxa_perna_st<-67.5 & phsangle_coxa_perna_st>-112.5);
        
        %%% Swing
        
        Thigh_phase2ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw<-157.5 & phsangle_coxa_perna_sw>-180);
        % Uma terceira variavel para considerar os numero posivitos do
        % mesmo range anterior
        Thigh_phase3ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw>157.5 & phsangle_coxa_perna_sw<180);
        Shank_phase2ts_sw=phsangle_coxa_perna_sw(phsangle_coxa_perna_sw<-67.5 & phsangle_coxa_perna_sw>-112.5);
       
        
        % Shank and Foot coupling - 1
        Shank_phase1sf=phsangle_perna_pe(phsangle_perna_pe>-22.5 & phsangle_perna_pe<22.5);
        Foot_phase1sf=phsangle_perna_pe(phsangle_perna_pe>67.5 & phsangle_perna_pe<112.5);
        
        %%% Stance
        Shank_phase1sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st>-22.5 & phsangle_perna_pe_st<22.5);
        Foot_phase1sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st>67.5 & phsangle_perna_pe_st<112.5);
        
        %%% Swing
        Shank_phase1sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw>-22.5 & phsangle_perna_pe_sw<22.5);
        Foot_phase1sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw>67.5 & phsangle_perna_pe_sw<112.5);

        % Shank and Foot coupling - 2
        Shank_phase2sf=phsangle_perna_pe(phsangle_perna_pe<-157.5 & phsangle_perna_pe>180);
        Shank_phase3sf=phsangle_perna_pe(phsangle_perna_pe>157.5 & phsangle_perna_pe<180);

        Foot_phase2sf=phsangle_perna_pe(phsangle_perna_pe<-67.5 & phsangle_perna_pe>-112.5);
        %%% Stance
        Shank_phase2sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st<-157.5 & phsangle_perna_pe_st>180);
        Shank_phase3sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st>157.5 & phsangle_perna_pe_st<180);

        Foot_phase2sf_st=phsangle_perna_pe_st(phsangle_perna_pe_st<-67.5 & phsangle_perna_pe_st>-112.5);
        
        %%% Swing
        Shank_phase2sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw<-157.5 & phsangle_perna_pe_sw>180);
        Shank_phase3sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw>157.5 & phsangle_perna_pe_sw<180);

        Foot_phase2sf_sw=phsangle_perna_pe_sw(phsangle_perna_pe_sw<-67.5 & phsangle_perna_pe_sw>-112.5);

    %%%%%%%%%%%%%%%%%% Calculando o tempo gasto em cada padrao de 
    %%%%%%%%%%%%%%%%%% coordenacao no ciclo do andar
    %%% Juntando as informacoes de cada padrao de coordenacao
    
    % Thigh-Shank coupling
        % IN- and ANTI- Phase
        Anti_Phase_ts=[An_phase1ts; An_phase2ts];
        In_Phase_ts=[In_phase1ts; In_phase2ts];
       
        Anti_Phase_ts_st=[An_phase1ts_st; An_phase2ts_st];
        In_Phase_ts_st=[In_phase1ts_st; In_phase2ts_st];
        
        Anti_Phase_ts_sw=[An_phase1ts_sw; An_phase2ts_sw];
        In_Phase_ts_sw=[In_phase1ts_sw; In_phase2ts_sw];
        
        % THIGH- and SHANK- Phase
        Thigh_Phase_ts=[Thigh_phase1ts; Thigh_phase2ts; Thigh_phase3ts];
        Shank_Phase_ts=[Shank_phase1ts; Shank_phase2ts];
        
        Thigh_Phase_ts_st=[Thigh_phase1ts_st; Thigh_phase2ts_st; Thigh_phase3ts_st];
        Shank_Phase_ts_st=[Shank_phase1ts_st; Shank_phase2ts_st];

        Thigh_Phase_ts_sw=[Thigh_phase1ts_sw; Thigh_phase2ts_sw; Thigh_phase3ts_sw];
        Shank_Phase_ts_sw=[Shank_phase1ts_sw; Shank_phase2ts_sw];

        
    % Shank-Foot coupling
        % IN- and ANTI- Phase
        Anti_Phase_sf=[An_phase1sf; An_phase2sf];
        In_Phase_sf=[In_phase1sf; In_phase2sf];
       
        Anti_Phase_sf_st=[An_phase1sf_st; An_phase2sf_st];
        In_Phase_sf_st=[In_phase1sf_st; In_phase2sf_st];
      
        Anti_Phase_sf_sw=[An_phase1sf_sw; An_phase2sf_sw];
        In_Phase_sf_sw=[In_phase1sf_sw; In_phase2sf_sw];
        
        % SHANK and FOOT- Phase
        Shank_Phase_sf=[Shank_phase1sf; Shank_phase2sf; Shank_phase3sf];
        Foot_Phase_sf=[Foot_phase1sf; Foot_phase2sf];

        Shank_Phase_sf_st=[Shank_phase1sf_st; Shank_phase2sf_st; Shank_phase3sf_st];
        Foot_Phase_sf_st=[Foot_phase1sf_st; Foot_phase2sf_st];
 
        Shank_Phase_sf_sw=[Shank_phase1sf_sw; Shank_phase2sf_sw; Shank_phase3sf_sw];
        Foot_Phase_sf_sw=[Foot_phase1sf_sw; Foot_phase2sf_sw];       
    
        
    %%% Calculando o tempo em que cada padrao de coordenacao se apresentou
    %%% durante o ciclo do andar (MEDIDA DE FREQUENCIA NORMALMENTE
    %%% APRESENTADA) R. Needham 2014; H. Park (2016); R. Chang (2008)
        % calculando o quanto (em %) que o padrao de coordenacao 
        % ocorreu durante o ciclo do andar 
    %%% In- and Anti- phase - Thigh-Shank
    Inphase_ts=length(In_Phase_ts)*100/length(phsangle_coxa_perna); % coxa perna
    Anphase_ts=length(Anti_Phase_ts)*100/length(phsangle_coxa_perna); 
    
    Inphase_ts_st=length(In_Phase_ts_st)*100/length(phsangle_coxa_perna_st); % coxa perna
    Anphase_ts_st=length(Anti_Phase_ts_st)*100/length(phsangle_coxa_perna_st); 
    
    Inphase_ts_sw=length(In_Phase_ts_sw)*100/length(phsangle_coxa_perna_sw); % coxa perna
    Anphase_ts_sw=length(Anti_Phase_ts_sw)*100/length(phsangle_coxa_perna_sw); 
    
    %%% Shank-Foot
    Inphase_sf=length(In_Phase_sf)*100/length(phsangle_perna_pe); % perna pe
    Anphase_sf=length(Anti_Phase_sf)*100/length(phsangle_perna_pe); 
    
    Inphase_sf_st=length(In_Phase_sf_st)*100/length(phsangle_perna_pe_st); % perna pe
    Anphase_sf_st=length(Anti_Phase_sf_st)*100/length(phsangle_perna_pe_st); 
    
    Inphase_sf_sw=length(In_Phase_sf_sw)*100/length(phsangle_perna_pe_sw); % perna pe
    Anphase_sf_sw=length(Anti_Phase_sf_sw)*100/length(phsangle_perna_pe_sw); 
    
    
    %%% Thigh- Shank- and Foot- phase
    Thighphase_ts=length(Thigh_Phase_ts)*100/length(phsangle_coxa_perna);
    Shankphase_ts=length(Shank_Phase_ts)*100/length(phsangle_coxa_perna);
    
    Thighphase_ts_st=length(Thigh_Phase_ts_st)*100/length(phsangle_coxa_perna_st);
    Shankphase_ts_st=length(Shank_Phase_ts_st)*100/length(phsangle_coxa_perna_st);
    
    Thighphase_ts_sw=length(Thigh_Phase_ts_sw)*100/length(phsangle_coxa_perna_sw);
    Shankphase_ts_sw=length(Shank_Phase_ts_sw)*100/length(phsangle_coxa_perna_sw);
    
    
    Shankphase_sf=length(Shank_Phase_sf)*100/length(phsangle_perna_pe);
    Footphase_sf=length(Foot_Phase_sf)*100/length(phsangle_perna_pe);    
    
    Shankphase_sf_st=length(Shank_Phase_sf_st)*100/length(phsangle_perna_pe_st);
    Footphase_sf_st=length(Foot_Phase_sf_st)*100/length(phsangle_perna_pe_st);    
    
    Shankphase_sf_sw=length(Shank_Phase_sf_sw)*100/length(phsangle_perna_pe_sw);
    Footphase_sf_sw=length(Foot_Phase_sf_sw)*100/length(phsangle_perna_pe_sw);    

    %%%%%%%%%%%%%% Normalizando os dados em 0 a 100 pontos %%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    x_nor = linspace(0,100,100);
    
    % Ciclo total
    coupling_coxa_perna=spline((linspace(0,100,length(phsangle_coxa_perna))),phsangle_coxa_perna, x_nor)';
    coupling_perna_pe=spline((linspace(0,100,length(phsangle_perna_pe))),phsangle_perna_pe, x_nor)';

    % Periodo de apoio
    coupling_coxa_perna_st=spline((linspace(0,100,length(phsangle_coxa_perna_st))),phsangle_coxa_perna_st, x_nor)';
    coupling_perna_pe_st=spline((linspace(0,100,length(phsangle_perna_pe_st))),phsangle_perna_pe_st, x_nor)';
    
    % Periodo de balanco
    coupling_coxa_perna_sw=spline((linspace(0,100,length(phsangle_coxa_perna_sw))),phsangle_coxa_perna_sw, x_nor)';
    coupling_perna_pe_sw=spline((linspace(0,100,length(phsangle_perna_pe_sw))),phsangle_perna_pe_sw, x_nor)';
    
    %%%%%%%%%%%%%%%%% normalizando os segmentos pelas fases do andar
    % Ciclo total
    coxa_nor=spline((linspace(0,100,length(coxa))),coxa, x_nor)';
    perna_nor=spline((linspace(0,100,length(perna))),perna, x_nor)';
    pe_nor=spline((linspace(0,100,length(pe))),pe, x_nor)';

    % Periodo de apoio
    coxa_nor_st=spline((linspace(0,100,length(coxa_st))),coxa_st, x_nor)';
    perna_nor_st=spline((linspace(0,100,length(perna_st))),perna_st, x_nor)';
    pe_nor_st=spline((linspace(0,100,length(pe_st))),pe_st, x_nor)';
    
    coxa_nor_sw=spline((linspace(0,100,length(coxa_sw))),coxa_sw, x_nor)';
    perna_nor_sw=spline((linspace(0,100,length(perna_sw))),perna_sw, x_nor)';
    pe_nor_sw=spline((linspace(0,100,length(pe_sw))),pe_sw, x_nor)';
    
    % Figuras Angulo de Fase COXA - PERNA / FIG 3 
    figure
    subplot(3,1,1)
    plot(coupling_coxa_perna)
    title([iniciais,tent,lado])
    xlabel ('Gait cycle (%)')
    ylabel ('Ang Fase (°)')
    grid on
    subplot(3,1,2)
    plot(coupling_coxa_perna_st)
    xlabel ('Stance Period (%)')
    ylabel ('Ang Fase (°)')
    grid on
    subplot(3,1,3)
    plot(coupling_coxa_perna_sw)
    xlabel ('Swing Period (%)')
    ylabel ('Ang Fase (°)')
    grid on

    pause
    
    % Figura Angulo de Fase PERNA - PE / FIG 4
    figure
    subplot(3,1,1)
    plot(coupling_perna_pe)
    title([iniciais, tent,lado])
    xlabel ('Gait cycle (%)')
    ylabel ('Ang Fase PP (°)')
    grid on
    
    subplot(3,1,2)
    plot(coupling_perna_pe_st)
    xlabel ('Stance Period (%)')
    ylabel ('Ang Fase PP (°)')
    grid on
    
    subplot(3,1,3)
    plot(coupling_perna_pe_sw)
    xlabel ('Swing Period (%)')
    ylabel ('Ang Fase PP (°)')
    grid on
    
    pause
    
    
    % PLOTANDO OS DADOS DA FREQUENCIA DE OCORRENCIA DOS PADROES DE
    % COORDENACAO - FIG 5
    graph_ts=[Inphase_ts_st Inphase_ts_sw Inphase_ts; Anphase_ts_st Anphase_ts_sw Anphase_ts; Thighphase_ts_st Thighphase_ts_sw Thighphase_ts; Shankphase_ts_st Shankphase_ts_sw Shankphase_ts];
    x=categorical({'a-In-Phase','b-Anti-Phase','c-Thigh-Phase', 'd-Shank-Phase'});

    figure
    subplot(2,1,1)
    bar(x,graph_ts,'FaceColor',[1 1 1],'EdgeColor','flat','LineWidth',1.5')
    ylim([0 100])
    title([iniciais, tent,lado])
    legend('Thigh-Shank coupling')
    ylabel ('Frequency (%)')
    grid on
    
    graph_sf=[Inphase_sf_st Inphase_sf_sw Inphase_sf; Anphase_sf_st Anphase_sf_sw Anphase_sf; Shankphase_sf_st Shankphase_sf_sw Shankphase_sf; Footphase_sf_st Footphase_sf_sw Footphase_sf];
    x1=categorical({'a-In-Phase','b-Anti-Phase','c-Shank-Phase','d-Foot-Phase'});
    
    subplot(2,1,2)
    bar(x1,graph_sf,'FaceColor',[1 1 1],'EdgeColor','flat','LineWidth',1.5')
    ylim([0 100])
    title([iniciais,tent,lado])
    legend('Shank-Foot coupling')
    ylabel ('Frequency (%)')
    grid on

    %%%%%%%%%%%%%%% PREPARANDO PARA SALVAR AS MEDIAS DE FQ %%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%% E ANGULOS SEGMENTARES %%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
    graph_ts=[Inphase_ts_st Inphase_ts_sw Inphase_ts Anphase_ts_st Anphase_ts_sw Anphase_ts Thighphase_ts_st Thighphase_ts_sw Thighphase_ts Shankphase_ts_st Shankphase_ts_sw Shankphase_ts];
    graph_sf=[Inphase_sf_st Inphase_sf_sw Inphase_sf Anphase_sf_st Anphase_sf_sw Anphase_sf Shankphase_sf_st Shankphase_sf_sw Shankphase_sf Footphase_sf_st Footphase_sf_sw Footphase_sf];
    
    segmentos=[coxa_nor coxa_nor_st coxa_nor_sw perna_nor perna_nor_st perna_nor_sw pe_nor pe_nor_st pe_nor_sw];

    path1=['/Users/melissacelestino/Desktop/defesa_melissa/estudo1/dados_ave/output_vector/'];
    path2=['/Users/melissacelestino/Desktop/defesa_melissa/estudo1/dados_controle/output_vector/'];

    
    if grupo == 'stroke'
    
        paretico = input('Informe o lado paretico do paciente: ', 's');
        
        if paretico == 'd'
            
            if lado == 'd'
                % Salvando as series temporais do angulo de acoplamento (coupling angle) COXA - PERNA
                save([path1, iniciais, '_', tent,'p_cp_to.txt'], 'coupling_coxa_perna', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'p_cp_su.txt'], 'coupling_coxa_perna_st', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'p_cp_ba.txt'], 'coupling_coxa_perna_sw', '-ascii', '-tabs');

                % Salvando as series temporais do angulo de acoplamento (coupling angle) PERNA - PE
                save([path1, iniciais,'_', tent, 'p_pp_to.txt'], 'coupling_perna_pe', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'p_pp_su.txt'], 'coupling_perna_pe_st', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'p_pp_ba.txt'], 'coupling_perna_pe_sw', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'p_freq_ts.txt'], 'graph_ts', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent, 'p_freq_sf.txt'], 'graph_sf', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'p_seg.txt'], 'segmentos', '-ascii', '-tabs');

            else 
                % Salvando as series temporais do angulo de acoplamento (coupling angle) COXA - PERNA
                save([path1, iniciais, '_', tent,'np_cp_to.txt'], 'coupling_coxa_perna', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'np_cp_su.txt'], 'coupling_coxa_perna_st', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'np_cp_ba.txt'], 'coupling_coxa_perna_sw', '-ascii', '-tabs');

                % Salvando as series temporais do angulo de acoplamento (coupling angle) PERNA - PE
                save([path1, iniciais,'_', tent, 'np_pp_to.txt'], 'coupling_perna_pe', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'np_pp_su.txt'], 'coupling_perna_pe_st', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'np_pp_ba.txt'], 'coupling_perna_pe_sw', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'np_freq_ts.txt'], 'graph_ts', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent, 'np_freq_sf.txt'], 'graph_sf', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'np_seg.txt'], 'segmentos', '-ascii', '-tabs');
            end
        else
            if lado == 'e'
                % Salvando as series temporais do angulo de acoplamento (coupling angle) COXA - PERNA
                save([path1, iniciais, '_', tent,'p_cp_to.txt'], 'coupling_coxa_perna', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'p_cp_su.txt'], 'coupling_coxa_perna_st', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'p_cp_ba.txt'], 'coupling_coxa_perna_sw', '-ascii', '-tabs');

                % Salvando as series temporais do angulo de acoplamento (coupling angle) PERNA - PE
                save([path1, iniciais,'_', tent, 'p_pp_to.txt'], 'coupling_perna_pe', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'p_pp_su.txt'], 'coupling_perna_pe_st', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'p_pp_ba.txt'], 'coupling_perna_pe_sw', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'p_freq_ts.txt'], 'graph_ts', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent, 'p_freq_sf.txt'], 'graph_sf', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'p_seg.txt'], 'segmentos', '-ascii', '-tabs');

            else 
                % Salvando as series temporais do angulo de acoplamento (coupling angle) COXA - PERNA
                save([path1, iniciais, '_', tent,'np_cp_to.txt'], 'coupling_coxa_perna', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'np_cp_su.txt'], 'coupling_coxa_perna_st', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent,'np_cp_ba.txt'], 'coupling_coxa_perna_sw', '-ascii', '-tabs');

                % Salvando as series temporais do angulo de acoplamento (coupling angle) PERNA - PE
                save([path1, iniciais,'_', tent, 'np_pp_to.txt'], 'coupling_perna_pe', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'np_pp_su.txt'], 'coupling_perna_pe_st', '-ascii', '-tabs');
                save([path1, iniciais,'_', tent, 'np_pp_ba.txt'], 'coupling_perna_pe_sw', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'np_freq_ts.txt'], 'graph_ts', '-ascii', '-tabs');
                save([path1, iniciais, '_', tent, 'np_freq_sf.txt'], 'graph_sf', '-ascii', '-tabs');

                save([path1, iniciais, '_', tent, 'np_seg.txt'], 'segmentos', '-ascii', '-tabs');
            end
        end
    else     
        % Salvando as series temporais do angulo de acoplamento (coupling angle) COXA - PERNA
        save([path2, iniciais, '_', tent, lado, '_cp_to.txt'], 'coupling_coxa_perna', '-ascii', '-tabs');
        save([path2, iniciais, '_', tent, lado, '_cp_su.txt'], 'coupling_coxa_perna_st', '-ascii', '-tabs');
        save([path2, iniciais, '_', tent, lado, '_cp_ba.txt'], 'coupling_coxa_perna_sw', '-ascii', '-tabs');

        % Salvando as series temporais do angulo de acoplamento (coupling angle) PERNA - PE
        save([path2, iniciais,'_', tent,  lado, '_pp_to.txt'], 'coupling_perna_pe', '-ascii', '-tabs');
        save([path2, iniciais,'_', tent,  lado, '_pp_su.txt'], 'coupling_perna_pe_st', '-ascii', '-tabs');
        save([path2, iniciais,'_', tent,  lado, '_pp_ba.txt'], 'coupling_perna_pe_sw', '-ascii', '-tabs');
        
        save([path2, iniciais, '_', tent, lado, '_freq_ts.txt'], 'graph_ts', '-ascii', '-tabs');
        save([path2, iniciais, '_', tent, lado, '_freq_sf.txt'], 'graph_sf', '-ascii', '-tabs');
       
        save([path2, iniciais, '_', tent, lado, '_seg.txt'], 'segmentos', '-ascii', '-tabs');
    end 
    
    continua = input('Continuar rodando o programa novamente?(sim = "s", nao = "n"): ', 's');
     

   
end
