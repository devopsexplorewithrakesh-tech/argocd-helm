{{/*
To declare custom names to create Objects on k8s cluster through template file
*/}}
{{- define "name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
To define fullname for the Objects created on k8s cluster through template files
*/}}
{{- define "fullname" -}}
{{- $name := default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "mysql.common.matchLabels" -}}
toolversion: "{{ .Capabilities.HelmVersion.Version }}"
revision: "{{ .Release.Revision }}"
environment: production
{{- end -}}

{{- define "mysql.persistentvolume.matchLabels" -}}
volumetype: hostpath
{{ include "mysql.common.matchLabels" . }}
{{- end -}}


{{- define "mysql.secret.matchLabels" -}}
type: admincredntials 
app: mysql
{{ include "mysql.common.matchLabels" . }}
{{- end -}}

{{- define "mysql.service.matchLabels" -}}
type: sql 
app: mysql
{{ include "mysql.common.matchLabels" . }}
{{- end -}}

{{- define "mysql.statefulset.matchLabels" -}}
type: releationaldatabase
component: mysql
{{ include "mysql.common.matchLabels" . }}
{{- end -}}

{{- define "mysql.podSelectorLabels" -}}
app.kubernetes.io/name: mysql
environment: production
type: database
{{- end -}}

{{/*
Define Nginx namespace template to create Objects on specific namespace
as per target environment
*/}}
{{- define "mysql.namespace" -}}
{{- if .Values.secrets.enabled -}}
{{ printf "namespace: %s" .Values.secrets.namespace }}
{{- else -}}
{{ printf "namespace: %s" .Release.Namespace }}
{{- end -}}
{{- end -}}