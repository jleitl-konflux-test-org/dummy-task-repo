# Task with Kustomize

From the repository root, select `--context task/task-with-kustomize` when running
`konflux-build-cli tkn-bundle push --source .`. Preview the Task that the
builder packages with this command.

```sh
kubectl kustomize task/task-with-kustomize
```

The patch changes the Task version from `0.0.1` to `0.0.2` and the
`print-message` step image to `registry.access.redhat.com/ubi10/ubi-minimal:latest`.
The published bundle should contain one Task named `task-with-kustomize` with
that image. Its `org.opencontainers.image.version` annotation should be `0.0.2`
and its `org.opencontainers.image.description` should be
`Prints a message using UBI Minimal.`.
