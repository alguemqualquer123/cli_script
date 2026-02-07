import { create } from 'zustand'
import { MenuItem } from '@/types'

interface AppState {
  isVisible: boolean;
  isMenuOpen: boolean;
  menuItems: MenuItem[];
  menuTitle: string;
  isModalOpen: boolean;
  modalContent: React.ComponentType<any> | null;
  modalProps: any;
  
  setVisible: (visible: boolean) => void;
  setMenu: (open: boolean, items: MenuItem[], title?: string) => void;
  setModal: (open: boolean, content: React.ComponentType<any> | null, props?: any) => void;
}

export const useAppStore = create<AppState>()((set) => ({
  isVisible: false,
  isMenuOpen: false,
  menuItems: [],
  menuTitle: '',
  isModalOpen: false,
  modalContent: null,
  modalProps: {},

  setVisible: (visible) => set({ isVisible: visible }),
  setMenu: (open, items, title = '') => set({ 
    isMenuOpen: open, 
    menuItems: items, 
    menuTitle: title 
  }),
  setModal: (open, content, props = {}) => set({
    isModalOpen: open,
    modalContent: content,
    modalProps: props,
  }),
}))