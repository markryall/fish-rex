function _rex_session --description 'make sure REX_SESSION is set, looking it up from REX_BLOCK if not; fails outside rex'
    set -q REX_SESSION; and return
    set -q REX_BLOCK; or return 1
    # rex 1.0 sets only REX_BLOCK in a pane, so the session is asked for the first time a function needs it
    set -l session (rex whoami --json 2>/dev/null | jq -r '.session_id // empty')
    test -n "$session"; or return 1
    set -gx REX_SESSION $session
end
