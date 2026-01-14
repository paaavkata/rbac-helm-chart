# rbac-helm-chart

Helm chart that deploys Kubernetes RBAC resources (ServiceAccount, Role/RoleBinding, or ClusterRole/ClusterRoleBinding) for a service.

## Values

- **`rbac.clusterWide`**: When `true`, creates `ClusterRole` + `ClusterRoleBinding`. When `false`, creates `Role` + `RoleBinding`.
- **`rbac.namespace`**: Namespace used for namespaced resources (and binding subjects). Defaults to the Helm release namespace.
- **`rbac.serviceAccount.create`**: When `true`, creates a ServiceAccount named after the chart fullname.
- **`rbac.role.serviceAccountName`**: When `rbac.serviceAccount.create=false`, the bindings reference this existing ServiceAccount name.
