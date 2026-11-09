function rex-proc-pick --description 'pick a hidden or shown block with fzf and toggle it, like rex-block-toggle NAME: rex-proc-pick [QUERY]'
    if not set -q REX_SESSION; or not set -q REX_BLOCK
        echo 'rex-proc-pick: not in a rex terminal' >&2
        return 1
    end
    # rex-block-toggle with no NAME lists "hidden  NAME" and "shown   NAME", one per line
    set -l rows (rex-block-toggle); or return
    set -l picked (string join \n $rows | fzf --query "$argv" --select-1 --exit-0 --prompt 'block> ' --height 40% --reverse)
    or return
    rex-block-toggle (string replace -r '^\S+\s+' '' -- $picked)
end
