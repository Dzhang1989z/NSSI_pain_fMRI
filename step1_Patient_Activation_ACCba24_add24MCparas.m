clear all; clc; close all;

subjectNum = 43;
SubIdxArray = setdiff([1:subjectNum], [1 2 8 9 10 12 15 18 19 32]);  % remove subjs can not be used

%% loading ATLAS
% MaskIdxArray = {};
% for p = 1:length(SubIdxArray)  % now 4 subjects
%     if SubIdxArray(p) <10
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S0' num2str(SubIdxArray(p)) '\mask.nii']);
%     else
%         tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S' num2str(SubIdxArray(p)) '\mask.nii']);
%     end
%     img = double(tmp.img);
%     MaskIdxArray{p} = find(img==1);
% end

%% Use mid-insula
% MaskIdx = MaskIdxArray{1};
% for p = 2:length(SubIdxArray) 
%     MaskIdx = intersect(MaskIdx, MaskIdxArray{p});
% end
% 
% tmp = load_compressed_nii('./Patients/atlas/brodmann_LPI.nii.gz');
% img = tmp.img(1:3:end, 1:3:end, 1:3:end);      % 61x73x61
% % img = tmp.img;      % 61x73x61
% BA24_idx = find(img==24);
% BA32_idx = find(img==32);
% BA25_idx = find(img==25);
% 
% MaskIdx = intersect(MaskIdx, [BA24_idx]);

%% Sensory part
% SensoryPainArray = zeros(length(SubIdxArray), length(MaskIdx));  % 4x57088
% SensoryControlArray = zeros(length(SubIdxArray), length(MaskIdx));  % 4x57088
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
% save('./Patients/SensoryPainArray_ACCba24','SensoryPainArray');
% save('./Patients/SensoryControlArray_ACCba24','SensoryControlArray');

load('./Patients/SensoryPainArray_ACCba24.mat');
load('./Patients/SensoryControlArray_ACCba24.mat');
[H,P,CI,STATS] = ttest(SensoryPainArray-SensoryControlArray);  % SensoryPainArray: 20x428; SensoryControlArray: 20x428; 
SensoryArray_Patient = SensoryPainArray-SensoryControlArray;

Tvalue_Sensory = STATS.tstat;

% tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S01\con_0001.nii']);
% img = zeros(size(tmp.img));
% img(MaskIdx) = Tvalue_Sensory;
% tmp.img = img;
% save_untouch_nii(tmp, ['./Patients/SensoryPainMinusControl_Tvalue_ACCba24_add24MCparas_' num2str(length(SubIdxArray)) 'subs.nii']);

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
% save('./Patients/EmotionalPainArray_ACCba24','EmotionalPainArray');
% save('./Patients/EmotionalControlArray_ACCba24','EmotionalControlArray');

load('./Patients/EmotionalPainArray_ACCba24.mat');
load('./Patients/EmotionalControlArray_ACCba24.mat');

[H,P,CI,STATS] = ttest(EmotionalPainArray-EmotionalControlArray);  % EmotionalPainArray: 20x428; EmotionalControlArray: 20x428; 
EmotionalArray_Patient = EmotionalPainArray-EmotionalControlArray;

Tvalue_Emotional = STATS.tstat;

% tmp = load_untouch_nii(['.\Patients\1levelAnalysis_add24MCparas\S01\con_0001.nii']);
% img = zeros(size(tmp.img));
% img(MaskIdx) = Tvalue_Emotional;
% tmp.img = img;
% save_untouch_nii(tmp, ['./Patients/EmotionalPainMinusControl_Tvalue_ACCba24_add24MCparas_' num2str(length(SubIdxArray)) 'subs.nii']);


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

