# Jujutsu (jj) Command Reference

## Initialization
- `jj git init --git-repo .`: Initialize a jj repo inside an existing git repo.
- `jj git init`: Initialize a new jj repo with a collocated git repo.

## Working with Revisions
- `jj st`: Show status of working copy and current revision.
- `jj log`: Show revision graph (default: current and descendants).
- `jj log -r '::@'`: Show history of the current revision.
- `jj log -r 'all()'`: Show all revisions.
- `jj desc`: Set the description (commit message) for the current revision.
- `jj new`: Create a new revision on top of the current one.
- `jj edit <rev>`: Move the working copy to an existing revision.
- `jj abandon <rev>`: Remove a revision and its changes.

## Inspecting Changes
- `jj diff`: Show changes in the working copy.
- `jj diff -r <rev>`: Show changes in a specific revision.
- `jj show <rev>`: Show description and diff of a revision.

## Modification & Refactoring
- `jj squash`: Move changes from the current revision to its parent.
- `jj squash -i`: Interactively select changes to squash.
- `jj amend`: (Implicitly handled by jj's working copy model; use `jj desc`).
- `jj split`: Split a revision into two.
- `jj rebase -s <rev> -d <destination>`: Rebase a revision and its descendants.
- `jj restore --from <rev> [paths]`: Restore files from another revision.

## Conflict Resolution
- `jj resolve`: Mark conflicts as resolved.
- `jj evict`: Remove a file from a revision without deleting it from disk.

## Undo & Safety
- `jj undo`: Undo the last `jj` command.
- `jj op log`: Show the operation log (history of jj commands).
- `jj op undo <op_id>`: Undo to a specific operation.

## Git Integration
- `jj git fetch`: Fetch from git remotes.
- `jj git push`: Push to git remotes.
- `jj bookmark list`: List git-style branches (called bookmarks in jj).
- `jj bookmark create <name>`: Create a bookmark.
- `jj bookmark set <name> -r <rev>`: Move a bookmark to a revision.
