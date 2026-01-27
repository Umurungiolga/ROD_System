export const getAuthToken = (): string | null => {
  if (typeof window === 'undefined') return null
  return localStorage.getItem('auth_token') || localStorage.getItem('token')
}

export const setAuthToken = (token: string): void => {
  if (typeof window === 'undefined') return
  localStorage.setItem('auth_token', token)
  localStorage.setItem('token', token) // Keep for backward compatibility
}

export const removeAuthToken = (): void => {
  if (typeof window === 'undefined') return
  localStorage.removeItem('auth_token')
  localStorage.removeItem('token')
}

export const getUser = (): any => {
  if (typeof window === 'undefined') return null
  const userStr = localStorage.getItem('user')
  return userStr ? JSON.parse(userStr) : null
}

export const setUser = (user: any): void => {
  if (typeof window === 'undefined') return
  localStorage.setItem('user', JSON.stringify(user))
}

export const removeUser = (): void => {
  if (typeof window === 'undefined') return
  localStorage.removeItem('user')
}

export const isAuthenticated = (): boolean => {
  return getAuthToken() !== null
}

export const isAdmin = (): boolean => {
  const user = getUser()
  return user?.role === 'ADMIN'
}
