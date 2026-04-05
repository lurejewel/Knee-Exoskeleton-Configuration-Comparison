clear, close all, clc
load("UN.mat"); load("AN.mat"); load("LA.mat"); load("PO.mat");
load("UN5.mat"); load("AN5.mat"); load("LA5.mat"); load("PO5.mat");
load("avgGC.mat");
BW = 74.53; % body weight in kg

%% data analysis: level-ground walking

% --- 1. [KINEMATICS AND KINETICS] --- %
% joint angles [curve]
figure, plot(rad2deg(UNnorm.hip_flexion_r.mean)), hold on, plot(rad2deg(ANnorm.hip_flexion_r.mean)); plot(rad2deg(LAnorm.hip_flexion_r.mean)); plot(rad2deg(POnorm.hip_flexion_r.mean)); title('right hip angle'), legend('UN','AN','LA','PO');
figure, plot(-rad2deg(UNnorm.knee_angle_r.mean)), hold on, plot(-rad2deg(ANnorm.knee_angle_r.mean)); plot(-rad2deg(LAnorm.knee_angle_r.mean)); plot(-rad2deg(POnorm.knee_angle_r.mean)); title('right knee angle'), legend('UN','AN','LA','PO');
figure, plot(rad2deg(UNnorm.ankle_angle_r.mean)), hold on, plot(rad2deg(ANnorm.ankle_angle_r.mean)); plot(rad2deg(LAnorm.ankle_angle_r.mean)); plot(rad2deg(POnorm.ankle_angle_r.mean)); title('right ankle angle'), legend('UN','AN','LA','PO');
% joint torques [curve, KEMi]
figure, plot(-UNnorm.hip_flexion_r_moment.mean/BW), hold on, plot(-ANnorm.hip_flexion_r_moment.mean/BW); plot(-LAnorm.hip_flexion_r_moment.mean/BW); plot(-POnorm.hip_flexion_r_moment.mean/BW); title('right hip moment'), legend('UN','AN','LA','PO');
figure, plot(UNnorm.knee_angle_r_moment.mean/BW), hold on, plot(ANnorm.knee_angle_r_moment.mean/BW); plot(LAnorm.knee_angle_r_moment.mean/BW); plot(POnorm.knee_angle_r_moment.mean/BW); title('right knee moment'), legend('UN','AN','LA','PO');
figure, plot(-UNnorm.ankle_angle_r_moment.mean/BW), hold on, plot(-ANnorm.ankle_angle_r_moment.mean/BW); plot(-LAnorm.ankle_angle_r_moment.mean/BW); plot(-POnorm.ankle_angle_r_moment.mean/BW); title('right ankle moment'), legend('UN','AN','LA','PO');
UN.KEMi = calculate_KEMi(UNnorm.knee_angle_r_moment.mean, avgGC.UN);
AN.KEMi = calculate_KEMi(ANnorm.knee_angle_r_moment.mean, avgGC.AN);
LA.KEMi = calculate_KEMi(LAnorm.knee_angle_r_moment.mean, avgGC.LA);
PO.KEMi = calculate_KEMi(POnorm.knee_angle_r_moment.mean, avgGC.PO);
% GRF [curve]
figure, plot(UNnorm.leg1_r_grf_y.mean/BW), hold on, plot(ANnorm.leg1_r_grf_y.mean/BW), plot(LAnorm.leg1_r_grf_y.mean/BW), plot(POnorm.leg1_r_grf_y.mean/BW); title('right vertical GRF'), legend('UN','AN','LA','PO');

% --- 2. [BIOMECHANICS] --- %

% vasti activation / force
% figure, plot(UNnorm.vasti_r_activation.mean), hold on, plot(ANnorm.vasti_r_activation.mean); plot(LAnorm.vasti_r_activation.mean); plot(POnorm.vasti_r_activation.mean); title('right vasti activation'), legend('UN','AN','LA','PO');
% figure, plot(UNnorm.vasti_r_mtu_force.mean), hold on, plot(ANnorm.vasti_r_mtu_force.mean); plot(LAnorm.vasti_r_mtu_force.mean); plot(POnorm.vasti_r_mtu_force.mean); title('right vasti force'), legend('UN','AN','LA','PO');

% hamstrings activation / force
% figure, plot(UNnorm.hamstrings_r_activation.mean), hold on, plot(ANnorm.hamstrings_r_activation.mean); plot(LAnorm.hamstrings_r_activation.mean); plot(POnorm.hamstrings_r_activation.mean); title('right hamstrings activation'), legend('UN','AN','LA','PO');
figure, plot(UNnorm.hamstrings_r_mtu_force.mean/BW), hold on, plot(ANnorm.hamstrings_r_mtu_force.mean/BW); plot(LAnorm.hamstrings_r_mtu_force.mean/BW); plot(POnorm.hamstrings_r_mtu_force.mean/BW); title('right hamstrings force'), legend('UN','AN','LA','PO'); ylim([-0.5 7]);
muscular_effort.hamUN = sum(UNnorm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.UN;
muscular_effort.hamAN = sum(ANnorm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.AN;
muscular_effort.hamLA = sum(LAnorm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.LA;
muscular_effort.hamPO = sum(POnorm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.PO;

% rect_fem activation / force
% figure, plot(UNnorm.rect_fem_r_activation.mean), hold on, plot(ANnorm.rect_fem_r_activation.mean); plot(LAnorm.rect_fem_r_activation.mean); plot(POnorm.rect_fem_r_activation.mean); title('right rect_fem activation'), legend('UN','AN','LA','PO');
% figure, plot(UNnorm.rect_fem_r_mtu_force.mean), hold on, plot(ANnorm.rect_fem_r_mtu_force.mean); plot(LAnorm.rect_fem_r_mtu_force.mean); plot(POnorm.rect_fem_r_mtu_force.mean); title('right rect_fem force'), legend('UN','AN','LA','PO');

% bifemsh activation / force: AN = LA > PO > UN (LateStance); PO > UN > AN = LA (EarlyStance & Landing)
% figure, plot(UNnorm.bifemsh_r_activation.mean), hold on, plot(ANnorm.bifemsh_r_activation.mean); plot(LAnorm.bifemsh_r_activation.mean); plot(POnorm.bifemsh_r_activation.mean); title('right bifemsh activation'), legend('UN','AN','LA','PO');
% figure, plot(UNnorm.bifemsh_r_mtu_force.mean), hold on, plot(ANnorm.bifemsh_r_mtu_force.mean); plot(LAnorm.bifemsh_r_mtu_force.mean); plot(POnorm.bifemsh_r_mtu_force.mean); title('right bifemsh force'), legend('UN','AN','LA','PO');

% gastroc activation / force: NO SIGNIFICANT DIFFERENCES
% figure, plot(UNnorm.gastroc_r_activation.mean), hold on, plot(ANnorm.gastroc_r_activation.mean); plot(LAnorm.gastroc_r_activation.mean); plot(POnorm.gastroc_r_activation.mean); title('right gastroc activation'), legend('UN','AN','LA','PO');
figure, plot(UNnorm.gastroc_r_mtu_force.mean/BW), hold on, plot(ANnorm.gastroc_r_mtu_force.mean/BW); plot(LAnorm.gastroc_r_mtu_force.mean/BW); plot(POnorm.gastroc_r_mtu_force.mean/BW); title('right gastroc force'), legend('UN','AN','LA','PO'); ylim([-1 18]);
muscular_effort.gasUN = sum(UNnorm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.UN;
muscular_effort.gasAN = sum(ANnorm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.AN;
muscular_effort.gasLA = sum(LAnorm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.LA;
muscular_effort.gasPO = sum(POnorm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.PO;

% quadricePO activation / force (vasti+rect_fem): 
% figure, plot(UNnorm.vasti_r_mtu_activation.mean + UNnorm.rect_fem_r_mtu_activation.mean), hold on, plot(ANnorm.vasti_r_mtu_activation.mean + ANnorm.rect_fem_r_mtu_activation.mean); plot(LAnorm.vasti_r_mtu_activation.mean + LAnorm.rect_fem_r_mtu_activation.mean); plot(POnorm.vasti_r_mtu_activation.mean + POnorm.rect_fem_r_mtu_activation.mean); title('right quadricePO force'), legend('UN','AN','LA','PO');
figure, plot((UNnorm.vasti_r_mtu_force.mean+UNnorm.rect_fem_r_mtu_force.mean)/BW), hold on, plot((ANnorm.vasti_r_mtu_force.mean+ANnorm.rect_fem_r_mtu_force.mean)/BW); plot((LAnorm.vasti_r_mtu_force.mean+LAnorm.rect_fem_r_mtu_force.mean)/BW); plot((POnorm.vasti_r_mtu_force.mean+POnorm.rect_fem_r_mtu_force.mean)/BW); title('right quadricePO force'), legend('UN','AN','LA','PO');
muscular_effort.quadUN = sum((UNnorm.vasti_r_mtu_force.mean+UNnorm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.UN;
muscular_effort.quadAN = sum((ANnorm.vasti_r_mtu_force.mean+ANnorm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.AN;
muscular_effort.quadLA = sum((LAnorm.vasti_r_mtu_force.mean+LAnorm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.LA;
muscular_effort.quadPO = sum((POnorm.vasti_r_mtu_force.mean+POnorm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.PO;

% tib_ant activation / force
% figure, plot(UNnorm.tib_ant_r_activation.mean), hold on, plot(ANnorm.tib_ant_r_activation.mean); plot(LAnorm.tib_ant_r_activation.mean); plot(POnorm.tib_ant_r_activation.mean); title('right tib_ant activation'), legend('UN','AN','LA','PO');
% figure, plot(UNnorm.tib_ant_r_mtu_force.mean), hold on, plot(ANnorm.tib_ant_r_mtu_force.mean); plot(LAnorm.tib_ant_r_mtu_force.mean); plot(POnorm.tib_ant_r_mtu_force.mean); title('right tib_ant force'), legend('UN','AN','LA','PO');

% soleus activation / force
% figure, plot(UNnorm.soleus_r_activation.mean), hold on, plot(ANnorm.soleus_r_activation.mean); plot(LAnorm.soleus_r_activation.mean); plot(POnorm.soleus_r_activation.mean); title('right soleus activation'), legend('UN','AN','LA','PO');
% figure, plot(UNnorm.soleus_r_mtu_force.mean), hold on, plot(ANnorm.soleus_r_mtu_force.mean); plot(LAnorm.soleus_r_mtu_force.mean); plot(POnorm.soleus_r_mtu_force.mean); title('right soleus force'), legend('UN','AN','LA','PO');

% ilioPOoas activation / force
% figure, plot(UNnorm.ilioPOoas_r_activation.mean), hold on, plot(ANnorm.ilioPOoas_r_activation.mean); plot(LAnorm.ilioPOoas_r_activation.mean); plot(POnorm.ilioPOoas_r_activation.mean); title('right ilioPOoas activation'), legend('UN','AN','LA','PO');
% figure, plot(UNnorm.ilioPOoas_r_mtu_force.mean), hold on, plot(ANnorm.ilioPOoas_r_mtu_force.mean); plot(LAnorm.ilioPOoas_r_mtu_force.mean); plot(POnorm.ilioPOoas_r_mtu_force.mean); title('right ilioPOoas force'), legend('UN','AN','LA','PO');

% glut_max activation / force
% figure, plot(UNnorm.glut_max_r_activation.mean), hold on, plot(ANnorm.glut_max_r_activation.mean); plot(LAnorm.glut_max_r_activation.mean); plot(POnorm.glut_max_r_activation.mean); title('right glut_max activation'), legend('UN','AN','LA','PO');
% figure, plot(UNnorm.glut_max_r_mtu_force.mean), hold on, plot(ANnorm.glut_max_r_mtu_force.mean); plot(LAnorm.glut_max_r_mtu_force.mean); plot(POnorm.glut_max_r_mtu_force.mean); title('right glut_max force'), legend('UN','AN','LA','PO');

% --- 3. [JOINT REACTION FORCES, INTERACTION FORCES] --- %

% KCF
figure, plot(UNnorm.knee_r_force.mean/BW), hold on, plot(ANnorm.knee_r_force.mean/BW); plot(LAnorm.knee_r_force.mean/BW); plot(POnorm.knee_r_force.mean/BW); title('right KCF force'), legend('UN','AN','LA','PO');
 
% interaction forces
figure, plot(ANnorm.F_femur_r.mean/BW); hold on, plot( ANnorm.F_knee_r.mean/BW); % AN
plot( LAnorm.F_femur1_r.mean/BW); % LA
plot( POnorm.F_femur_r.mean/BW); % PO
title('interactive forces'), legend('AN strap force', 'AN knee force', 'LA strap force', 'PO strap force'); xlim([1 301])

%% data analysis: uphill walking

% --- 1. [KINEMATICS AND KINETICS] --- %

% joint angles [curve]
figure, plot(rad2deg(UN5norm.hip_flexion_r.mean)), hold on, plot(rad2deg(AN5norm.hip_flexion_r.mean)); plot(rad2deg(LA5norm.hip_flexion_r.mean)); plot(rad2deg(PO5norm.hip_flexion_r.mean)); title('right hip angle'), legend('UN5','AN5','LA5','PO5');
figure, plot(-rad2deg(UN5norm.knee_angle_r.mean)), hold on, plot(-rad2deg(AN5norm.knee_angle_r.mean)); plot(-rad2deg(LA5norm.knee_angle_r.mean)); plot(-rad2deg(PO5norm.knee_angle_r.mean)); title('right knee angle'), legend('UN5','AN5','LA5','PO5');
figure, plot(rad2deg(UN5norm.ankle_angle_r.mean)), hold on, plot(rad2deg(AN5norm.ankle_angle_r.mean)); plot(rad2deg(LA5norm.ankle_angle_r.mean)); plot(rad2deg(PO5norm.ankle_angle_r.mean)); title('right ankle angle'), legend('UN5','AN5','LA5','PO5');
% joint torques [curve, KEMi]
figure, plot(-UN5norm.hip_flexion_r_moment.mean/BW), hold on, plot(-AN5norm.hip_flexion_r_moment.mean/BW); plot(-LA5norm.hip_flexion_r_moment.mean/BW); plot(-PO5norm.hip_flexion_r_moment.mean/BW); title('right hip moment'), legend('UN5','AN5','LA5','PO5');
figure, plot(UN5norm.knee_angle_r_moment.mean/BW), hold on, plot(AN5norm.knee_angle_r_moment.mean/BW); plot(LA5norm.knee_angle_r_moment.mean/BW); plot(PO5norm.knee_angle_r_moment.mean/BW); title('right knee moment'), legend('UN5','AN5','LA5','PO5');
figure, plot(-UN5norm.ankle_angle_r_moment.mean/BW), hold on, plot(-AN5norm.ankle_angle_r_moment.mean/BW); plot(-LA5norm.ankle_angle_r_moment.mean/BW); plot(-PO5norm.ankle_angle_r_moment.mean/BW); title('right ankle moment'), legend('UN5','AN5','LA5','PO5');
UN5.KEMi = calculate_KEMi(UN5norm.knee_angle_r_moment.mean, avgGC.UN5); 
AN5.KEMi = calculate_KEMi(AN5norm.knee_angle_r_moment.mean, avgGC.AN5); 
LA5.KEMi = calculate_KEMi(LA5norm.knee_angle_r_moment.mean, avgGC.LA5); 
PO5.KEMi = calculate_KEMi(PO5norm.knee_angle_r_moment.mean, avgGC.PO5); 
% GRF [curve]
figure, plot(UN5norm.leg1_r_grf_y.mean/BW), hold on, plot(AN5norm.leg1_r_grf_y.mean/BW), plot(LA5norm.leg1_r_grf_y.mean/BW), plot(PO5norm.leg1_r_grf_y.mean/BW); title('right vertical GRF'), legend('UN5','AN5','LA5','PO5');

% --- 2. [BIOMECHANICS] --- %

% hamstrings activation / force
figure, plot(UN5norm.hamstrings_r_mtu_force.mean/BW), hold on, plot(AN5norm.hamstrings_r_mtu_force.mean/BW); plot(LA5norm.hamstrings_r_mtu_force.mean/BW); plot(PO5norm.hamstrings_r_mtu_force.mean/BW); title('right hamstrings force'), legend('UN5','AN5','LA5','PO5');
muscular_effort.hamUN5 = sum(UN5norm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.UN5;
muscular_effort.hamAN5 = sum(AN5norm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.AN5;
muscular_effort.hamLA5 = sum(LA5norm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.LA5;
muscular_effort.hamPO5 = sum(PO5norm.hamstrings_r_mtu_force.mean/BW)/1000*avgGC.PO5;

% gastroc activation / force
figure, plot(UN5norm.gastroc_r_mtu_force.mean/BW), hold on, plot(AN5norm.gastroc_r_mtu_force.mean/BW); plot(LA5norm.gastroc_r_mtu_force.mean/BW); plot(PO5norm.gastroc_r_mtu_force.mean/BW); title('right gastroc force'), legend('UN5','AN5','LA5','PO5');
muscular_effort.gasUN5 = sum(UN5norm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.UN5;
muscular_effort.gasAN5 = sum(AN5norm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.AN5;
muscular_effort.gasLA5 = sum(LA5norm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.LA5;
muscular_effort.gasPO5 = sum(PO5norm.gastroc_r_mtu_force.mean/BW)/1000*avgGC.PO5;

% quadricePO activation / force (vasti+rect_fem): 
figure, plot((UN5norm.vasti_r_mtu_force.mean+UN5norm.rect_fem_r_mtu_force.mean)/BW), hold on, plot((AN5norm.vasti_r_mtu_force.mean+AN5norm.rect_fem_r_mtu_force.mean)/BW); plot((LA5norm.vasti_r_mtu_force.mean+LA5norm.rect_fem_r_mtu_force.mean)/BW); plot((PO5norm.vasti_r_mtu_force.mean+PO5norm.rect_fem_r_mtu_force.mean)/BW); title('right quadricePO force'), legend('UN5','AN5','LA5','PO5');
muscular_effort.quadUN5 = sum((UN5norm.vasti_r_mtu_force.mean+UN5norm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.UN5;
muscular_effort.quadAN5 = sum((AN5norm.vasti_r_mtu_force.mean+AN5norm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.AN5;
muscular_effort.quadLA5 = sum((LA5norm.vasti_r_mtu_force.mean+LA5norm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.LA5;
muscular_effort.quadPO5 = sum((PO5norm.vasti_r_mtu_force.mean+PO5norm.rect_fem_r_mtu_force.mean)/BW)/1000*avgGC.PO5;

% % tib_ant activation / force
% figure, plot(UN5norm.tib_ant_r_mtu_force.mean), hold on, plot(AN5norm.tib_ant_r_mtu_force.mean); plot(LA5norm.tib_ant_r_mtu_force.mean); plot(PO5norm.tib_ant_r_mtu_force.mean); title('right tib_ant force'), legend('UN5','AN5','LA5','PO5');
% 
% % soleus activation / force
% figure, plot(UN5norm.soleus_r_mtu_force.mean), hold on, plot(AN5norm.soleus_r_mtu_force.mean); plot(LA5norm.soleus_r_mtu_force.mean); plot(PO5norm.soleus_r_mtu_force.mean); title('right soleus force'), legend('UN5','AN5','LA5','PO5');
% 
% % ilioPOoas activation / force
% figure, plot(UN5norm.ilioPOoas_r_mtu_force.mean), hold on, plot(AN5norm.ilioPOoas_r_mtu_force.mean); plot(LA5norm.ilioPOoas_r_mtu_force.mean); plot(PO5norm.ilioPOoas_r_mtu_force.mean); title('right ilioPOoas force'), legend('UN5','AN5','LA5','PO5');
% 
% % glut_max activation / force
% figure, plot(UN5norm.glut_max_r_mtu_force.mean), hold on, plot(AN5norm.glut_max_r_mtu_force.mean); plot(LA5norm.glut_max_r_mtu_force.mean); plot(PO5norm.glut_max_r_mtu_force.mean); title('right glut_max force'), legend('UN5','AN5','LA5','PO5');

% --- 3. [JOINT REACTION FORCES, INTERACTION FORCES] --- %

% KCF
figure, plot(UN5norm.knee_r_force.mean/BW), hold on, plot(AN5norm.knee_r_force.mean/BW); plot(LA5norm.knee_r_force.mean/BW); plot(PO5norm.knee_r_force.mean/BW); title('right KCF force'), legend('UN5','AN5','LA5','PO5');

% interaction forces
figure, plot(AN5norm.F_femur_r.mean/BW); hold on, plot(AN5norm.F_knee_r.mean/BW);
plot(LA5norm.F_femur1_r.mean/BW); 
plot(PO5norm.F_femur_r.mean/BW);
title('interactive forces'), legend('AN5 strap force', 'AN5 knee force', 'LA5 strap force', 'PO5 strap force'); xlim([0 300])

function KEMi = calculate_KEMi(torque, avgGC)

for i = 2 : length(torque)
    if torque(i-1) < 0 && torque(i) > 0
        startIdx = i;
    end
    if torque(i-1) > 0 && torque(i) < 0
        endIdx = i;
        break;
    end
end
KEMi = sum(torque(startIdx:endIdx)) * avgGC/length(torque);

end
