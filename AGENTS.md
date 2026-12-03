<!-- LOVABLE:BEGIN -->
> [!IMPORTANT]
> This project is connected to [Lovable](https://lovable.dev). Avoid rewriting
> published git history — force pushing, or rebasing/amending/squashing commits
> that are already pushed — as it rewrites history on Lovable's side and the
> user will likely lose their project history.
>
> Commits you push to the connected branch sync back to Lovable and show up in
> the editor, so keep the branch in a working state.
<!-- LOVABLE:END -->

## Data sync rules
- cloud-sync queues a localStorage key to the cloud only when its value actually changes; rewriting the same value must not mark the device as "newer" (otherwise it ignores other devices and re-uploads stale copies).
- Periodic/backup writers (salvaLocale, exit handlers) only restore missing keys; they never overwrite existing stored data.
- The startup ws:profile backup restore applies only when the device has no local data; registro_dati (hydrated in AuthGate) is the source of truth.
- Components that keep localStorage JSON in state (classeMeta, materieExtra) use useLSJson and functional updates from the latest stored value, so saving never drops items added elsewhere.
