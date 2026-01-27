import { apiRequest, apiGet, apiPost, apiPut, apiDelete } from '../api'

// Mock fetch
global.fetch = jest.fn()

describe('API utility functions', () => {
  beforeEach(() => {
    jest.clearAllMocks()
    // Mock localStorage
    Storage.prototype.getItem = jest.fn(() => null)
  })

  it('should make GET request', async () => {
    ;(fetch as jest.Mock).mockResolvedValueOnce({
      ok: true,
      json: async () => ({ data: 'test' }),
    })

    await apiGet('/cars')
    
    expect(fetch).toHaveBeenCalledWith(
      expect.stringContaining('/cars'),
      expect.objectContaining({ method: 'GET' })
    )
  })

  it('should make POST request with body', async () => {
    ;(fetch as jest.Mock).mockResolvedValueOnce({
      ok: true,
      json: async () => ({ success: true }),
    })

    await apiPost('/auth/login', { email: 'test@example.com', password: 'pass' })
    
    expect(fetch).toHaveBeenCalledWith(
      expect.stringContaining('/auth/login'),
      expect.objectContaining({
        method: 'POST',
        body: JSON.stringify({ email: 'test@example.com', password: 'pass' }),
      })
    )
  })

  it('should include Authorization header when token exists', async () => {
    Storage.prototype.getItem = jest.fn(() => 'test-token')
    ;(fetch as jest.Mock).mockResolvedValueOnce({
      ok: true,
      json: async () => ({}),
    })

    await apiGet('/bookings')
    
    expect(fetch).toHaveBeenCalledWith(
      expect.any(String),
      expect.objectContaining({
        headers: expect.objectContaining({
          Authorization: 'Bearer test-token',
        }),
      })
    )
  })
})

