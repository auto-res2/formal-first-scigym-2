import Spec
import Values
open Spec Values
open Lean Elab Term in
elab "proved% " theoremName:ident : term => do
  let name ← realizeGlobalConstNoOverloadWithInfo theoremName
  if (← collectAxioms name).contains ``sorryAx then throwError "{name} は証明されていない"
  return mkConst name
/-! 各命題の判定。parse_claims.py が生成する。手で編集しない。 -/
axiom R001_axiom : R001 artifact
axiom R003_axiom : R003 artifact verifiedCommit
axiom R004_axiom : R004 verifiedCommit
axiom R007_axiom : R007 artifact
axiom R008_axiom : R008 artifact
axiom R009_axiom : R009 artifact
axiom R010_axiom : R010 artifact
axiom R011_axiom : R011 artifact observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes
axiom R012_axiom : R012 observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes
axiom R018_axiom : R018 artifact
axiom R019_axiom : R019 artifact
axiom R020_axiom : R020 artifact observedLanguage observedDependencies observedGitDependencies observedSetupCommand observedCommand observedEnvironmentVariables
axiom R021_axiom : R021 observedLanguage observedDependencies observedGitDependencies observedSetupCommand observedCommand observedEnvironmentVariables
axiom R025_axiom : R025 artifact
axiom R026_axiom : R026 artifact downloaded
axiom R027_axiom : R027 downloaded
axiom R031_axiom : R031 artifact
axiom R032_axiom : R032 artifact observedInputReads observedAnswerReads observedDataWriters
axiom R033_axiom : R033 observedInputReads observedAnswerReads observedDataWriters
axiom R045_axiom : R045 artifact
axiom R046_axiom : R046 artifact downloadedModel
axiom R047_axiom : R047 downloadedModel
axiom R050_axiom : R050 artifact
axiom R051_axiom : R051 artifact
axiom R052_axiom : R052 artifact
axiom R053_axiom : R053 artifact
axiom R054_axiom : R054 artifact
axiom R055_axiom : R055 artifact
axiom R056_axiom : R056 artifact
axiom R057_axiom : R057 artifact
axiom R058_axiom : R058 artifact serverArchive serverCommand serverParallelism serverSampledUsage serverFinalMaxMemoryMebibytes loadedModelChecksum serverContextLength serverConcurrentRequestCount serverProcessedCount chatTemplateCheck responseTruncatedFlags responseCachedTokenCounts
axiom R059_axiom : R059 serverArchive serverCommand serverParallelism serverSampledUsage serverFinalMaxMemoryMebibytes loadedModelChecksum serverContextLength serverConcurrentRequestCount serverProcessedCount chatTemplateCheck responseTruncatedFlags responseCachedTokenCounts
axiom R073_axiom : R073
axiom R074_axiom : R074 artifact
axiom R075_axiom : R075 artifact
axiom R077_axiom : R077 artifact observedPromptWrites observedPromptReads observedResponseWrites observedConnections llmExchangeCheck responseSamplingSettings responseSeeds
axiom R078_axiom : R078 observedPromptWrites observedPromptReads observedResponseWrites observedConnections llmExchangeCheck responseSamplingSettings responseSeeds
axiom R102_axiom : R102 C08.value
axiom R105_axiom : R105 artifact
axiom R106_axiom : R106 artifact observedResponseReads observedSubmissionWrites submissionCheck
axiom R107_axiom : R107 observedResponseReads observedSubmissionWrites submissionCheck
axiom R121_axiom : R121 artifact
axiom R122_axiom : R122 artifact observedSubmissionReads observedScoreWrites evaluateCorrespondence scoreValues submissionEvaluatedFlags
axiom R123_axiom : R123 observedSubmissionReads observedScoreWrites evaluateCorrespondence scoreValues submissionEvaluatedFlags
axiom R137_axiom : R137 artifact
axiom R138_axiom : R138 artifact observedScoreReads observedOutputWriters outputMeanError experimentRunCount
axiom R139_axiom : R139 observedScoreReads observedOutputWriters outputMeanError experimentRunCount
axiom R150_axiom : R150 artifact
axiom R160_axiom : R160 C04.value
theorem R002_holds : R002 artifact downloadedArtifactDigest := by decide +kernel
theorem R005_holds : R005 L01.value verifiedCommit := by decide +kernel
theorem R006_holds : R006 declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification := by decide +kernel
theorem R013_holds : R013 C02.value observedEnvironment := by decide +kernel
theorem R014_holds : R014 C02.value configuredParallelism := by decide +kernel
theorem R015_holds : R015 sampledUsage configuredParallelism := by decide +kernel
theorem R016_holds : R016 sampledUsage finalMaxMemoryMebibytes := by decide +kernel
theorem R017_holds : R017 C02.value finalMaxMemoryMebibytes := by decide +kernel
theorem R022_holds : R022 C03.value observedLanguage observedDependencies := by decide +kernel
theorem R023_holds : R023 C03.value observedGitDependencies := by decide +kernel
theorem R024_holds : R024 C03.value observedSetupCommand observedCommand observedEnvironmentVariables := by decide +kernel
theorem R028_holds : R028 C04.value downloaded := by decide +kernel
theorem R029_holds : R029 C04.value downloaded := by decide +kernel
theorem R030_holds : R030 C04.value downloaded := by decide +kernel
theorem R034_holds : R034 readPartialSpecificationCheck := by decide +kernel
theorem R035_holds : R035 readPartialCodeLocationFound := by decide +kernel
theorem R036_holds : R036 readPartialTypeCheck := by decide +kernel
theorem R037_holds : R037 readPartialRangeCheck := by decide +kernel
theorem R038_holds : R038 readPartialConfigurationCheck := by decide +kernel
theorem R039_holds : R039 readPartialBehaviorCheck := by decide +kernel
theorem R040_holds : R040 readPartialCodeJudgement := by decide +kernel
theorem R041_holds : R041 C05.value observedInputReads := by decide +kernel
theorem R042_holds : R042 observedDataWriters := by decide +kernel
theorem R043_holds : R043 C05.value observedAnswerReads := by decide +kernel
theorem R048_holds : R048 C06.value downloadedModel := by decide +kernel
theorem R049_holds : R049 C06.value downloadedModel := by decide +kernel
theorem R060_holds : R060 C07.value serverArchive := by decide +kernel
theorem R061_holds : R061 C07.value serverCommand := by decide +kernel
theorem R062_holds : R062 C07.value serverParallelism := by decide +kernel
theorem R063_holds : R063 serverSampledUsage serverParallelism := by decide +kernel
theorem R064_holds : R064 serverSampledUsage serverFinalMaxMemoryMebibytes := by decide +kernel
theorem R065_fails : ¬ (R065 C07.value serverFinalMaxMemoryMebibytes) := by decide +kernel
theorem R066_holds : R066 loadedModelChecksum downloadedModel := by decide +kernel
theorem R067_holds : R067 chatTemplateCheck := by decide +kernel
theorem R068_holds : R068 C07.value serverContextLength := by decide +kernel
theorem R069_holds : R069 responseTruncatedFlags := by decide +kernel
theorem R070_holds : R070 C07.value serverConcurrentRequestCount := by decide +kernel
theorem R071_holds : R071 responseCachedTokenCounts := by decide +kernel
theorem R072_holds : R072 serverProcessedCount llmExchangeCheck := by decide +kernel
theorem R076_holds : R076 C08.value observedConnections := by decide +kernel
theorem R079_holds : R079 createPromptSpecificationCheck := by decide +kernel
theorem R080_holds : R080 createPromptCodeLocationFound := by decide +kernel
theorem R081_holds : R081 createPromptTypeCheck := by decide +kernel
theorem R082_holds : R082 createPromptRangeCheck := by decide +kernel
theorem R083_holds : R083 createPromptConfigurationCheck := by decide +kernel
theorem R084_holds : R084 createPromptBehaviorCheck := by decide +kernel
theorem R085_holds : R085 createPromptCodeJudgement := by decide +kernel
theorem R086_holds : R086 askSpecificationCheck := by decide +kernel
theorem R087_holds : R087 askCodeLocationFound := by decide +kernel
theorem R088_holds : R088 askTypeCheck := by decide +kernel
theorem R089_holds : R089 askRangeCheck := by decide +kernel
theorem R090_holds : R090 askConfigurationCheck := by decide +kernel
theorem R091_holds : R091 askBehaviorCheck := by decide +kernel
theorem R092_holds : R092 askCodeJudgement := by decide +kernel
theorem R093_holds : R093 C08.value observedPromptWrites := by decide +kernel
theorem R094_holds : R094 C08.value observedResponseWrites := by decide +kernel
theorem R095_holds : R095 C08.value llmExchangeCheck := by decide +kernel
theorem R096_holds : R096 C08.value observedPromptReads := by decide +kernel
theorem R097_holds : R097 llmExchangeCheck := by decide +kernel
theorem R098_holds : R098 llmExchangeCheck := by decide +kernel
theorem R099_holds : R099 C08.value llmExchangeCheck := by decide +kernel
theorem R100_holds : R100 C08.value responseSamplingSettings := by decide +kernel
theorem R101_holds : R101 C08.value responseSeeds := by decide +kernel
theorem R103_holds : R103 llmExchangeCheck := by decide +kernel
theorem R104_holds : R104 C08.value llmExchangeCheck := by decide +kernel
theorem R108_holds : R108 extractSpecificationCheck := by decide +kernel
theorem R109_holds : R109 extractCodeLocationFound := by decide +kernel
theorem R110_holds : R110 extractTypeCheck := by decide +kernel
theorem R111_holds : R111 extractRangeCheck := by decide +kernel
theorem R112_holds : R112 extractConfigurationCheck := by decide +kernel
theorem R113_holds : R113 extractBehaviorCheck := by decide +kernel
theorem R114_holds : R114 extractCodeJudgement := by decide +kernel
theorem R115_holds : R115 C09.value observedSubmissionWrites := by decide +kernel
theorem R116_holds : R116 C09.value observedResponseReads := by decide +kernel
theorem R117_holds : R117 llmExchangeCheck := by decide +kernel
theorem R118_holds : R118 submissionCheck := by decide +kernel
theorem R119_holds : R119 C09.value submissionCheck := by decide +kernel
theorem R120_holds : R120 llmExchangeCheck submissionCheck := by decide +kernel
theorem R124_holds : R124 evaluateSpecificationCheck := by decide +kernel
theorem R125_holds : R125 evaluateCodeLocationFound := by decide +kernel
theorem R126_holds : R126 evaluateTypeCheck := by decide +kernel
theorem R127_holds : R127 evaluateRangeCheck := by decide +kernel
theorem R128_holds : R128 evaluateConfigurationCheck := by decide +kernel
theorem R129_holds : R129 evaluateBehaviorCheck := by decide +kernel
theorem R130_holds : R130 evaluateCodeJudgement := by decide +kernel
theorem R131_holds : R131 C10.value observedScoreWrites := by decide +kernel
theorem R132_holds : R132 C10.value observedSubmissionReads := by decide +kernel
theorem R133_holds : R133 C10.value observedAnswerReads := by decide +kernel
theorem R134_holds : R134 C10.value evaluateCorrespondence := by decide +kernel
theorem R135_holds : R135 C10.value scoreValues submissionEvaluatedFlags := by decide +kernel
theorem R136_holds : R136 submissionCheck submissionEvaluatedFlags := by decide +kernel
theorem R140_holds : R140 meanSpecificationCheck := by decide +kernel
theorem R141_holds : R141 meanCodeLocationFound := by decide +kernel
theorem R142_holds : R142 meanTypeCheck := by decide +kernel
theorem R143_holds : R143 meanRangeCheck := by decide +kernel
theorem R144_holds : R144 meanConfigurationCheck := by decide +kernel
theorem R145_holds : R145 meanBehaviorCheck := by decide +kernel
theorem R146_holds : R146 meanCodeJudgement := by decide +kernel
theorem R147_holds : R147 C11.value observedScoreReads := by decide +kernel
theorem R148_holds : R148 C11.value experimentRunCount := by decide +kernel
theorem R149_holds : R149 C11.value scoreValues outputMeanError := by decide +kernel
theorem R151_holds : R151 C11.value observedOutputWriters := by decide +kernel
theorem R154_holds : R154 C12.value literatureCheck := by decide +kernel
theorem R155_holds : R155 C12.value literatureCheck := by decide +kernel
theorem R158_holds : R158 literatureCheck := by decide +kernel
theorem R159_holds : R159 C13.value literatureCheck := by decide +kernel
theorem L01_holds : L01 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification := ⟨R001_axiom, R002_holds, R003_axiom, R004_axiom, R005_holds, R006_holds⟩
theorem C02_holds : C02 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes := ⟨L01_holds, R007_axiom, R008_axiom, R009_axiom, R010_axiom, R011_axiom, R012_axiom, R013_holds, R014_holds, R015_holds, R016_holds, R017_holds⟩
theorem C03_holds : C03 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedLanguage observedDependencies observedGitDependencies observedSetupCommand observedCommand observedEnvironmentVariables := ⟨L01_holds, R018_axiom, R019_axiom, R020_axiom, R021_axiom, R022_holds, R023_holds, R024_holds⟩
theorem C04_holds : C04 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification downloaded := ⟨L01_holds, R025_axiom, R026_axiom, R027_axiom, R028_holds, R029_holds, R030_holds⟩
theorem C06_holds : C06 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification downloadedModel := ⟨L01_holds, R045_axiom, R046_axiom, R047_axiom, R048_holds, R049_holds⟩
theorem C07_fails : ¬ (C07 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification serverArchive serverCommand serverParallelism serverSampledUsage serverFinalMaxMemoryMebibytes loadedModelChecksum serverContextLength serverConcurrentRequestCount serverProcessedCount chatTemplateCheck responseTruncatedFlags responseCachedTokenCounts downloadedModel llmExchangeCheck) := fun h => by first | exact (proved% L01_fails) h.1 | exact (proved% R050_fails) h.2.1 | exact (proved% R051_fails) h.2.2.1 | exact (proved% R052_fails) h.2.2.2.1 | exact (proved% R053_fails) h.2.2.2.2.1 | exact (proved% R054_fails) h.2.2.2.2.2.1 | exact (proved% R055_fails) h.2.2.2.2.2.2.1 | exact (proved% R056_fails) h.2.2.2.2.2.2.2.1 | exact (proved% R057_fails) h.2.2.2.2.2.2.2.2.1 | exact (proved% R058_fails) h.2.2.2.2.2.2.2.2.2.1 | exact (proved% R059_fails) h.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R060_fails) h.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R061_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R062_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R063_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R064_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R065_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R066_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R067_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R068_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R069_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R070_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R071_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R072_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 | exact (proved% R073_fails) h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
theorem C08_holds : C08 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedConnections observedPromptWrites observedPromptReads observedResponseWrites llmExchangeCheck responseSamplingSettings responseSeeds createPromptSpecificationCheck createPromptCodeLocationFound createPromptTypeCheck createPromptRangeCheck createPromptConfigurationCheck createPromptBehaviorCheck createPromptCodeJudgement askSpecificationCheck askCodeLocationFound askTypeCheck askRangeCheck askConfigurationCheck askBehaviorCheck askCodeJudgement := ⟨L01_holds, R074_axiom, R075_axiom, R076_holds, R077_axiom, R078_axiom, R079_holds, R080_holds, R081_holds, R082_holds, R083_holds, R084_holds, R085_holds, R086_holds, R087_holds, R088_holds, R089_holds, R090_holds, R091_holds, R092_holds, R093_holds, R094_holds, R095_holds, R096_holds, R097_holds, R098_holds, R099_holds, R100_holds, R101_holds, R102_axiom, R103_holds, R104_holds⟩
theorem C09_holds : C09 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedResponseReads observedSubmissionWrites submissionCheck extractSpecificationCheck extractCodeLocationFound extractTypeCheck extractRangeCheck extractConfigurationCheck extractBehaviorCheck extractCodeJudgement llmExchangeCheck := ⟨L01_holds, R105_axiom, R106_axiom, R107_axiom, R108_holds, R109_holds, R110_holds, R111_holds, R112_holds, R113_holds, R114_holds, R115_holds, R116_holds, R117_holds, R118_holds, R119_holds, R120_holds⟩
theorem C10_holds : C10 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedSubmissionReads observedScoreWrites evaluateCorrespondence scoreValues submissionEvaluatedFlags evaluateSpecificationCheck evaluateCodeLocationFound evaluateTypeCheck evaluateRangeCheck evaluateConfigurationCheck evaluateBehaviorCheck evaluateCodeJudgement observedAnswerReads submissionCheck := ⟨L01_holds, R121_axiom, R122_axiom, R123_axiom, R124_holds, R125_holds, R126_holds, R127_holds, R128_holds, R129_holds, R130_holds, R131_holds, R132_holds, R133_holds, R134_holds, R135_holds, R136_holds⟩
theorem C11_holds : C11 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedScoreReads observedOutputWriters outputMeanError experimentRunCount meanSpecificationCheck meanCodeLocationFound meanTypeCheck meanRangeCheck meanConfigurationCheck meanBehaviorCheck meanCodeJudgement scoreValues := ⟨L01_holds, R137_axiom, R138_axiom, R139_axiom, R140_holds, R141_holds, R142_holds, R143_holds, R144_holds, R145_holds, R146_holds, R147_holds, R148_holds, R149_holds, R150_axiom, R151_holds⟩
theorem C13_holds : C13 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification literatureCheck := ⟨L01_holds, R158_holds, R159_holds⟩
theorem C14_holds : C14 artifact downloadedArtifactDigest verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification := ⟨L01_holds, R160_axiom⟩
