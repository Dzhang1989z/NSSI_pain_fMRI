clear all; clc; close all;

subjectNum = 43;
SubIdxArray = setdiff([1:subjectNum], [1 2 8 9 10 12 15 18 19 32]);  % remove subjs can not be used

%% loading ATLAS
MaskIdxArray = {};
% for p = 1:length(SubIdxArray)  % now 4 subjects
%     if SubIdxArray(p) <10
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S0' num2str(SubIdxArray(p)) '\mask.nii']);
%     else
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S' num2str(SubIdxArray(p)) '\mask.nii']);
%     end
%     img = double(tmp.img);
%     MaskIdxArray{p} = find(img==1);
% end

%% Use front-insula
% MaskIdx = MaskIdxArray{1};
% for p = 2:length(SubIdxArray) 
%     MaskIdx = intersect(MaskIdx, MaskIdxArray{p});
% end
% 
% tmp = load_untouch_nii('./Patients/atlas/Hammers_mith-n30r95-maxprob-MNI152-SPM8/Insula_gm_forHammers_mith-n30r95.nii');
% img = tmp.img;
% ASG_idx = find(img==2);
% MSG_idx = find(img==3);
% AIG_idx = find(img==5);
% 
% MaskIdx = intersect(MaskIdx, [ASG_idx; AIG_idx]);

%% Sensory part
% loading part 
% SensoryPainArray = zeros(length(SubIdxArray), length(MaskIdx)); 
% SensoryControlArray = zeros(length(SubIdxArray), length(MaskIdx)); 
% 
% for p = 1:length(SubIdxArray)  % now 4 subjects
%     if SubIdxArray(p) <10
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S0' num2str(SubIdxArray(p)) '\con_0001.nii']);
%     else
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S' num2str(SubIdxArray(p)) '\con_0001.nii']);
%     end
%     img = tmp.img;
%     SensoryPainArray(p,:) = img(MaskIdx);
%     
%     if SubIdxArray(p) <10
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S0' num2str(SubIdxArray(p)) '\con_0003.nii']);
%     else
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S' num2str(SubIdxArray(p)) '\con_0003.nii']);
%     end
%     img = tmp.img;
%     SensoryControlArray(p,:) = img(MaskIdx);   
% end
% save('./Patients/SensoryPainArray_AI','./Patients/SensoryPainArray');
% save('./Patients/SensoryControlArray_AI','SensoryControlArray');

load('./Patients/SensoryPainArray_AI.mat');
load('./Patients/SensoryControlArray_AI.mat');

[H,P,CI,STATS] = ttest(SensoryPainArray-SensoryControlArray);  % SensoryPainArray: 20x428; SensoryControlArray: 20x428; 
SensoryArray_Patient = SensoryPainArray-SensoryControlArray;

Tvalue_Sensory = STATS.tstat;

% tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S01\con_0001.nii']);
% img = zeros(size(tmp.img));
% img(MaskIdx) = Tvalue_Sensory;
% tmp.img = img;
% save_untouch_nii(tmp, ['./Patients/SensoryPainMinusControl_Tvalue_FrontInsula_add24MCparas_' num2str(length(SubIdxArray)) 'subs.nii']);

%% Emotional part
% EmotionalPainArray = zeros(length(SubIdxArray), length(MaskIdx));  % 4x57088
% EmotionalControlArray = zeros(length(SubIdxArray), length(MaskIdx));  % 4x57088
% 
% for p = 1:length(SubIdxArray)  % now 4 subjects
%     if SubIdxArray(p) <10
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S0' num2str(SubIdxArray(p)) '\con_0002.nii']);
%     else
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S' num2str(SubIdxArray(p)) '\con_0002.nii']);
%     end
%     img = tmp.img;
%     EmotionalPainArray(p,:) = img(MaskIdx);
%     
%     if SubIdxArray(p) <10
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S0' num2str(SubIdxArray(p)) '\con_0004.nii']);
%     else
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S' num2str(SubIdxArray(p)) '\con_0004.nii']);
%     end
%     img = tmp.img;
%     EmotionalControlArray(p,:) = img(MaskIdx);   
% end
% save('./Patients/EmotionalPainArray_AI','EmotionalPainArray');
% save('./Patients/EmotionalControlArray_AI','EmotionalControlArray');

load('./Patients/EmotionalPainArray_AI.mat');
load('./Patients/EmotionalControlArray_AI.mat');

[H,P,CI,STATS] = ttest(EmotionalPainArray-EmotionalControlArray);  % EmotionalPainArray: 20x428; EmotionalControlArray: 20x428; 
EmotionalArray_Patient = EmotionalPainArray-EmotionalControlArray;

Tvalue_Emotional = STATS.tstat;

% tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S01\con_0001.nii']);
% img = zeros(size(tmp.img));
% img(MaskIdx) = Tvalue_Emotional;
% tmp.img = img;
% save_untouch_nii(tmp, ['./Patients/EmotionalPainMinusControl_Tvalue_FrontInsula_add24MCparas_' num2str(length(SubIdxArray)) 'subs.nii']);


%% 
[RHO,PVAL] = corr(Tvalue_Sensory', Tvalue_Emotional');
RHO

figure(1)
plot(Tvalue_Sensory, Tvalue_Emotional, 'ro');
xlabel('Sensory t value')
ylabel('Emotional t value')
hold on; 
plot([-5 5], [0 0], 'k--')
hold on; 
plot([0 0], [-5 5], 'k--')
hold on; 
plot([-5 5], [-5 5], 'k--')

%%
