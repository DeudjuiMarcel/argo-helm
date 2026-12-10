{{/*
Fonctions réutilisables ("named templates") du chart.
On les appelle avec : {{ include "vitrine.xxx" . }}
*/}}

{{/* Nom des objets : le nom de la release (ex. vitrine-dev) */}}
{{- define "vitrine.fullname" -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/* Image complète : repository:tag (tag par défaut = appVersion-alpine) */}}
{{- define "vitrine.image" -}}
{{- $tag := .Values.image.tag | default (printf "%s-alpine" .Chart.AppVersion) -}}
{{- printf "%s:%s" .Values.image.repository $tag -}}
{{- end -}}

{{/* Labels communs à tous les objets */}}
{{- define "vitrine.labels" -}}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{ include "vitrine.selectorLabels" . }}
{{- end -}}

{{/* Labels utilisés par le selector du Deployment et du Service */}}
{{- define "vitrine.selectorLabels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}