# Simple task containing a migration

This example starts from version `0.0.1`, which printed `working`. Version `0.0.2` adds a
required `MESSAGE` parameter. When updating an existing pipeline,
[`migrations/0.0.2.sh`](migrations/0.0.2.sh) supplies `MESSAGE: working` so the
task still prints the same message. The script matches the task name in the
bundle resolver parameters and preserves an existing `MESSAGE` value.

Save this example as `pipeline.yaml`. The bundle reference is illustrative.

```yaml
apiVersion: tekton.dev/v1
kind: Pipeline
metadata:
  name: example
spec:
  tasks:
    - name: print-message
      taskRef:
        resolver: bundles
        params:
          - name: name
            value: task-with-migration
          - name: bundle
            value: quay.io/example/task-with-migration:0.0.1
          - name: kind
            value: task
```

From the repository root, run the migration locally with Bash and Mike Farah's
`yq`.

```bash
bash task/task-with-migration/migrations/0.0.2.sh pipeline.yaml
```

The script edits `pipeline.yaml` in place, adding this to the
`print-message` task.

```yaml
      params:
        - name: MESSAGE
          value: working
```

When publishing the task bundle, the Task YAML's version label selects the
matching migration script. During a Renovate bundle upgrade, `pmt migrate`
fetches the published script and passes it the consumer's pipeline. The Bash
script handles the parameter edit, and the bundle upgrade supplies the new
image reference.
