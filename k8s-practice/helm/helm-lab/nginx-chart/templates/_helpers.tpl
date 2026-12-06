{{/*
Expand the name of the chart.
*/}}
{{- define "nginx-web.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "nginx-web.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "nginx-web.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "nginx-web.labels" -}}
app.kubernetes.io/name: {{ include "nginx-web.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
environment: {{ .Values.config.environment | quote }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "nginx-web.selectorLabels" -}}
app.kubernetes.io/name: {{ include "nginx-web.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}