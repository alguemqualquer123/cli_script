import React from 'react'
import { ModalProps } from '@/types'

const Modal: React.FC<ModalProps> = ({ 
  isOpen, 
  onClose, 
  title, 
  children 
}) => {
  if (!isOpen) return null

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center">
      <div className="absolute inset-0 bg-black bg-opacity-50" onClick={onClose} />
      <div className="relative bg-gray-800 rounded-lg border border-gray-700 max-w-md w-full mx-4" onClick={(e) => e.stopPropagation()}>
        {(title || onClose) && (
          <div className="flex items-center justify-between p-4 border-b border-gray-700">
            {title && <h2 className="text-lg font-semibold text-white">{title}</h2>}
            {onClose && (
              <button onClick={onClose} className="text-gray-400 hover:text-white">
                ×
              </button>
            )}
          </div>
        )}
        <div className="p-4">{children}</div>
      </div>
    </div>
  )
}

export default Modal