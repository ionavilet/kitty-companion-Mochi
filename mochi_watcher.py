"""Send the active pane's command result to the Mochi shader."""


def on_cmd_startstop(boss, window, data):
    if data["is_start"] or window is not boss.active_window:
        return

    status = data.get("exit_status")
    if status is None:
        return

    if status == 0:
        event = "mochi-success"
    elif status in (130, -2):
        event = "mochi-interrupted"
    else:
        event = "mochi-failure"

    boss.call_remote_control(window, ("action", "--self", "shader_event", event))
