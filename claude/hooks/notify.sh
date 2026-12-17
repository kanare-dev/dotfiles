#!/usr/bin/env bash
# Claude Code のフックから呼び、プロジェクト名と状態をデスクトップ通知する。
# 標準出力には何も出さない（PermissionRequest の出力は許可判定として解釈されるため）。

input=$(cat)

field() {
    command -v jq >/dev/null && printf '%s' "$input" | jq -r "$1 // empty" 2>/dev/null
}

project_dir="${CLAUDE_PROJECT_DIR:-$(field .cwd)}"
project=$(basename "${project_dir:-$PWD}")
tool=$(field .tool_name)
sound=Morse

case "$(field .hook_event_name)" in
    Stop)
        status="✅ 処理完了"
        sound=Pop
        if [ "$(field '.background_tasks | length')" -gt 0 ] 2>/dev/null; then
            status="⏳ 応答完了（バックグラウンド処理は継続中）"
        fi
        ;;
    StopFailure)
        status="❌ エラーで停止"
        ;;
    PermissionRequest)
        case "$tool" in
            AskUserQuestion) status="❓ 質問への回答待ち" ;;
            ExitPlanMode) status="📋 プランの承認待ち" ;;
            *) status="✋ 操作の承認待ち: ${tool}" ;;
        esac
        ;;
    Notification)
        status="❓ 入力待ち"
        ;;
    *)
        status="通知"
        ;;
esac

if command -v osascript >/dev/null; then
    # 文字列は引数で渡す（AppleScript に埋め込むと引用符で壊れる）
    osascript - "$status" "$project" >/dev/null 2>&1 <<'APPLESCRIPT'
on run argv
    display notification (item 1 of argv) with title "Claude Code" subtitle (item 2 of argv)
end run
APPLESCRIPT
elif command -v notify-send >/dev/null; then
    notify-send "Claude Code: $project" "$status" >/dev/null 2>&1
fi

if command -v afplay >/dev/null; then
    afplay "/System/Library/Sounds/${sound}.aiff"
fi

exit 0
