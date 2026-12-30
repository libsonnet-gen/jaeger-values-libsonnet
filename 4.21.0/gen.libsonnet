{
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  esIndexCleaner: {
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { esIndexCleaner+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Default: `""`
      withDigest(digest): { esIndexCleaner+: { image+: { digest: digest } } },
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { esIndexCleaner+: { image+: { pullPolicy: pullPolicy } } },
      withPullSecrets(pullSecrets): { esIndexCleaner+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { esIndexCleaner+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Default: `""`
      withRegistry(registry): { esIndexCleaner+: { image+: { registry: registry } } },
      // Default: `"jaegertracing/jaeger-es-index-cleaner"`
      withRepository(repository): { esIndexCleaner+: { image+: { repository: repository } } },
      // Default: `""`
      withTag(tag): { esIndexCleaner+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraConfigmapMounts(f): { esIndexCleaner+: { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { esIndexCleaner+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraSecretMounts(f): { esIndexCleaner+: { extraSecretMounts: std.map(f, super.extraSecretMounts) } },
    // Transforms each element using the function f.
    mapTolerations(f): { esIndexCleaner+: { tolerations: std.map(f, super.tolerations) } },
    podSecurityContext: {
      // Default: `1000`
      withRunAsUser(runAsUser): { esIndexCleaner+: { podSecurityContext+: { runAsUser: runAsUser } } },
    },
    securityContext: {
      // Default: `1000`
      withRunAsUser(runAsUser): { esIndexCleaner+: { securityContext+: { runAsUser: runAsUser } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { esIndexCleaner+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { esIndexCleaner+: { serviceAccount+: { annotations+: annotations } } },
      // Explicitly mounts the API credentials for the Service Account
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { esIndexCleaner+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Default: `true`
      withCreate(create): { esIndexCleaner+: { serviceAccount+: { create: create } } },
      withName(name): { esIndexCleaner+: { serviceAccount+: { name: name } } },
    },
    withAffinity(affinity): { esIndexCleaner+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { esIndexCleaner+: { affinity+: affinity } },
    withAnnotations(annotations): { esIndexCleaner+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { esIndexCleaner+: { annotations+: annotations } },
    withCmdlineParams(cmdlineParams): { esIndexCleaner+: { cmdlineParams: cmdlineParams } },
    // **Note:** This function merges passed data with existing values
    withCmdlineParamsMixin(cmdlineParams): { esIndexCleaner+: { cmdlineParams+: cmdlineParams } },
    // Default: `"Forbid"`
    withConcurrencyPolicy(concurrencyPolicy): { esIndexCleaner+: { concurrencyPolicy: concurrencyPolicy } },
    // Default: `false`
    withEnabled(enabled): { esIndexCleaner+: { enabled: enabled } },
    withExtraConfigmapMounts(extraConfigmapMounts): { esIndexCleaner+: { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraConfigmapMountsMixin(extraConfigmapMounts): { esIndexCleaner+: { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    withExtraEnv(extraEnv): { esIndexCleaner+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { esIndexCleaner+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraSecretMounts(extraSecretMounts): { esIndexCleaner+: { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraSecretMountsMixin(extraSecretMounts): { esIndexCleaner+: { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // Default: `3`
    withFailedJobsHistoryLimit(failedJobsHistoryLimit): { esIndexCleaner+: { failedJobsHistoryLimit: failedJobsHistoryLimit } },
    withImage(image): { esIndexCleaner+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { esIndexCleaner+: { image+: image } },
    withNodeSelector(nodeSelector): { esIndexCleaner+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { esIndexCleaner+: { nodeSelector+: nodeSelector } },
    // Default: `7`
    withNumberOfDays(numberOfDays): { esIndexCleaner+: { numberOfDays: numberOfDays } },
    withPodAnnotations(podAnnotations): { esIndexCleaner+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { esIndexCleaner+: { podAnnotations+: podAnnotations } },
    // Additional pod labels
    withPodLabels(podLabels): { esIndexCleaner+: { podLabels: podLabels } },
    // Additional pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { esIndexCleaner+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { esIndexCleaner+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { esIndexCleaner+: { podSecurityContext+: podSecurityContext } },
    withResources(resources): { esIndexCleaner+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { esIndexCleaner+: { resources+: resources } },
    // Default: `"55 23 * * *"`
    withSchedule(schedule): { esIndexCleaner+: { schedule: schedule } },
    withSecurityContext(securityContext): { esIndexCleaner+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { esIndexCleaner+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { esIndexCleaner+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { esIndexCleaner+: { serviceAccount+: serviceAccount } },
    // Default: `3`
    withSuccessfulJobsHistoryLimit(successfulJobsHistoryLimit): { esIndexCleaner+: { successfulJobsHistoryLimit: successfulJobsHistoryLimit } },
    withTolerations(tolerations): { esIndexCleaner+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { esIndexCleaner+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  esLookback: {
    // Helpers to construct a single item of `extraEnv`.
    extraEnv: {
      withName(name): { name: name },
      withValue(value): { value: value },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { esLookback+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Default: `""`
      withDigest(digest): { esLookback+: { image+: { digest: digest } } },
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { esLookback+: { image+: { pullPolicy: pullPolicy } } },
      withPullSecrets(pullSecrets): { esLookback+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { esLookback+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Default: `""`
      withRegistry(registry): { esLookback+: { image+: { registry: registry } } },
      // Default: `"jaegertracing/jaeger-es-rollover"`
      withRepository(repository): { esLookback+: { image+: { repository: repository } } },
      // Default: `""`
      withTag(tag): { esLookback+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraConfigmapMounts(f): { esLookback+: { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { esLookback+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraEnvByName(name, transformFunc): { esLookback+: { extraEnv: [if c.name == name then transformFunc(c) else c for c in super.extraEnv] } },
    // Transforms each element using the function f.
    mapExtraSecretMounts(f): { esLookback+: { extraSecretMounts: std.map(f, super.extraSecretMounts) } },
    // Transforms each element using the function f.
    mapTolerations(f): { esLookback+: { tolerations: std.map(f, super.tolerations) } },
    podSecurityContext: {
      // Default: `1000`
      withRunAsUser(runAsUser): { esLookback+: { podSecurityContext+: { runAsUser: runAsUser } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { esLookback+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { esLookback+: { serviceAccount+: { annotations+: annotations } } },
      // Explicitly mounts the API credentials for the Service Account
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { esLookback+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Default: `true`
      withCreate(create): { esLookback+: { serviceAccount+: { create: create } } },
      withName(name): { esLookback+: { serviceAccount+: { name: name } } },
    },
    withAffinity(affinity): { esLookback+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { esLookback+: { affinity+: affinity } },
    withAnnotations(annotations): { esLookback+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { esLookback+: { annotations+: annotations } },
    withCmdlineParams(cmdlineParams): { esLookback+: { cmdlineParams: cmdlineParams } },
    // **Note:** This function merges passed data with existing values
    withCmdlineParamsMixin(cmdlineParams): { esLookback+: { cmdlineParams+: cmdlineParams } },
    // Default: `"Forbid"`
    withConcurrencyPolicy(concurrencyPolicy): { esLookback+: { concurrencyPolicy: concurrencyPolicy } },
    // Default: `false`
    withEnabled(enabled): { esLookback+: { enabled: enabled } },
    withExtraConfigmapMounts(extraConfigmapMounts): { esLookback+: { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraConfigmapMountsMixin(extraConfigmapMounts): { esLookback+: { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    withExtraEnv(extraEnv): { esLookback+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { esLookback+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraSecretMounts(extraSecretMounts): { esLookback+: { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraSecretMountsMixin(extraSecretMounts): { esLookback+: { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // Default: `3`
    withFailedJobsHistoryLimit(failedJobsHistoryLimit): { esLookback+: { failedJobsHistoryLimit: failedJobsHistoryLimit } },
    withImage(image): { esLookback+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { esLookback+: { image+: image } },
    withNodeSelector(nodeSelector): { esLookback+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { esLookback+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { esLookback+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { esLookback+: { podAnnotations+: podAnnotations } },
    // Additional pod labels
    withPodLabels(podLabels): { esLookback+: { podLabels: podLabels } },
    // Additional pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { esLookback+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { esLookback+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { esLookback+: { podSecurityContext+: podSecurityContext } },
    withResources(resources): { esLookback+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { esLookback+: { resources+: resources } },
    // Default: `"5 0 * * *"`
    withSchedule(schedule): { esLookback+: { schedule: schedule } },
    withSecurityContext(securityContext): { esLookback+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { esLookback+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { esLookback+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { esLookback+: { serviceAccount+: serviceAccount } },
    // Default: `3`
    withSuccessfulJobsHistoryLimit(successfulJobsHistoryLimit): { esLookback+: { successfulJobsHistoryLimit: successfulJobsHistoryLimit } },
    withTolerations(tolerations): { esLookback+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { esLookback+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  esRollover: {
    // Helpers to construct a single item of `extraEnv`.
    extraEnv: {
      // Default: `"CONDITIONS"`
      withName(name): { name: name },
      // Default: `"{\"max_age\": \"1d\"}"`
      withValue(value): { value: value },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { esRollover+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Default: `""`
      withDigest(digest): { esRollover+: { image+: { digest: digest } } },
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { esRollover+: { image+: { pullPolicy: pullPolicy } } },
      withPullSecrets(pullSecrets): { esRollover+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { esRollover+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Default: `""`
      withRegistry(registry): { esRollover+: { image+: { registry: registry } } },
      // Default: `"jaegertracing/jaeger-es-rollover"`
      withRepository(repository): { esRollover+: { image+: { repository: repository } } },
      // Default: `""`
      withTag(tag): { esRollover+: { image+: { tag: tag } } },
    },
    initHook: {
      // Transforms each element using the function f.
      mapExtraEnv(f): { esRollover+: { initHook+: { extraEnv: std.map(f, super.extraEnv) } } },
      withAnnotations(annotations): { esRollover+: { initHook+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { esRollover+: { initHook+: { annotations+: annotations } } },
      withExtraEnv(extraEnv): { esRollover+: { initHook+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { esRollover+: { initHook+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      withPodAnnotations(podAnnotations): { esRollover+: { initHook+: { podAnnotations: podAnnotations } } },
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { esRollover+: { initHook+: { podAnnotations+: podAnnotations } } },
      withPodLabels(podLabels): { esRollover+: { initHook+: { podLabels: podLabels } } },
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { esRollover+: { initHook+: { podLabels+: podLabels } } },
      // Default: `120`
      withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { esRollover+: { initHook+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } } },
    },
    // Transforms each element using the function f.
    mapExtraConfigmapMounts(f): { esRollover+: { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { esRollover+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraEnvByName(name, transformFunc): { esRollover+: { extraEnv: [if c.name == name then transformFunc(c) else c for c in super.extraEnv] } },
    // Transforms each element using the function f.
    mapExtraSecretMounts(f): { esRollover+: { extraSecretMounts: std.map(f, super.extraSecretMounts) } },
    // Transforms each element using the function f.
    mapTolerations(f): { esRollover+: { tolerations: std.map(f, super.tolerations) } },
    podSecurityContext: {
      // Default: `1000`
      withRunAsUser(runAsUser): { esRollover+: { podSecurityContext+: { runAsUser: runAsUser } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { esRollover+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { esRollover+: { serviceAccount+: { annotations+: annotations } } },
      // Explicitly mounts the API credentials for the Service Account
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { esRollover+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Default: `true`
      withCreate(create): { esRollover+: { serviceAccount+: { create: create } } },
      withName(name): { esRollover+: { serviceAccount+: { name: name } } },
    },
    withAffinity(affinity): { esRollover+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { esRollover+: { affinity+: affinity } },
    withAnnotations(annotations): { esRollover+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { esRollover+: { annotations+: annotations } },
    withCmdlineParams(cmdlineParams): { esRollover+: { cmdlineParams: cmdlineParams } },
    // **Note:** This function merges passed data with existing values
    withCmdlineParamsMixin(cmdlineParams): { esRollover+: { cmdlineParams+: cmdlineParams } },
    // Default: `"Forbid"`
    withConcurrencyPolicy(concurrencyPolicy): { esRollover+: { concurrencyPolicy: concurrencyPolicy } },
    // This runs the es-rollover-hook that will fail if elasticsearch is not already up
    //
    // Default: `false`
    withEnabled(enabled): { esRollover+: { enabled: enabled } },
    withExtraConfigmapMounts(extraConfigmapMounts): { esRollover+: { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraConfigmapMountsMixin(extraConfigmapMounts): { esRollover+: { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    withExtraEnv(extraEnv): { esRollover+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { esRollover+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraSecretMounts(extraSecretMounts): { esRollover+: { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraSecretMountsMixin(extraSecretMounts): { esRollover+: { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // Default: `3`
    withFailedJobsHistoryLimit(failedJobsHistoryLimit): { esRollover+: { failedJobsHistoryLimit: failedJobsHistoryLimit } },
    withImage(image): { esRollover+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { esRollover+: { image+: image } },
    withInitHook(initHook): { esRollover+: { initHook: initHook } },
    // **Note:** This function merges passed data with existing values
    withInitHookMixin(initHook): { esRollover+: { initHook+: initHook } },
    withNodeSelector(nodeSelector): { esRollover+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { esRollover+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { esRollover+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { esRollover+: { podAnnotations+: podAnnotations } },
    // Additional pod labels
    withPodLabels(podLabels): { esRollover+: { podLabels: podLabels } },
    // Additional pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { esRollover+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { esRollover+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { esRollover+: { podSecurityContext+: podSecurityContext } },
    withResources(resources): { esRollover+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { esRollover+: { resources+: resources } },
    // Default: `"10 0 * * *"`
    withSchedule(schedule): { esRollover+: { schedule: schedule } },
    withSecurityContext(securityContext): { esRollover+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { esRollover+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { esRollover+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { esRollover+: { serviceAccount+: serviceAccount } },
    // Default: `3`
    withSuccessfulJobsHistoryLimit(successfulJobsHistoryLimit): { esRollover+: { successfulJobsHistoryLimit: successfulJobsHistoryLimit } },
    withTolerations(tolerations): { esRollover+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { esRollover+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  global: {
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  // ------------------------------------------------------------------------------ Jaeger Deployment Settings https://github.com/jaegertracing/jaeger/blob/main/cmd/jaeger/Dockerfile https://github.com/jaegertracing/jaeger/blob/main/cmd/jaeger/config.yaml ------------------------------------------------------------------------------
  jaeger: {
    httproute: {
      // Transforms each element using the function f.
      mapAdditionalRules(f): { jaeger+: { httproute+: { additionalRules: std.map(f, super.additionalRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { jaeger+: { httproute+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { jaeger+: { httproute+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { jaeger+: { httproute+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { jaeger+: { httproute+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // matches define conditions used to match incoming requests against the rule. Defaults to a PathPrefix "/" match (mirrors the Ingress behavior above).
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"/"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // additionalRules (templated) prepends custom HTTPRoute rules
      withAdditionalRules(additionalRules): { jaeger+: { httproute+: { additionalRules: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      // additionalRules (templated) prepends custom HTTPRoute rules
      //
      // **Note:** This function appends passed data to existing values
      withAdditionalRulesMixin(additionalRules): { jaeger+: { httproute+: { additionalRules+: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      withAnnotations(annotations): { jaeger+: { httproute+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { jaeger+: { httproute+: { annotations+: annotations } } },
      // HTTPRoute apiVersion (defaults to "gateway.networking.k8s.io/v1" when empty)
      //
      // Default: `""`
      withApiVersion(apiVersion): { jaeger+: { httproute+: { apiVersion: apiVersion } } },
      // Create an HTTPRoute (Gateway API) to expose the Jaeger Query UI (port 16686). Requires the Gateway API CRDs to be installed in the cluster.
      //
      // Default: `false`
      withEnabled(enabled): { jaeger+: { httproute+: { enabled: enabled } } },
      // filters applied to requests that match this rule
      withFilters(filters): { jaeger+: { httproute+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // filters applied to requests that match this rule
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { jaeger+: { httproute+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // hostnames matched against the HTTP Host header to select this route
      withHostnames(hostnames): { jaeger+: { httproute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // hostnames matched against the HTTP Host header to select this route
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { jaeger+: { httproute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // matches define conditions used to match incoming requests against the rule. Defaults to a PathPrefix "/" match (mirrors the Ingress behavior above).
      withMatches(matches): { jaeger+: { httproute+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // matches define conditions used to match incoming requests against the rule. Defaults to a PathPrefix "/" match (mirrors the Ingress behavior above).
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { jaeger+: { httproute+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // parentRefs reference the Gateway(s) this HTTPRoute is attached to
      withParentRefs(parentRefs): { jaeger+: { httproute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // parentRefs reference the Gateway(s) this HTTPRoute is attached to
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { jaeger+: { httproute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
    },
    // Number of old ReplicaSets to retain. Kubernetes defaults to 10 when unset.
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { jaeger+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Default: `""`
      withDigest(digest): { jaeger+: { image+: { digest: digest } } },
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { jaeger+: { image+: { pullPolicy: pullPolicy } } },
      withPullSecrets(pullSecrets): { jaeger+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { jaeger+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Default: `""`
      withRegistry(registry): { jaeger+: { image+: { registry: registry } } },
      // Default: `"jaegertracing/jaeger"`
      withRepository(repository): { jaeger+: { image+: { repository: repository } } },
      // Default: `""`
      withTag(tag): { jaeger+: { image+: { tag: tag } } },
    },
    ingress: {
      // For Kubernetes >= 1.18 you should specify the ingress-controller via the field ingressClassName See https://kubernetes.io/blog/2020/04/02/improvements-to-the-ingress-api-in-kubernetes-1.18/#specifying-the-class-of-an-ingress
      withAnnotations(annotations): { jaeger+: { ingress+: { annotations: annotations } } },
      // For Kubernetes >= 1.18 you should specify the ingress-controller via the field ingressClassName See https://kubernetes.io/blog/2020/04/02/improvements-to-the-ingress-api-in-kubernetes-1.18/#specifying-the-class-of-an-ingress
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { jaeger+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { jaeger+: { ingress+: { enabled: enabled } } },
      withLabels(labels): { jaeger+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { jaeger+: { ingress+: { labels+: labels } } },
      // Used to create an Ingress record. # Secrets must be manually created in the namespace.
      withPathType(pathType): { jaeger+: { ingress+: { pathType: pathType } } },
    },
    livenessProbe: {
      httpGet: {
        // Default: `"/status"`
        withPath(path): { jaeger+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `13133`
        withPort(port): { jaeger+: { livenessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTP"`
        withScheme(scheme): { jaeger+: { livenessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `5`
      withFailureThreshold(failureThreshold): { jaeger+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { jaeger+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { jaeger+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { jaeger+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `15`
      withPeriodSeconds(periodSeconds): { jaeger+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { jaeger+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { jaeger+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { jaeger+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { jaeger+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { jaeger+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { jaeger+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { jaeger+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadContraints(f): { jaeger+: { topologySpreadContraints: std.map(f, super.topologySpreadContraints) } },
    // Configure an OAuth2 Proxy sidecar for Query UI authentication
    oAuthSidecar: {
      // Transforms each element using the function f.
      mapArgs(f): { jaeger+: { oAuthSidecar+: { args: std.map(f, super.args) } } },
      // Transforms each element using the function f.
      mapExtraConfigmapMounts(f): { jaeger+: { oAuthSidecar+: { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) } } },
      // Transforms each element using the function f.
      mapExtraSecretMounts(f): { jaeger+: { oAuthSidecar+: { extraSecretMounts: std.map(f, super.extraSecretMounts) } } },
      withArgs(args): { jaeger+: { oAuthSidecar+: { args: if std.isArray(v=args) then args else [args] } } },
      // **Note:** This function appends passed data to existing values
      withArgsMixin(args): { jaeger+: { oAuthSidecar+: { args+: if std.isArray(v=args) then args else [args] } } },
      // Default: `4180`
      withContainerPort(containerPort): { jaeger+: { oAuthSidecar+: { containerPort: containerPort } } },
      // Default: `false`
      withEnabled(enabled): { jaeger+: { oAuthSidecar+: { enabled: enabled } } },
      withExtraConfigmapMounts(extraConfigmapMounts): { jaeger+: { oAuthSidecar+: { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraConfigmapMountsMixin(extraConfigmapMounts): { jaeger+: { oAuthSidecar+: { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } } },
      withExtraSecretMounts(extraSecretMounts): { jaeger+: { oAuthSidecar+: { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraSecretMountsMixin(extraSecretMounts): { jaeger+: { oAuthSidecar+: { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } } },
      // Default: `"quay.io/oauth2-proxy/oauth2-proxy:v7.15.6"`
      withImage(image): { jaeger+: { oAuthSidecar+: { image: image } } },
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { jaeger+: { oAuthSidecar+: { pullPolicy: pullPolicy } } },
      withResources(resources): { jaeger+: { oAuthSidecar+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { jaeger+: { oAuthSidecar+: { resources+: resources } } },
      withSecurityContext(securityContext): { jaeger+: { oAuthSidecar+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { jaeger+: { oAuthSidecar+: { securityContext+: securityContext } } },
    },
    podAnnotations: {
      // Default: `"8888"`
      withPrometheusIoPort(prometheusIoPort): { jaeger+: { podAnnotations+: { 'prometheus.io/port': prometheusIoPort } } },
      // Default: `"true"`
      withPrometheusIoScrape(prometheusIoScrape): { jaeger+: { podAnnotations+: { 'prometheus.io/scrape': prometheusIoScrape } } },
    },
    podSecurityContext: {
      // Default: `10001`
      withFsGroup(fsGroup): { jaeger+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Default: `10001`
      withRunAsGroup(runAsGroup): { jaeger+: { podSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `10001`
      withRunAsUser(runAsUser): { jaeger+: { podSecurityContext+: { runAsUser: runAsUser } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/status"`
        withPath(path): { jaeger+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `13133`
        withPort(port): { jaeger+: { readinessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTP"`
        withScheme(scheme): { jaeger+: { readinessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { jaeger+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { jaeger+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { jaeger+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `1`
      withInitialDelaySeconds(initialDelaySeconds): { jaeger+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { jaeger+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { jaeger+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { jaeger+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { jaeger+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { jaeger+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { jaeger+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { jaeger+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { jaeger+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withLabels(labels): { jaeger+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { jaeger+: { service+: { labels+: labels } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { jaeger+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { jaeger+: { serviceAccount+: { annotations+: annotations } } },
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { jaeger+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
    },
    withAffinity(affinity): { jaeger+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { jaeger+: { affinity+: affinity } },
    // command line arguments / CLI flags See https://www.jaegertracing.io/docs/cli/
    withArgs(args): { jaeger+: { args: if std.isArray(v=args) then args else [args] } },
    // command line arguments / CLI flags See https://www.jaegertracing.io/docs/cli/
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { jaeger+: { args+: if std.isArray(v=args) then args else [args] } },
    // Default: `true`
    withEnabled(enabled): { jaeger+: { enabled: enabled } },
    withExtraEnv(extraEnv): { jaeger+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { jaeger+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraVolumeMounts(extraVolumeMounts): { jaeger+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { jaeger+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { jaeger+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { jaeger+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withHttproute(httproute): { jaeger+: { httproute: httproute } },
    // **Note:** This function merges passed data with existing values
    withHttprouteMixin(httproute): { jaeger+: { httproute+: httproute } },
    // Number of old ReplicaSets to retain. Kubernetes defaults to 10 when unset.
    withImage(image): { jaeger+: { image: image } },
    // Number of old ReplicaSets to retain. Kubernetes defaults to 10 when unset.
    //
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { jaeger+: { image+: image } },
    withIngress(ingress): { jaeger+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { jaeger+: { ingress+: ingress } },
    withLivenessProbe(livenessProbe): { jaeger+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { jaeger+: { livenessProbe+: livenessProbe } },
    withNodeSelector(nodeSelector): { jaeger+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { jaeger+: { nodeSelector+: nodeSelector } },
    // Configure an OAuth2 Proxy sidecar for Query UI authentication
    withOAuthSidecar(oAuthSidecar): { jaeger+: { oAuthSidecar: oAuthSidecar } },
    // Configure an OAuth2 Proxy sidecar for Query UI authentication
    //
    // **Note:** This function merges passed data with existing values
    withOAuthSidecarMixin(oAuthSidecar): { jaeger+: { oAuthSidecar+: oAuthSidecar } },
    withPodAnnotations(podAnnotations): { jaeger+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { jaeger+: { podAnnotations+: podAnnotations } },
    withPodSecurityContext(podSecurityContext): { jaeger+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { jaeger+: { podSecurityContext+: podSecurityContext } },
    withReadinessProbe(readinessProbe): { jaeger+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { jaeger+: { readinessProbe+: readinessProbe } },
    // Default: `1`
    withReplicas(replicas): { jaeger+: { replicas: replicas } },
    withSecurityContext(securityContext): { jaeger+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { jaeger+: { securityContext+: securityContext } },
    withService(service): { jaeger+: { service: service } },
    withServiceAccount(serviceAccount): { jaeger+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { jaeger+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { jaeger+: { service+: service } },
    withStartupProbe(startupProbe): { jaeger+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { jaeger+: { startupProbe+: startupProbe } },
    withTolerations(tolerations): { jaeger+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { jaeger+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withTopologySpreadContraints(topologySpreadContraints): { jaeger+: { topologySpreadContraints: if std.isArray(v=topologySpreadContraints) then topologySpreadContraints else [topologySpreadContraints] } },
    // **Note:** This function appends passed data to existing values
    withTopologySpreadContraintsMixin(topologySpreadContraints): { jaeger+: { topologySpreadContraints+: if std.isArray(v=topologySpreadContraints) then topologySpreadContraints else [topologySpreadContraints] } },
  },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  networkPolicy: {
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
  },
  // https://github.com/jaegertracing/spark-dependencies
  spark: {
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { spark+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Default: `""`
      withDigest(digest): { spark+: { image+: { digest: digest } } },
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { spark+: { image+: { pullPolicy: pullPolicy } } },
      withPullSecrets(pullSecrets): { spark+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { spark+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Default: `""`
      withRegistry(registry): { spark+: { image+: { registry: registry } } },
      // Default: `"jaegertracing/spark-dependencies"`
      withRepository(repository): { spark+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { spark+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraConfigmapMounts(f): { spark+: { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { spark+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraSecretMounts(f): { spark+: { extraSecretMounts: std.map(f, super.extraSecretMounts) } },
    // Transforms each element using the function f.
    mapTolerations(f): { spark+: { tolerations: std.map(f, super.tolerations) } },
    serviceAccount: {
      withAnnotations(annotations): { spark+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { spark+: { serviceAccount+: { annotations+: annotations } } },
      // Explicitly mounts the API credentials for the Service Account
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { spark+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Default: `true`
      withCreate(create): { spark+: { serviceAccount+: { create: create } } },
      withName(name): { spark+: { serviceAccount+: { name: name } } },
    },
    withAffinity(affinity): { spark+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { spark+: { affinity+: affinity } },
    withAnnotations(annotations): { spark+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { spark+: { annotations+: annotations } },
    withCmdlineParams(cmdlineParams): { spark+: { cmdlineParams: cmdlineParams } },
    // **Note:** This function merges passed data with existing values
    withCmdlineParamsMixin(cmdlineParams): { spark+: { cmdlineParams+: cmdlineParams } },
    // Default: `"Forbid"`
    withConcurrencyPolicy(concurrencyPolicy): { spark+: { concurrencyPolicy: concurrencyPolicy } },
    // Default: `false`
    withEnabled(enabled): { spark+: { enabled: enabled } },
    withExtraConfigmapMounts(extraConfigmapMounts): { spark+: { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraConfigmapMountsMixin(extraConfigmapMounts): { spark+: { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    // spark env var values at https://github.com/jaegertracing/spark-dependencies/blob/main/jaeger-spark-dependencies-elasticsearch/src/main/java/io/jaegertracing/spark/dependencies/elastic/ElasticsearchDependenciesJob.java ES_NODES, ES_USERNAME, ES_PASSWORD are set via elasticsearch.env helper which uses storage.elasticsearch
    withExtraEnv(extraEnv): { spark+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // spark env var values at https://github.com/jaegertracing/spark-dependencies/blob/main/jaeger-spark-dependencies-elasticsearch/src/main/java/io/jaegertracing/spark/dependencies/elastic/ElasticsearchDependenciesJob.java ES_NODES, ES_USERNAME, ES_PASSWORD are set via elasticsearch.env helper which uses storage.elasticsearch
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { spark+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraSecretMounts(extraSecretMounts): { spark+: { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraSecretMountsMixin(extraSecretMounts): { spark+: { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // Default: `5`
    withFailedJobsHistoryLimit(failedJobsHistoryLimit): { spark+: { failedJobsHistoryLimit: failedJobsHistoryLimit } },
    withImage(image): { spark+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { spark+: { image+: image } },
    withNodeSelector(nodeSelector): { spark+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { spark+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { spark+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { spark+: { podAnnotations+: podAnnotations } },
    // Additional pod labels
    withPodLabels(podLabels): { spark+: { podLabels: podLabels } },
    // Additional pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { spark+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { spark+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { spark+: { podSecurityContext+: podSecurityContext } },
    withResources(resources): { spark+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { spark+: { resources+: resources } },
    // Default: `"49 23 * * *"`
    withSchedule(schedule): { spark+: { schedule: schedule } },
    withSecurityContext(securityContext): { spark+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { spark+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { spark+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { spark+: { serviceAccount+: serviceAccount } },
    // Default: `5`
    withSuccessfulJobsHistoryLimit(successfulJobsHistoryLimit): { spark+: { successfulJobsHistoryLimit: successfulJobsHistoryLimit } },
    withTolerations(tolerations): { spark+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { spark+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  // ------------------------------------------------------------------------------ Storage Connection Settings ------------------------------------------------------------------------------ These settings configure spark and es-maintenance templates. ------------------------------------------------------------------------------
  storage: {
    // Cassandra connection settings (for external Cassandra or customizing provisioned)
    cassandra: {
      // Transforms each element using the function f.
      mapExtraEnv(f): { storage+: { cassandra+: { extraEnv: std.map(f, super.extraEnv) } } },
      tls: {
        // Default: `false`
        withEnabled(enabled): { storage+: { cassandra+: { tls+: { enabled: enabled } } } },
        // Default: `"cassandra-tls-secret"`
        withSecretName(secretName): { storage+: { cassandra+: { tls+: { secretName: secretName } } } },
      },
      // Cassandra related cmd line opts to be configured on the concerned components
      withCmdlineParams(cmdlineParams): { storage+: { cassandra+: { cmdlineParams: cmdlineParams } } },
      // Cassandra related cmd line opts to be configured on the concerned components
      //
      // **Note:** This function merges passed data with existing values
      withCmdlineParamsMixin(cmdlineParams): { storage+: { cassandra+: { cmdlineParams+: cmdlineParams } } },
      // Use existing secret (ignores previous password) Cassandra related env vars to be configured on the concerned components
      withExtraEnv(extraEnv): { storage+: { cassandra+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // Use existing secret (ignores previous password) Cassandra related env vars to be configured on the concerned components
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { storage+: { cassandra+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // Default: `"cassandra"`
      withHost(host): { storage+: { cassandra+: { host: host } } },
      // Default: `"jaeger_v1_test"`
      withKeyspace(keyspace): { storage+: { cassandra+: { keyspace: keyspace } } },
      // Default: `"password"`
      withPassword(password): { storage+: { cassandra+: { password: password } } },
      // Default: `9042`
      withPort(port): { storage+: { cassandra+: { port: port } } },
      withTls(tls): { storage+: { cassandra+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { storage+: { cassandra+: { tls+: tls } } },
      // Default: `true`
      withUsePassword(usePassword): { storage+: { cassandra+: { usePassword: usePassword } } },
      // Default: `"user"`
      withUser(user): { storage+: { cassandra+: { user: user } } },
    },
    // Elasticsearch connection settings (see the 'userconfig' section at the top of this file). The settings below are only used by the ES maintenance jobs (esIndexCleaner, esRollover, esLookback) via the elasticsearch.env helper.
    elasticsearch: {
      tls: {
        // Default: `false`
        withEnabled(enabled): { storage+: { elasticsearch+: { tls+: { enabled: enabled } } } },
        // Default: `""`
        withMountPath(mountPath): { storage+: { elasticsearch+: { tls+: { mountPath: mountPath } } } },
        // Default: `""`
        withSecretName(secretName): { storage+: { elasticsearch+: { tls+: { secretName: secretName } } } },
        // Default: `""`
        withSubPath(subPath): { storage+: { elasticsearch+: { tls+: { subPath: subPath } } } },
      },
      // Name of existing secret to use for Elasticsearch credentials (overrides previous user and password)
      //
      // Default: `""`
      withExistingSecret(existingSecret): { storage+: { elasticsearch+: { existingSecret: existingSecret } } },
      // Default: `"password"`
      withExistingSecretPasswordKey(existingSecretPasswordKey): { storage+: { elasticsearch+: { existingSecretPasswordKey: existingSecretPasswordKey } } },
      // Default: `"username"`
      withExistingSecretUsernameKey(existingSecretUsernameKey): { storage+: { elasticsearch+: { existingSecretUsernameKey: existingSecretUsernameKey } } },
      withTls(tls): { storage+: { elasticsearch+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { storage+: { elasticsearch+: { tls+: tls } } },
      // Default: `"http://elasticsearch-master:9200"`
      withUrl(url): { storage+: { elasticsearch+: { url: url } } },
    },
    // OpenSearch connection settings (see the 'userconfig' section at the top of this file). The settings below are only used by the spark job via the opensearch.env helper. Other configuration parameters like JAVA_OPTS, OS_NODES_WAN_ONLY, OS_INDEX_PREFIX, OS_INDEX_DATE_SEPARATOR, OS_TIME_RANGE etc. should be passed via spark.extraEnv
    opensearch: {
      // Name of existing secret to use for Opensearch credentials (overrides previous user and password)
      //
      // Default: `""`
      withExistingSecret(existingSecret): { storage+: { opensearch+: { existingSecret: existingSecret } } },
      // Default: `"password"`
      withExistingSecretPasswordKey(existingSecretPasswordKey): { storage+: { opensearch+: { existingSecretPasswordKey: existingSecretPasswordKey } } },
      // Default: `"username"`
      withExistingSecretUsernameKey(existingSecretUsernameKey): { storage+: { opensearch+: { existingSecretUsernameKey: existingSecretUsernameKey } } },
      // Default: `"http://opensearch-master:9200"`
      withUrl(url): { storage+: { opensearch+: { url: url } } },
    },
    // Cassandra connection settings (for external Cassandra or customizing provisioned)
    withCassandra(cassandra): { storage+: { cassandra: cassandra } },
    // Cassandra connection settings (for external Cassandra or customizing provisioned)
    //
    // **Note:** This function merges passed data with existing values
    withCassandraMixin(cassandra): { storage+: { cassandra+: cassandra } },
    // Elasticsearch connection settings (see the 'userconfig' section at the top of this file). The settings below are only used by the ES maintenance jobs (esIndexCleaner, esRollover, esLookback) via the elasticsearch.env helper.
    withElasticsearch(elasticsearch): { storage+: { elasticsearch: elasticsearch } },
    // Elasticsearch connection settings (see the 'userconfig' section at the top of this file). The settings below are only used by the ES maintenance jobs (esIndexCleaner, esRollover, esLookback) via the elasticsearch.env helper.
    //
    // **Note:** This function merges passed data with existing values
    withElasticsearchMixin(elasticsearch): { storage+: { elasticsearch+: elasticsearch } },
    // OpenSearch connection settings (see the 'userconfig' section at the top of this file). The settings below are only used by the spark job via the opensearch.env helper. Other configuration parameters like JAVA_OPTS, OS_NODES_WAN_ONLY, OS_INDEX_PREFIX, OS_INDEX_DATE_SEPARATOR, OS_TIME_RANGE etc. should be passed via spark.extraEnv
    withOpensearch(opensearch): { storage+: { opensearch: opensearch } },
    // OpenSearch connection settings (see the 'userconfig' section at the top of this file). The settings below are only used by the spark job via the opensearch.env helper. Other configuration parameters like JAVA_OPTS, OS_NODES_WAN_ONLY, OS_INDEX_PREFIX, OS_INDEX_DATE_SEPARATOR, OS_TIME_RANGE etc. should be passed via spark.extraEnv
    //
    // **Note:** This function merges passed data with existing values
    withOpensearchMixin(opensearch): { storage+: { opensearch+: opensearch } },
    // allowed values (cassandra, elasticsearch, opensearch)
    //
    // Default: `"elasticsearch"`
    withType(type): { storage+: { type: type } },
  },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all resources
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Labels to add to all deployed resources
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withEsIndexCleaner(esIndexCleaner): { esIndexCleaner: esIndexCleaner },
  // **Note:** This function merges passed data with existing values
  withEsIndexCleanerMixin(esIndexCleaner): { esIndexCleaner+: esIndexCleaner },
  withEsLookback(esLookback): { esLookback: esLookback },
  // **Note:** This function merges passed data with existing values
  withEsLookbackMixin(esLookback): { esLookback+: esLookback },
  withEsRollover(esRollover): { esRollover: esRollover },
  // **Note:** This function merges passed data with existing values
  withEsRolloverMixin(esRollover): { esRollover+: esRollover },
  // Array with extra yaml objects to install alongside the chart. Values are evaluated as a template.
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Array with extra yaml objects to install alongside the chart. Values are evaluated as a template.
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // ------------------------------------------------------------------------------ Jaeger Deployment Settings https://github.com/jaegertracing/jaeger/blob/main/cmd/jaeger/Dockerfile https://github.com/jaegertracing/jaeger/blob/main/cmd/jaeger/config.yaml ------------------------------------------------------------------------------
  withJaeger(jaeger): { jaeger: jaeger },
  // ------------------------------------------------------------------------------ Jaeger Deployment Settings https://github.com/jaegertracing/jaeger/blob/main/cmd/jaeger/Dockerfile https://github.com/jaegertracing/jaeger/blob/main/cmd/jaeger/config.yaml ------------------------------------------------------------------------------
  //
  // **Note:** This function merges passed data with existing values
  withJaegerMixin(jaeger): { jaeger+: jaeger },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // https://github.com/jaegertracing/spark-dependencies
  withSpark(spark): { spark: spark },
  // https://github.com/jaegertracing/spark-dependencies
  //
  // **Note:** This function merges passed data with existing values
  withSparkMixin(spark): { spark+: spark },
  // ------------------------------------------------------------------------------ Storage Connection Settings ------------------------------------------------------------------------------ These settings configure spark and es-maintenance templates. ------------------------------------------------------------------------------
  withStorage(storage): { storage: storage },
  // ------------------------------------------------------------------------------ Storage Connection Settings ------------------------------------------------------------------------------ These settings configure spark and es-maintenance templates. ------------------------------------------------------------------------------
  //
  // **Note:** This function merges passed data with existing values
  withStorageMixin(storage): { storage+: storage },
  // Overrides the image tag where default is the chart appVersion.
  //
  // Default: `""`
  withTag(tag): { tag: tag },
  // User provided ui config: see https://www.jaegertracing.io/docs/latest/deployment/frontend-ui/#configuration for more examples and settings
  withUiconfig(uiconfig): { uiconfig: uiconfig },
  // User provided config to override the config completely There are several examples at https://github.com/jaegertracing/jaeger/tree/main/cmd/jaeger
  withUserconfig(userconfig): { userconfig: userconfig },
}
