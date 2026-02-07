import React from 'react'
import { useNuiMessage, useVisibility } from '@/hooks'
import { useAppStore } from '@/store/appStore'
import Menu from '@/components/Menu'
import Modal from '@/components/Modal'

const App: React.FC = () => {
  useNuiMessage()
  const { isVisible } = useVisibility()
  const { isModalOpen, modalContent, modalProps, setModal } = useAppStore()

  if (!isVisible) return null

  return (
    <div className="w-full h-screen bg-transparent">
      <Menu />
      
      {isModalOpen && modalContent && (
        <Modal
          isOpen={isModalOpen}
          onClose={() => setModal(false, null)}
          {...modalProps}
        >
          {React.createElement(modalContent, modalProps)}
        </Modal>
      )}
    </div>
  )
}

export default App