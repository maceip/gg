 do not start any new work.

## Tracking

You MUST track your spawn count in your authoritative progress dashboard or blackboard (`.pipeline_progress_<task_name>.md` or `.swarm_blackboard_<task_name>.md`) under a `## Succession Status` section:

```markdown
## Succession Status
- Spawn count: [N] / 16
- Pending subagents: [list of conversation IDs still running]
```

Update this section every time you spawn or collect a subagent result.

## Procedure

1. **Persist Pipeline / Swarm State** 