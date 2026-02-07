import React from 'react'
import { ButtonProps } from '@/types'
import { cn } from '@/utils'

const Button: React.FC<ButtonProps> = ({
  children,
  variant = 'primary',
  size = 'md',
  disabled = false,
  className,
  ...props
}) => {
  const getVariantClasses = (variant: string) => {
    switch (variant) {
      case 'secondary':
        return 'bg-gray-600 text-white hover:bg-gray-700'
      case 'outline':
        return 'border border-gray-600 text-gray-300 hover:bg-gray-800'
      default:
        return 'bg-blue-600 text-white hover:bg-blue-700'
    }
  }

  const getSizeClasses = (size: string) => {
    switch (size) {
      case 'sm':
        return 'px-3 py-1.5 text-xs'
      case 'lg':
        return 'px-6 py-3 text-base'
      default:
        return 'px-4 py-2 text-sm'
    }
  }

  return (
    <button
      className={cn(
        'inline-flex items-center justify-center rounded-lg font-medium transition-colors disabled:opacity-50',
        getVariantClasses(variant),
        getSizeClasses(size),
        className
      )}
      disabled={disabled}
      {...props}
    >
      {children}
    </button>
  )
}

export default Button