import { NextResponse } from "next/server"

const API_BASE_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8080/api"

export async function GET(request: Request) {
  try {
    const authHeader = request.headers.get("Authorization")
    
    const res = await fetch(`${API_BASE_URL}/purchases/my-purchases`, {
      headers: {
        "Authorization": authHeader || "",
      },
    })
    
    const data = await res.json()
    return NextResponse.json(data)
  } catch (error) {
    return NextResponse.json({ error: "Failed to fetch purchases" }, { status: 500 })
  }
}

export async function POST(request: Request) {
  try {
    const body = await request.json()
    const authHeader = request.headers.get("Authorization")
    
    const res = await fetch(`${API_BASE_URL}/purchases`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "Authorization": authHeader || "",
      },
      body: JSON.stringify(body),
    })
    
    const data = await res.json()
    
    if (!res.ok) {
      return NextResponse.json({ error: data.error || "Failed to create purchase" }, { status: res.status })
    }
    
    return NextResponse.json(data)
  } catch (error) {
    return NextResponse.json({ error: "Failed to create purchase" }, { status: 500 })
  }
}
