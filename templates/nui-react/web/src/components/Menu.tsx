import React from 'react'
import { useAppStore, useNuiSender } from '@/hooks'
import { MenuItem } from '@/types'

const Menu: React.FC = () => {
  const { isMenuOpen, menuItems, menuTitle } = useAppStore()
  const { closeMenu, selectMenuItem } = useNuiSender()

  const handleItemClick = (item: MenuItem) => {
    if (item.disabled) return
    
    if (item.action) {
      item.action()
    } else {
      selectMenuItem(item.id)
    }
    
    closeMenu()
  }

  if (!isMenuOpen) return null

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center">
      <div className="absolute inset-0 bg-black bg-opacity-50" onClick={closeMenu} />
      <div className="relative bg-gray-800 rounded-lg border border-gray-700 max-w-md w-full mx-4">
        {(menuTitle || closeMenu) && (
          <div className="flex items-center justify-between p-4 border-b border-gray-700">
            {menuTitle && <h2 className="text-lg font-semibold text-white">{menuTitle}</h2>}
            <button onClick={closeMenu} className="text-gray-400 hover:text-white">
              ×
            </button>
          </div>
        )}
        <div className="max-h-96 overflow-y-auto">
          {menuItems.map((item) => (
            <button
              key={item.id}
              onClick={() => handleItemClick(item)}
              disabled={item.disabled}
              className={`w-full px-4 py-3 text-left transition-colors ${
                item.disabled 
                  ? 'opacity-50 cursor-not-allowed' 
                  : 'text-gray-300 hover:bg-gray-700 hover:text-white'
              }`}
            >
              <div className="font-medium">{item.label}</div>
              {item.description && (
                <div className="text-sm opacity-70 mt-1">{item.description}</div>
              )}
            </button>
          ))}
          {menuItems.length === 0 && (
            <div className="p-4 text-center text-gray-400">Nenhuma opção disponível</div>
          )}
        </div>
      </div>
    </div>
  )
}

export default Menu