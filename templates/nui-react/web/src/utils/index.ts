export const sendMessage = <T = any>(action: string, data?: T): void => {
  if (window.parent && window.parent.postMessage) {
    window.parent.postMessage(
      {
        action,
        data,
      } as any,
      '*'
    )
  }
}

export const addMessageListener = <T = any>(
  action: string,
  callback: (data: T) => void
): (() => void) => {
  const handler = (event: MessageEvent) => {
    const { action: messageAction, data } = event.data
    if (messageAction === action) {
      callback(data)
    }
  }

  window.addEventListener('message', handler)
  return () => {
    window.removeEventListener('message', handler)
  }
}

export const cn = (...classes: (string | undefined | null | false)[]): string => {
  return classes.filter(Boolean).join(' ')
}