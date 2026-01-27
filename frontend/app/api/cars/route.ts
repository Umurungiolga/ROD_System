import { NextResponse } from "next/server"

const API_BASE_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8080/api"
const BACKEND_URL = `${API_BASE_URL}/cars`

export async function GET(request: Request) {
  try {
    const url = new URL(request.url)
    const params = url.searchParams.toString()
    const res = await fetch(`${BACKEND_URL}${params ? `?${params}` : ""}`, {
      cache: "no-store",
    })
    
    if (!res.ok) {
      return NextResponse.json({ error: "Failed to fetch cars" }, { status: res.status })
    }
    
    const data = await res.json()
    return NextResponse.json(data)
  } catch (error) {
    return NextResponse.json({ error: "Internal server error" }, { status: 500 })
  }
}

export async function POST(request: Request) {
  try {
    const body = await request.json()
    const token = request.headers.get("authorization")
    
    const res = await fetch(BACKEND_URL, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        ...(token && { Authorization: token }),
      },
      body: JSON.stringify(body),
    })
    
    if (!res.ok) {
      const error = await res.json().catch(() => ({}))
      return NextResponse.json({ error: error.error || "Failed to create car" }, { status: res.status })
    }
    
    const data = await res.json()
    return NextResponse.json(data)
  } catch (error) {
    return NextResponse.json({ error: "Internal server error" }, { status: 500 })
  }
}
