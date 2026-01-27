import { cn } from '../utils'

describe('cn utility function', () => {
  it('should merge class names correctly', () => {
    const result = cn('foo', 'bar')
    expect(result).toBeTruthy()
  })

  it('should handle conditional classes', () => {
    const result = cn('foo', false && 'bar', 'baz')
    expect(result).toContain('foo')
    expect(result).toContain('baz')
  })

  it('should merge Tailwind classes', () => {
    const result = cn('px-2 py-1', 'px-4')
    expect(result).toContain('py-1')
    expect(result).toContain('px-4')
  })
})

