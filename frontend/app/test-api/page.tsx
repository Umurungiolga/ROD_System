"use client"

import { useState, useEffect } from "react"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card"

export default function TestAPIPage() {
  const [cars, setCars] = useState([])
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState("")

  const testBackendConnection = async () => {
    setLoading(true)
    setError("")
    
    try {
      // Test direct backend connection
      const response = await fetch("http://localhost:8080/api/cars")
      if (!response.ok) {
        throw new Error(`Backend responded with status: ${response.status}`)
      }
      const data = await response.json()
      setCars(data)
      console.log("Backend connection successful:", data)
    } catch (err) {
      setError(`Backend connection failed: ${err.message}`)
      console.error("Backend connection error:", err)
    } finally {
      setLoading(false)
    }
  }

  const testFrontendAPI = async () => {
    setLoading(true)
    setError("")
    
    try {
      // Test frontend API route
      const response = await fetch("/api/cars")
      if (!response.ok) {
        throw new Error(`Frontend API responded with status: ${response.status}`)
      }
      const data = await response.json()
      setCars(data)
      console.log("Frontend API connection successful:", data)
    } catch (err) {
      setError(`Frontend API connection failed: ${err.message}`)
      console.error("Frontend API error:", err)
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="container mx-auto p-6">
      <Card>
        <CardHeader>
          <CardTitle>Backend-Frontend Communication Test</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="flex gap-4">
            <Button 
              onClick={testBackendConnection} 
              disabled={loading}
              variant="outline"
            >
              Test Direct Backend (Port 8080)
            </Button>
            <Button 
              onClick={testFrontendAPI} 
              disabled={loading}
            >
              Test Frontend API Route
            </Button>
          </div>
          
          {loading && <p>Testing connection...</p>}
          
          {error && (
            <div className="p-4 bg-red-50 border border-red-200 rounded-md">
              <p className="text-red-600">{error}</p>
            </div>
          )}
          
          {cars.length > 0 && (
            <div className="p-4 bg-green-50 border border-green-200 rounded-md">
              <p className="text-green-600 mb-2">✅ Connection successful! Found {cars.length} cars:</p>
              <pre className="text-sm bg-white p-2 rounded border overflow-auto max-h-40">
                {JSON.stringify(cars, null, 2)}
              </pre>
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  )
}
