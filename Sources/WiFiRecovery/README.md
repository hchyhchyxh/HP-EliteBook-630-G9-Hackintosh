# ForbiddenItlwm 开机重连脚本

`recover.sh` 是可选的用户登录脚本。它等待原生自动连接，遇到驱动最后一次状态为 STOPPED、Wi‑Fi 仍开着且链路未连通时，每次启动最多重新开关一次 Wi‑Fi。可以在当前用户的 LaunchAgent 中设置 `RunAtLoad`，把 `ProgramArguments` 设为 `/bin/zsh` 与脚本的本机绝对路径。桌面能自动连网时，可以直接使用 EFI。
