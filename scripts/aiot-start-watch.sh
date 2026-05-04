#!/usr/bin/env bash
set -euo pipefail

export QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-xcb}"
export QT_X11_NO_MITSHM="${QT_X11_NO_MITSHM:-1}"
export QT_XCB_GL_INTEGRATION="${QT_XCB_GL_INTEGRATION:-none}"
export LIBGL_ALWAYS_SOFTWARE="${LIBGL_ALWAYS_SOFTWARE:-1}"
unset QT_QPA_PLATFORMTHEME
unset QT_STYLE_OVERRIDE
unset QT_IM_MODULE
unset GTK_IM_MODULE
unset QT_PLUGIN_PATH
unset QT_QPA_PLATFORM_PLUGIN_PATH

EMU_ROOT="${VELA_EMULATOR_ROOT:-$HOME/.vela/sdk/emulator/linux-x86_64}"

if [ -d "$EMU_ROOT" ]; then
  QT_LIB_DIR="$EMU_ROOT/lib64/qt/lib"
  QT_PLUGIN_DIR="$EMU_ROOT/lib64/qt/plugins"
  QT_PLATFORM_PLUGIN_DIR="$QT_PLUGIN_DIR/platforms"

  if [ -d "$QT_LIB_DIR" ]; then
    export LD_LIBRARY_PATH="$QT_LIB_DIR:$EMU_ROOT/lib64:$EMU_ROOT/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  fi
  if [ -d "$QT_PLUGIN_DIR" ]; then
    export QT_PLUGIN_PATH="$QT_PLUGIN_DIR"
  fi
  if [ -d "$QT_PLATFORM_PLUGIN_DIR" ]; then
    export QT_QPA_PLATFORM_PLUGIN_PATH="$QT_PLATFORM_PLUGIN_DIR"
  fi
fi

if [ -z "${QT_QPA_FONTDIR:-}" ]; then
  for dir in \
    /usr/share/fonts/truetype/noto \
    /usr/share/fonts/opentype/noto \
    /usr/share/fonts/truetype/wqy \
    /usr/share/fonts; do
    if [ -d "$dir" ]; then
      font_file=$(find "$dir" -type f \( -iname '*NotoSansCJK*' -o -iname '*wqy*' -o -iname '*DroidSansFallback*' \) -print -quit 2>/dev/null || true)
      if [ -n "$font_file" ]; then
        export QT_QPA_FONTDIR="$(dirname "$font_file")"
        break
      fi
    fi
  done
fi

if [ -n "${QT_QPA_FONTDIR:-}" ]; then
  if ! find "$QT_QPA_FONTDIR" -type f \( -iname '*NotoSansCJK*' -o -iname '*wqy*' -o -iname '*DroidSansFallback*' \) -print -quit 2>/dev/null | grep -q .; then
    echo "警告：当前字体目录缺少常见中文字体，可能出现方块字。" >&2
    echo "建议安装 fonts-noto-cjk 或文泉驿字体后重试。" >&2
  fi
fi

if [ -n "${QT_QPA_PLATFORM_PLUGIN_PATH:-}" ] && [ -f "${QT_QPA_PLATFORM_PLUGIN_PATH%%:*}/libqxcb.so" ]; then
  missing_libs=$(
    ldd "${QT_QPA_PLATFORM_PLUGIN_PATH%%:*}/libqxcb.so" | awk '/not found/ {print $1}' || true
  )
  if [ -n "$missing_libs" ]; then
    echo "Qt xcb plugin 依赖缺失，当前无法启动模拟器。" >&2
    echo "缺失库：" >&2
    echo "$missing_libs" >&2
    echo "请先安装缺失依赖后重试 npm run start。" >&2
    exit 1
  fi
fi

if [ "${AIOT_DEBUG_QT:-0}" = "1" ]; then
  export QT_DEBUG_PLUGINS=1
  export QT_LOGGING_RULES="${QT_LOGGING_RULES:-qt.qpa.*=true}"
fi

XVFB_STARTED_BY_SCRIPT=0
if [ "${AIOT_USE_XVFB:-1}" = "1" ] && command -v Xvfb >/dev/null 2>&1; then
  if [ -n "${AIOT_XVFB_DISPLAY:-}" ]; then
    export DISPLAY="$AIOT_XVFB_DISPLAY"
  else
    for n in $(seq 199 230); do
      candidate=":$n"
      if ! xdpyinfo -display "$candidate" >/dev/null 2>&1 && [ ! -e "/tmp/.X${n}-lock" ]; then
        export DISPLAY="$candidate"
        break
      fi
    done
    export DISPLAY="${DISPLAY:-:199}"
  fi

  Xvfb "$DISPLAY" -screen 0 1280x720x24 -ac -nolisten tcp >/tmp/aiot-xvfb.log 2>&1 &
  XVFB_PID=$!
  XVFB_STARTED_BY_SCRIPT=1
  sleep 1
  if ! kill -0 "$XVFB_PID" >/dev/null 2>&1; then
    echo "无法启动 Xvfb，请检查 /tmp/aiot-xvfb.log" >&2
    exit 1
  fi
fi

cleanup() {
  if [ "$XVFB_STARTED_BY_SCRIPT" = "1" ] && [ -n "${XVFB_PID:-}" ] && kill -0 "$XVFB_PID" >/dev/null 2>&1; then
    kill "$XVFB_PID" >/dev/null 2>&1 || true
  fi
}
trap cleanup EXIT INT TERM

npx aiot start --watch "$@"
