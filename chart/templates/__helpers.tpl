{{/*
Expand the name of the chart.
*/}}
{{- define "rbac-helm-chart.name" -}}
{{- default .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
ServiceAccount name used by bindings.
If serviceAccount.create=true, we create and reference the default chart name.
Otherwise, we reference rbac.role.serviceAccountName (or fall back to the chart name).
*/}}
{{- define "rbac-helm-chart.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- include "rbac-helm-chart.name" . -}}
{{- else -}}
{{- default (include "rbac-helm-chart.name" .) .Values.role.serviceAccountName -}}
{{- end -}}
{{- end -}}

{{/*
Chart label.
*/}}
{{- define "rbac-helm-chart.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Namespace used for namespaced resources (ServiceAccount/Role/RoleBinding).
If not set, fall back to the release namespace.
*/}}
{{- define "rbac-helm-chart.namespace" -}}
{{- default .Release.Namespace .Values.namespace -}}
{{- end -}}

{{/*
Selector labels (stable identifiers).
*/}}
{{- define "rbac-helm-chart.selectorLabels" -}}
app.kubernetes.io/name: {{ include "rbac-helm-chart.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{/*
Common labels.
*/}}
{{- define "rbac-helm-chart.labels" -}}
helm.sh/chart: {{ include "rbac-helm-chart.chart" . }}
{{ include "rbac-helm-chart.selectorLabels" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
{{- end -}}
