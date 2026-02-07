import { useEffect } from 'react'
import { useAppStore } from '@/store/appStore'
import { sendMessage, addMessageListener } from '@/utils'

export const useNuiMessage = () => {
  const { setMenu, setVisible } = useAppStore()

  useEffect(() => {
    const cleanupFunctions: (() => void)[] = []

    cleanupFunctions.push(
      addMessageListener('showMenu', (data) => {
        setMenu(true, data.items, data.title)
        setVisible(true)
      })
    )

    cleanupFunctions.push(
      addMessageListener('hideMenu', () => {
        setMenu(false, [])
        setVisible(false)
      })
    )

    cleanupFunctions.push(
      addMessageListener('setVisible', (data) => {
        setVisible(data.visible)
      })
    )

    return () => {
      cleanupFunctions.forEach((cleanup) => cleanup())
    }
  }, [setMenu, setVisible])
}

export const useNuiSender = () => {
  const sendToFiveM = <T = any>(action: string, data?: T) => {
    sendMessage(action, data)
  }

  return {
    closeMenu: () => sendToFiveM('closeMenu'),
    selectMenuItem: (id: string) => sendToFiveM('selectMenuItem', { id }),
  }
}

export const useVisibility = () => {
  const isVisible = useAppStore((state) => state.isVisible)

  useEffect(() => {
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape' && isVisible) {
        sendMessage('closeMenu')
      }
    }

    window.addEventListener('keydown', handleKeyDown)
    return () => window.removeEventListener('keydown', handleKeyDown)
  }, [isVisible])

  return { isVisible }
}