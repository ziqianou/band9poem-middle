function formatTwoDigits(value) {
  return value.toString().padStart(2, "0")
}

export function getCurrentClockText() {
  const date = new Date()
  return `${formatTwoDigits(date.getHours())}:${formatTwoDigits(date.getMinutes())}`
}

export function startPageClock(ctx, key = "time") {
  if (!ctx) return
  ctx[key] = getCurrentClockText()
  ctx.__clockTimer = setInterval(() => {
    ctx[key] = getCurrentClockText()
  }, 60000)
}

export function stopPageClock(ctx) {
  if (!ctx || !ctx.__clockTimer) return
  clearInterval(ctx.__clockTimer)
  ctx.__clockTimer = null
}
