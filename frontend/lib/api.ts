import { getAuthToken } from '@/lib/auth'

const API_BASE_URL = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:8080/api'

export const apiRequest = async (
  endpoint: string,
  options: RequestInit = {}
): Promise<Response> => {
  const token = getAuthToken()

  const headers: Record<string, string> = {
    'Content-Type': 'application/json',
    ...(options.headers as Record<string, string> || {}),
  }

  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  return fetch(`${API_BASE_URL}${endpoint}`, {
    ...options,
    headers,
  })
}

export const apiGet = (endpoint: string) => apiRequest(endpoint, { method: 'GET' })
export const apiPost = (endpoint: string, body: any) =>
  apiRequest(endpoint, { method: 'POST', body: JSON.stringify(body) })
export const apiPut = (endpoint: string, body: any) =>
  apiRequest(endpoint, { method: 'PUT', body: JSON.stringify(body) })
export const apiDelete = (endpoint: string) =>
  apiRequest(endpoint, { method: 'DELETE' })

export interface DashboardStats {
  totalCars: number
  availableCars: number
  rentedCars: number
  soldCars: number
  totalBookings: number
  activeBookings: number
  totalPurchases: number
  completedPurchases: number
  totalRevenue: number
  totalRentalRevenue: number
  totalRevenueCombined: number
}

export const getDashboardStats = () => apiGet('/admin/stats').then(res => res.json())


