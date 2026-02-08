#!/bin/bash

# ShopHub E-commerce Platform Setup Script
# This script creates the complete project structure and files

echo "Setting up ShopHub E-commerce Platform..."

# Create project root directory
PROJECT_DIR="shophub"
mkdir -p $PROJECT_DIR
cd $PROJECT_DIR

echo "📁 Creating project structure..."

# Create app directory structure
mkdir -p app/products/[id]
mkdir -p app/checkout/success
mkdir -p app/categories
mkdir -p components
mkdir -p lib
mkdir -p public

echo "📝 Creating files..."

# Create package.json
cat > package.json << 'EOF'
{
  "name": "shophub",
  "version": "1.0.0",
  "description": "Modern e-commerce platform",
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  },
  "dependencies": {
    "next": "14.0.0",
    "react": "^18",
    "react-dom": "^18",
    "@boltsign/db": "^0.1.0",
    "lucide-react": "^0.263.1"
  },
  "devDependencies": {
    "tailwindcss": "^3.3.0",
    "postcss": "^8",
    "autoprefixer": "^10"
  }
}
EOF

# Create next.config.js
cat > next.config.js << 'EOF'
/** @type {import('next').NextConfig} */
const nextConfig = {
  images: {
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'images.pexels.com',
        pathname: '/photos/**',
      },
    ],
  },
}

module.exports = nextConfig
EOF

# Create tailwind.config.js
cat > tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './pages/**/*.{js,ts,jsx,tsx,mdx}',
    './components/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        emerald: {
          50: '#ecfdf5',
          100: '#d1fae5',
          200: '#a7f3d0',
          300: '#6ee7b7',
          400: '#34d399',
          500: '#10b981',
          600: '#059669',
          700: '#047857',
          800: '#065f46',
          900: '#064e3b',
        }
      }
    },
  },
  plugins: [],
}
EOF

# Create postcss.config.js
cat > postcss.config.js << 'EOF'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
EOF

# Create .env.local
cat > .env.local << 'EOF'
BOLT_DATABASE_URL=your_bolt_database_url_here
BOLT_DATABASE_ANON_KEY=your_anon_key_here
EOF

# Create .gitignore
cat > .gitignore << 'EOF'
# See https://help.github.com/articles/ignoring-files/ for more about ignoring files.

# dependencies
/node_modules
/.pnp
.pnp.js

# testing
/coverage

# next.js
/.next/
/out/

# production
/build

# misc
.DS_Store
*.pem

# debug
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# local env files
.env*.local
.env.local

# vercel
.vercel

# typescript
*.tsbuildinfo
next-env.d.ts
EOF

# Create README.md
cat > README.md << 'EOF'
# ShopHub - Modern E-commerce Platform

A fully-featured shopping platform built with Next.js 14 and Bolt Database.

## Features
- Product catalog with categories
- Shopping cart functionality
- Secure checkout process
- Responsive design
- Database integration

## Setup
1. Install dependencies: `npm install`
2. Set up Bolt Database and update `.env.local`
3. Run development server: `npm run dev`
4. Build for production: `npm run build`

## Database Schema
Run the SQL schema in Bolt Database to create tables.
EOF

# Create app/layout.jsx
cat > app/layout.jsx << 'EOF'
import { Inter } from 'next/font/google'
import './globals.css'
import Header from '@/components/Header'
import Footer from '@/components/Footer'

const inter = Inter({ subsets: ['latin'] })

export const metadata = {
  title: 'ShopHub - Your One-Stop Online Store',
  description: 'Discover amazing products at great prices',
}

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <body className={`${inter.className} bg-gray-50`}>
        <Header />
        <main className="min-h-screen">
          {children}
        </main>
        <Footer />
      </body>
    </html>
  )
}
EOF

# Create app/globals.css
cat > app/globals.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --foreground-rgb: 0, 0, 0;
  --background-start-rgb: 214, 219, 220;
  --background-end-rgb: 255, 255, 255;
}

@media (prefers-color-scheme: dark) {
  :root {
    --foreground-rgb: 255, 255, 255;
    --background-start-rgb: 0, 0, 0;
    --background-end-rgb: 0, 0, 0;
  }
}

body {
  color: rgb(var(--foreground-rgb));
  background: rgb(var(--background-end-rgb));
}

@layer utilities {
  .line-clamp-1 {
    overflow: hidden;
    display: -webkit-box;
    -webkit-box-orient: vertical;
    -webkit-line-clamp: 1;
  }
  
  .line-clamp-2 {
    overflow: hidden;
    display: -webkit-box;
    -webkit-box-orient: vertical;
    -webkit-line-clamp: 2;
  }
}

/* Smooth transitions */
* {
  transition: background-color 0.2s ease, border-color 0.2s ease;
}
EOF

# Create app/page.jsx (Home Page)
cat > app/page.jsx << 'EOF'
import { db } from '@/lib/db'
import ProductCard from '@/components/ProductCard'
import { ArrowRight, Shield, Truck, RefreshCw, Star } from 'lucide-react'

export default async function Home() {
  const featuredProducts = await db.query(
    'SELECT * FROM products WHERE featured = true ORDER BY created_at DESC LIMIT 4'
  )

  return (
    <div>
      {/* Hero Section */}
      <section className="bg-gradient-to-r from-emerald-50 to-emerald-100">
        <div className="container mx-auto px-4 py-16 md:py-24">
          <div className="max-w-3xl">
            <h1 className="text-4xl md:text-5xl font-bold text-gray-900 mb-6">
              Discover Amazing Products at <span className="text-emerald-600">Great Prices</span>
            </h1>
            <p className="text-lg text-gray-600 mb-8">
              ShopHub brings you the best selection of electronics, clothing, home goods, and more. 
              Quality products with fast delivery.
            </p>
            <div className="flex flex-col sm:flex-row gap-4">
              <a 
                href="#featured"
                className="bg-emerald-600 text-white px-8 py-3 rounded-lg hover:bg-emerald-700 transition-colors font-medium inline-flex items-center justify-center"
              >
                Shop Now <ArrowRight className="ml-2" size={20} />
              </a>
              <a 
                href="/products"
                className="bg-white text-emerald-600 px-8 py-3 rounded-lg hover:bg-gray-50 transition-colors font-medium inline-flex items-center justify-center border border-emerald-200"
              >
                View All Products
              </a>
            </div>
          </div>
        </div>
      </section>

      {/* Features */}
      <section className="py-12 bg-white">
        <div className="container mx-auto px-4">
          <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
            <div className="text-center">
              <div className="bg-emerald-100 w-12 h-12 rounded-full flex items-center justify-center mx-auto mb-4">
                <Truck className="text-emerald-600" size={24} />
              </div>
              <h3 className="font-semibold mb-2">Free Shipping</h3>
              <p className="text-gray-600 text-sm">On orders over $50</p>
            </div>
            
            <div className="text-center">
              <div className="bg-emerald-100 w-12 h-12 rounded-full flex items-center justify-center mx-auto mb-4">
                <RefreshCw className="text-emerald-600" size={24} />
              </div>
              <h3 className="font-semibold mb-2">30-Day Returns</h3>
              <p className="text-gray-600 text-sm">Easy returns policy</p>
            </div>
            
            <div className="text-center">
              <div className="bg-emerald-100 w-12 h-12 rounded-full flex items-center justify-center mx-auto mb-4">
                <Shield className="text-emerald-600" size={24} />
              </div>
              <h3 className="font-semibold mb-2">Secure Payment</h3>
              <p className="text-gray-600 text-sm">100% secure transactions</p>
            </div>
            
            <div className="text-center">
              <div className="bg-emerald-100 w-12 h-12 rounded-full flex items-center justify-center mx-auto mb-4">
                <Star className="text-emerald-600" size={24} />
              </div>
              <h3 className="font-semibold mb-2">Quality Guarantee</h3>
              <p className="text-gray-600 text-sm">Premium quality products</p>
            </div>
          </div>
        </div>
      </section>

      {/* Featured Products */}
      <section id="featured" className="py-16 bg-gray-50">
        <div className="container mx-auto px-4">
          <div className="flex justify-between items-center mb-8">
            <h2 className="text-3xl font-bold text-gray-900">Featured Products</h2>
            <a 
              href="/products"
              className="text-emerald-600 hover:text-emerald-700 font-medium inline-flex items-center"
            >
              View All <ArrowRight className="ml-2" size={20} />
            </a>
          </div>
          
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
            {featuredProducts.map((product) => (
              <ProductCard key={product.id} product={product} />
            ))}
          </div>
        </div>
      </section>

      {/* Categories */}
      <section className="py-16 bg-white">
        <div className="container mx-auto px-4">
          <h2 className="text-3xl font-bold text-gray-900 mb-8 text-center">Shop By Category</h2>
          
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            <a 
              href="/categories/electronics"
              className="group relative overflow-hidden rounded-lg shadow-md hover:shadow-xl transition-shadow"
            >
              <img 
                src="https://images.pexels.com/photos/356056/pexels-photo-356056.jpeg"
                alt="Electronics"
                className="w-full h-64 object-cover group-hover:scale-105 transition-transform duration-300"
              />
              <div className="absolute inset-0 bg-gradient-to-t from-black/70 to-transparent flex items-end p-6">
                <div>
                  <h3 className="text-2xl font-bold text-white mb-2">Electronics</h3>
                  <p className="text-emerald-200">Latest gadgets & devices</p>
                </div>
              </div>
            </a>
            
            <a 
              href="/categories/clothing"
              className="group relative overflow-hidden rounded-lg shadow-md hover:shadow-xl transition-shadow"
            >
              <img 
                src="https://images.pexels.com/photos/996329/pexels-photo-996329.jpeg"
                alt="Clothing"
                className="w-full h-64 object-cover group-hover:scale-105 transition-transform duration-300"
              />
              <div className="absolute inset-0 bg-gradient-to-t from-black/70 to-transparent flex items-end p-6">
                <div>
                  <h3 className="text-2xl font-bold text-white mb-2">Clothing</h3>
                  <p className="text-emerald-200">Fashion for everyone</p>
                </div>
              </div>
            </a>
            
            <a 
              href="/categories/home"
              className="group relative overflow-hidden rounded-lg shadow-md hover:shadow-xl transition-shadow"
            >
              <img 
                src="https://images.pexels.com/photos/1643383/pexels-photo-1643383.jpeg"
                alt="Home & Garden"
                className="w-full h-64 object-cover group-hover:scale-105 transition-transform duration-300"
              />
              <div className="absolute inset-0 bg-gradient-to-t from-black/70 to-transparent flex items-end p-6">
                <div>
                  <h3 className="text-2xl font-bold text-white mb-2">Home & Garden</h3>
                  <p className="text-emerald-200">Everything for your home</p>
                </div>
              </div>
            </a>
            
            <a 
              href="/categories/sports"
              className="group relative overflow-hidden rounded-lg shadow-md hover:shadow-xl transition-shadow"
            >
              <img 
                src="https://images.pexels.com/photos/863988/pexels-photo-863988.jpeg"
                alt="Sports"
                className="w-full h-64 object-cover group-hover:scale-105 transition-transform duration-300"
              />
              <div className="absolute inset-0 bg-gradient-to-t from-black/70 to-transparent flex items-end p-6">
                <div>
                  <h3 className="text-2xl font-bold text-white mb-2">Sports</h3>
                  <p className="text-emerald-200">Equipment & accessories</p>
                </div>
              </div>
            </a>
          </div>
        </div>
      </section>
    </div>
  )
}
EOF

# Create app/products/page.jsx
cat > app/products/page.jsx << 'EOF'
import { db } from '@/lib/db'
import ProductCard from '@/components/ProductCard'
import CategoryFilter from '@/components/CategoryFilter'

export default async function ProductsPage({ searchParams }) {
  const category = searchParams.category || 'all'
  
  let query = 'SELECT * FROM products'
  let params = []
  
  if (category !== 'all') {
    query += ' WHERE category_id = $1'
    params = [category]
  }
  
  query += ' ORDER BY created_at DESC'
  
  const products = await db.query(query, params)
  const categories = await db.query('SELECT * FROM categories')

  return (
    <div className="container mx-auto px-4 py-8">
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900 mb-2">All Products</h1>
        <p className="text-gray-600">Discover our wide range of products</p>
      </div>
      
      <div className="flex flex-col lg:flex-row gap-8">
        <div className="lg:w-1/4">
          <CategoryFilter categories={categories} currentCategory={category} />
        </div>
        
        <div className="lg:w-3/4">
          <div className="mb-6 flex justify-between items-center">
            <p className="text-gray-600">
              Showing {products.length} product{products.length !== 1 ? 's' : ''}
            </p>
            <select className="border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-emerald-500">
              <option>Sort by: Featured</option>
              <option>Price: Low to High</option>
              <option>Price: High to Low</option>
              <option>Newest First</option>
            </select>
          </div>
          
          {products.length === 0 ? (
            <div className="text-center py-12">
              <p className="text-gray-500 text-lg">No products found in this category</p>
            </div>
          ) : (
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
              {products.map((product) => (
                <ProductCard key={product.id} product={product} />
              ))}
            </div>
          )}
        </div>
      </div>
    </div>
  )
}
EOF

# Create app/products/[id]/page.jsx
cat > app/products/[id]/page.jsx << 'EOF'
import { db } from '@/lib/db'
import { notFound } from 'next/navigation'
import ProductDetail from '@/components/ProductDetail'

export default async function ProductPage({ params }) {
  const product = await db.query(
    'SELECT * FROM products WHERE id = $1',
    [params.id]
  )

  if (!product) {
    notFound()
  }

  return <ProductDetail product={product} />
}
EOF

# Create app/checkout/page.jsx
cat > app/checkout/page.jsx << 'EOF'
'use client'

import { useState, useEffect } from 'react'
import { useRouter } from 'next/navigation'
import { CreditCard, Lock, ArrowLeft } from 'lucide-react'

export default function CheckoutPage() {
  const router = useRouter()
  const [cart, setCart] = useState([])
  const [subtotal, setSubtotal] = useState(0)
  const [isLoading, setIsLoading] = useState(false)
  const [formData, setFormData] = useState({
    name: '',
    email: '',
    address: '',
    city: '',
    zipCode: '',
    cardNumber: '',
    expiry: '',
    cvv: ''
  })

  useEffect(() => {
    const cartData = JSON.parse(localStorage.getItem('shophub-cart') || '[]')
    setCart(cartData)
    
    const total = cartData.reduce((sum, item) => 
      sum + (item.price * item.quantity), 0
    )
    setSubtotal(total)
  }, [])

  const handleInputChange = (e) => {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value
    })
  }

  const handleSubmit = async (e) => {
    e.preventDefault()
    setIsLoading(true)

    // Simulate API call
    setTimeout(() => {
      // Clear cart
      localStorage.removeItem('shophub-cart')
      window.dispatchEvent(new Event('cartUpdated'))
      
      // Redirect to success page
      router.push('/checkout/success')
    }, 1500)
  }

  if (cart.length === 0) {
    return (
      <div className="container mx-auto px-4 py-16 text-center">
        <h1 className="text-2xl font-bold text-gray-900 mb-4">Your cart is empty</h1>
        <p className="text-gray-600 mb-8">Add some products to your cart before checking out.</p>
        <button
          onClick={() => router.push('/products')}
          className="bg-emerald-600 text-white px-6 py-3 rounded-lg hover:bg-emerald-700 transition-colors"
        >
          Continue Shopping
        </button>
      </div>
    )
  }

  return (
    <div className="container mx-auto px-4 py-8">
      <button
        onClick={() => router.back()}
        className="flex items-center text-gray-600 hover:text-emerald-600 mb-8"
      >
        <ArrowLeft size={20} className="mr-2" />
        Back to Cart
      </button>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-12">
        {/* Order Summary */}
        <div>
          <h2 className="text-2xl font-bold text-gray-900 mb-6">Order Summary</h2>
          
          <div className="bg-white rounded-lg border p-6 mb-6">
            {cart.map((item) => (
              <div key={item.id} className="flex items-center py-4 border-b last:border-0">
                <img 
                  src={item.image} 
                  alt={item.name}
                  className="w-16 h-16 object-cover rounded"
                />
                <div className="ml-4 flex-1">
                  <h3 className="font-medium">{item.name}</h3>
                  <p className="text-gray-600 text-sm">Quantity: {item.quantity}</p>
                </div>
                <div className="text-right">
                  <p className="font-semibold">${(item.price * item.quantity).toFixed(2)}</p>
                  <p className="text-gray-600 text-sm">${item.price.toFixed(2)} each</p>
                </div>
              </div>
            ))}
          </div>

          <div className="bg-white rounded-lg border p-6">
            <div className="space-y-3 mb-6">
              <div className="flex justify-between">
                <span className="text-gray-600">Subtotal</span>
                <span className="font-medium">${subtotal.toFixed(2)}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-600">Shipping</span>
                <span className="font-medium">$9.99</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-600">Tax</span>
                <span className="font-medium">${(subtotal * 0.08).toFixed(2)}</span>
              </div>
              <div className="border-t pt-3">
                <div className="flex justify-between text-lg font-bold">
                  <span>Total</span>
                  <span>${(subtotal + 9.99 + (subtotal * 0.08)).toFixed(2)}</span>
                </div>
              </div>
            </div>

            <div className="flex items-center text-sm text-gray-600">
              <Lock size={16} className="mr-2" />
              <span>Secure checkout powered by ShopHub</span>
            </div>
          </div>
        </div>

        {/* Checkout Form */}
        <div>
          <h2 className="text-2xl font-bold text-gray-900 mb-6">Shipping & Payment</h2>
          
          <form onSubmit={handleSubmit} className="space-y-6">
            <div className="bg-white rounded-lg border p-6">
              <h3 className="font-semibold text-gray-900 mb-4">Shipping Information</h3>
              
              <div className="grid grid-cols-2 gap-4 mb-4">
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">
                    Full Name *
                  </label>
                  <input
                    type="text"
                    name="name"
                    required
                    value={formData.name}
                    onChange={handleInputChange}
                    className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                    placeholder="John Doe"
                  />
                </div>
                
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">
                    Email *
                  </label>
                  <input
                    type="email"
                    name="email"
                    required
                    value={formData.email}
                    onChange={handleInputChange}
                    className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                    placeholder="john@example.com"
                  />
                </div>
              </div>

              <div className="mb-4">
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Address *
                </label>
                <input
                  type="text"
                  name="address"
                  required
                  value={formData.address}
                  onChange={handleInputChange}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                  placeholder="123 Main St"
                />
              </div>

              <div className="grid grid-cols-2 gap-4">
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">
                    City *
                  </label>
                  <input
                    type="text"
                    name="city"
                    required
                    value={formData.city}
                    onChange={handleInputChange}
                    className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                    placeholder="New York"
                  />
                </div>
                
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">
                    ZIP Code *
                  </label>
                  <input
                    type="text"
                    name="zipCode"
                    required
                    value={formData.zipCode}
                    onChange={handleInputChange}
                    className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                    placeholder="10001"
                  />
                </div>
              </div>
            </div>

            <div className="bg-white rounded-lg border p-6">
              <h3 className="font-semibold text-gray-900 mb-4">Payment Details</h3>
              
              <div className="flex items-center mb-4">
                <CreditCard className="text-emerald-600 mr-2" size={20} />
                <span className="text-sm text-gray-600">Secure payment processing</span>
              </div>

              <div className="mb-4">
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Card Number *
                </label>
                <input
                  type="text"
                  name="cardNumber"
                  required
                  value={formData.cardNumber}
                  onChange={handleInputChange}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                  placeholder="1234 5678 9012 3456"
                  maxLength="19"
                />
              </div>

              <div className="grid grid-cols-2 gap-4 mb-6">
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">
                    Expiry Date *
                  </label>
                  <input
                    type="text"
                    name="expiry"
                    required
                    value={formData.expiry}
                    onChange={handleInputChange}
                    className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                    placeholder="MM/YY"
                    maxLength="5"
                  />
                </div>
                
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">
                    CVV *
                  </label>
                  <input
                    type="text"
                    name="cvv"
                    required
                    value={formData.cvv}
                    onChange={handleInputChange}
                    className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-transparent"
                    placeholder="123"
                    maxLength="3"
                  />
                </div>
              </div>

              <button
                type="submit"
                disabled={isLoading}
                className={`w-full bg-emerald-600 text-white py-3 rounded-lg font-medium transition-colors ${
                  isLoading 
                    ? 'opacity-50 cursor-not-allowed' 
                    : 'hover:bg-emerald-700'
                }`}
              >
                {isLoading ? 'Processing...' : 'Complete Order'}
              </button>

              <p className="text-xs text-gray-500 mt-4 text-center">
                By completing your purchase, you agree to our Terms of Service.
                Your payment is secure and encrypted.
              </p>
            </div>
          </form>
        </div>
      </div>
    </div>
  )
}
EOF

# Create app/checkout/success/page.jsx
cat > app/checkout/success/page.jsx << 'EOF'
'use client'

import { useEffect, useState } from 'react'
import { CheckCircle, ShoppingBag, Home } from 'lucide-react'
import Link from 'next/link'
import { useSearchParams } from 'next/navigation'

export default function CheckoutSuccess() {
  const searchParams = useSearchParams()
  const orderId = searchParams.get('order') || `ORD-${Date.now()}`
  const [estimatedDelivery, setEstimatedDelivery] = useState('')

  useEffect(() => {
    const deliveryDate = new Date()
    deliveryDate.setDate(deliveryDate.getDate() + 3 + Math.floor(Math.random() * 3))
    setEstimatedDelivery(deliveryDate.toLocaleDateString('en-US', {
      weekday: 'long',
      month: 'long',
      day: 'numeric'
    }))
  }, [])

  return (
    <div className="container mx-auto px-4 py-16">
      <div className="max-w-2xl mx-auto text-center">
        <div className="mb-8">
          <div className="w-20 h-20 bg-emerald-100 rounded-full flex items-center justify-center mx-auto mb-4">
            <CheckCircle size={48} className="text-emerald-600" />
          </div>
          <h1 className="text-3xl font-bold text-gray-900 mb-2">Order Confirmed!</h1>
          <p className="text-gray-600 mb-4">
            Thank you for your purchase. Your order has been successfully placed.
          </p>
          <p className="text-sm text-gray-500">
            Order ID: <span className="font-mono">{orderId}</span>
          </p>
        </div>

        <div className="bg-white rounded-lg border p-6 mb-8">
          <div className="flex items-center justify-center mb-4">
            <ShoppingBag size={24} className="text-emerald-600 mr-2" />
            <h2 className="text-xl font-semibold">What's Next?</h2>
          </div>
          
          <div className="space-y-4 text-left">
            <div className="flex items-start">
              <div className="bg-emerald-50 w-8 h-8 rounded-full flex items-center justify-center mr-3 flex-shrink-0">
                <span className="text-emerald-600 font-semibold">1</span>
              </div>
              <div>
                <h3 className="font-medium mb-1">Order Processing</h3>
                <p className="text-gray-600 text-sm">
                  We're preparing your items for shipment.
                </p>
              </div>
            </div>
            
            <div className="flex items-start">
              <div className="bg-emerald-50 w-8 h-8 rounded-full flex items-center justify-center mr-3 flex-shrink-0">
                <span className="text-emerald-600 font-semibold">2</span>
              </div>
              <div>
                <h3 className="font-medium mb-1">Shipping</h3>
                <p className="text-gray-600 text-sm">
                  Your order will be shipped via our trusted partners.
                  Estimated delivery: <strong>{estimatedDelivery}</strong>
                </p>
              </div>
            </div>
            
            <div className="flex items-start">
              <div className="bg-emerald-50 w-8 h-8 rounded-full flex items-center justify-center mr-3 flex-shrink-0">
                <span className="text-emerald-600 font-semibold">3</span>
              </div>
              <div>
                <h3 className="font-medium mb-1">Delivery</h3>
                <p className="text-gray-600 text-sm">
                  You'll receive tracking information once your order ships.
                </p>
              </div>
            </div>
          </div>
        </div>

        <div className="space-y-4">
          <p className="text-gray-600">
            A confirmation email has been sent to your email address.
            You can also view your order details in your account.
          </p>
          
          <div className="flex flex-col sm:flex-row gap-4 justify-center">
            <Link
              href="/"
              className="bg-emerald-600 text-white px-6 py-3 rounded-lg hover:bg-emerald-700 transition-colors font-medium inline-flex items-center justify-center"
            >
              <Home size={20} className="mr-2" />
              Continue Shopping
            </Link>
            
            <Link
              href="/orders"
              className="bg-white text-emerald-600 px-6 py-3 rounded-lg hover:bg-gray-50 transition-colors font-medium inline-flex items-center justify-center border border-emerald-200"
            >
              View Order Details
            </Link>
          </div>
        </div>
      </div>
    </div>
  )
}
EOF

# Create components/Header.jsx
cat > components/Header.jsx << 'EOF'
'use client'

import { useState, useEffect } from 'react'
import Link from 'next/link'
import { ShoppingCart, Search, Menu, X } from 'lucide-react'
import CartSidebar from './CartSidebar'

export default function Header() {
  const [cartCount, setCartCount] = useState(0)
  const [isCartOpen, setIsCartOpen] = useState(false)
  const [isMenuOpen, setIsMenuOpen] = useState(false)

  useEffect(() => {
    const updateCartCount = () => {
      const cart = JSON.parse(localStorage.getItem('shophub-cart') || '[]')
      const count = cart.reduce((sum, item) => sum + item.quantity, 0)
      setCartCount(count)
    }

    updateCartCount()
    window.addEventListener('cartUpdated', updateCartCount)
    
    return () => window.removeEventListener('cartUpdated', updateCartCount)
  }, [])

  return (
    <>
      <header className="sticky top-0 z-50 bg-white shadow-md">
        <div className="container mx-auto px-4 py-4">
          <div className="flex items-center justify-between">
            <div className="flex items-center space-x-4">
              <button 
                className="lg:hidden"
                onClick={() => setIsMenuOpen(!isMenuOpen)}
              >
                {isMenuOpen ? <X size={24} /> : <Menu size={24} />}
              </button>
              <Link href="/" className="text-2xl font-bold text-emerald-600">
                ShopHub
              </Link>
            </div>

            <nav className={`${isMenuOpen ? 'block' : 'hidden'} lg:block absolute lg:relative top-16 lg:top-0 left-0 w-full lg:w-auto bg-white lg:bg-transparent shadow-lg lg:shadow-none`}>
              <ul className="flex flex-col lg:flex-row lg:items-center lg:space-x-6 p-4 lg:p-0">
                <li>
                  <Link href="/" className="block py-2 text-gray-700 hover:text-emerald-600">
                    Home
                  </Link>
                </li>
                <li>
                  <Link href="/products" className="block py-2 text-gray-700 hover:text-emerald-600">
                    All Products
                  </Link>
                </li>
                <li>
                  <Link href="/categories/electronics" className="block py-2 text-gray-700 hover:text-emerald-600">
                    Electronics
                  </Link>
                </li>
                <li>
                  <Link href="/categories/clothing" className="block py-2 text-gray-700 hover:text-emerald-600">
                    Clothing
                  </Link>
                </li>
                <li>
                  <Link href="/categories/home" className="block py-2 text-gray-700 hover:text-emerald-600">
                    Home & Garden
                  </Link>
                </li>
                <li>
                  <Link href="/categories/sports" className="block py-2 text-gray-700 hover:text-emerald-600">
                    Sports
                  </Link>
                </li>
              </ul>
            </nav>

            <div className="flex items-center space-x-4">
              <div className="relative hidden md:block">
                <input
                  type="text"
                  placeholder="Search products..."
                  className="pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-emerald-500"
                />
                <Search className="absolute left-3 top-2.5 text-gray-400" size={20} />
              </div>

              <button 
                onClick={() => setIsCartOpen(true)}
                className="relative p-2 hover:bg-gray-100 rounded-lg transition-colors"
              >
                <ShoppingCart size={24} className="text-gray-700" />
                {cartCount > 0 && (
                  <span className="absolute -top-1 -right-1 bg-emerald-600 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">
                    {cartCount}
                  </span>
                )}
              </button>
            </div>
          </div>
        </div>
      </header>

      <CartSidebar isOpen={isCartOpen} onClose={() => setIsCartOpen(false)} />
    </>
  )
}
EOF

# Create components/Footer.jsx
cat > components/Footer.jsx << 'EOF'
export default function Footer() {
  return (
    <footer className="bg-gray-900 text-white mt-16">
      <div className="container mx-auto px-4 py-12">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
          <div>
            <h3 className="text-2xl font-bold text-white mb-4">ShopHub</h3>
            <p className="text-gray-400">
              Your one-stop destination for amazing products at great prices.
            </p>
          </div>
          
          <div>
            <h4 className="font-semibold mb-4">Quick Links</h4>
            <ul className="space-y-2">
              <li><a href="/" className="text-gray-400 hover:text-white">Home</a></li>
              <li><a href="/products" className="text-gray-400 hover:text-white">Products</a></li>
              <li><a href="/about" className="text-gray-400 hover:text-white">About Us</a></li>
              <li><a href="/contact" className="text-gray-400 hover:text-white">Contact</a></li>
            </ul>
          </div>
          
          <div>
            <h4 className="font-semibold mb-4">Customer Service</h4>
            <ul className="space-y-2">
              <li><a href="/help" className="text-gray-400 hover:text-white">Help Center</a></li>
              <li><a href="/shipping" className="text-gray-400 hover:text-white">Shipping Info</a></li>
              <li><a href="/returns" className="text-gray-400 hover:text-white">Returns & Exchanges</a></li>
              <li><a href="/faq" className="text-gray-400 hover:text-white">FAQ</a></li>
            </ul>
          </div>
          
          <div>
            <h4 className="font-semibold mb-4">Stay Connected</h4>
            <p className="text-gray-400 mb-4">
              Subscribe to our newsletter for the latest updates and deals.
            </p>
            <div className="flex">
              <input
                type="email"
                placeholder="Your email"
                className="flex-1 px-4 py-2 rounded-l-lg text-gray-900"
              />
              <button className="bg-emerald-600 px-4 py-2 rounded-r-lg hover:bg-emerald-700">
                Subscribe
              </button>
            </div>
          </div>
        </div>
        
        <div className="border-t border-gray-800 mt-8 pt-8 text-center text-gray-400">
          <p>&copy; {new Date().getFullYear()} ShopHub. All rights reserved.</p>
        </div>
      </div>
    </footer>
  )
}
EOF

# Create components/ProductCard.jsx
cat > components/ProductCard.jsx << 'EOF'
'use client'

import { ShoppingCart, Star } from 'lucide-react'
import Link from 'next/link'

export default function ProductCard({ product }) {
  const addToCart = () => {
    const cart = JSON.parse(localStorage.getItem('shophub-cart') || '[]')
    const existingItem = cart.find(item => item.id === product.id)
    
    if (existingItem) {
      existingItem.quantity += 1
    } else {
      cart.push({
        id: product.id,
        name: product.name,
        price: product.price,
        image: product.image_url,
        quantity: 1
      })
    }
    
    localStorage.setItem('shophub-cart', JSON.stringify(cart))
    window.dispatchEvent(new Event('cartUpdated'))
    
    // Show notification
    alert('Added to cart!')
  }

  return (
    <div className="bg-white rounded-lg shadow-md overflow-hidden hover:shadow-lg transition-shadow">
      <Link href={`/products/${product.id}`}>
        <div className="relative h-48 overflow-hidden">
          <img 
            src={product.image_url} 
            alt={product.name}
            className="w-full h-full object-cover hover:scale-105 transition-transform duration-300"
          />
          {product.featured && (
            <span className="absolute top-2 left-2 bg-emerald-600 text-white text-xs px-2 py-1 rounded">
              Featured
            </span>
          )}
          {product.stock < 10 && product.stock > 0 && (
            <span className="absolute top-2 right-2 bg-amber-500 text-white text-xs px-2 py-1 rounded">
              Low Stock
            </span>
          )}
        </div>
      </Link>
      
      <div className="p-4">
        <div className="flex justify-between items-start mb-2">
          <Link href={`/products/${product.id}`}>
            <h3 className="font-semibold text-gray-800 hover:text-emerald-600 line-clamp-1">
              {product.name}
            </h3>
          </Link>
          <div className="flex items-center">
            <Star size={14} className="fill-yellow-400 text-yellow-400" />
            <span className="text-sm text-gray-600 ml-1">4.5</span>
          </div>
        </div>
        
        <p className="text-gray-600 text-sm mb-3 line-clamp-2">
          {product.description}
        </p>
        
        <div className="flex items-center justify-between">
          <div>
            <span className="text-lg font-bold text-emerald-600">
              ${product.price.toFixed(2)}
            </span>
            <div className="flex items-center mt-1">
              <span className={`text-xs ${product.stock > 0 ? 'text-green-600' : 'text-red-600'}`}>
                {product.stock > 0 ? `${product.stock} in stock` : 'Out of stock'}
              </span>
            </div>
          </div>
          
          <button 
            onClick={addToCart}
            disabled={product.stock === 0}
            className={`flex items-center space-x-1 px-3 py-2 rounded-lg transition-colors ${
              product.stock > 0 
                ? 'bg-emerald-50 text-emerald-600 hover:bg-emerald-100' 
                : 'bg-gray-100 text-gray-400 cursor-not-allowed'
            }`}
          >
            <ShoppingCart size={18} />
            <span className="text-sm">Add</span>
          </button>
        </div>
      </div>
    </div>
  )
}
EOF

# Create components/CartSidebar.jsx
cat > components/CartSidebar.jsx << 'EOF'
'use client'

import { useState, useEffect } from 'react'
import { X, Plus, Minus, ShoppingBag } from 'lucide-react'
import { useRouter } from 'next/navigation'

export default function CartSidebar({ isOpen, onClose }) {
  const [cart, setCart] = useState([])
  const [subtotal, setSubtotal] = useState(0)
  const router = useRouter()

  useEffect(() => {
    const cartData = JSON.parse(localStorage.getItem('shophub-cart') || '[]')
    setCart(cartData)
    
    const total = cartData.reduce((sum, item) => 
      sum + (item.price * item.quantity), 0
    )
    setSubtotal(total)
  }, [isOpen])

  const updateQuantity = (productId, newQuantity) => {
    if (newQuantity < 1) {
      removeFromCart(productId)
      return
    }

    const updatedCart = cart.map(item => 
      item.id === productId ? { ...item, quantity: newQuantity } : item
    )
    
    localStorage.setItem('shophub-cart', JSON.stringify(updatedCart))
    setCart(updatedCart)
    window.dispatchEvent(new Event('cartUpdated'))
  }

  const removeFromCart = (productId) => {
    const updatedCart = cart.filter(item => item.id !== productId)
    localStorage.setItem('shophub-cart', JSON.stringify(updatedCart))
    setCart(updatedCart)
    window.dispatchEvent(new Event('cartUpdated'))
  }

  const proceedToCheckout = () => {
    onClose()
    router.push('/checkout')
  }

  return (
    <div className={`fixed inset-0 z-50 ${isOpen ? 'block' : 'hidden'}`}>
      <div 
        className="fixed inset-0 bg-black bg-opacity-50"
        onClick={onClose}
      />
      
      <div className="fixed inset-y-0 right-0 w-full max-w-md bg-white shadow-xl transition-transform transform translate-x-0">
        <div className="flex flex-col h-full">
          <div className="flex items-center justify-between p-6 border-b">
            <div className="flex items-center space-x-2">
              <ShoppingBag size={24} />
              <h2 className="text-xl font-semibold">Shopping Cart</h2>
            </div>
            <button onClick={onClose} className="p-2 hover:bg-gray-100 rounded-lg">
              <X size={24} />
            </button>
          </div>

          <div className="flex-1 overflow-y-auto p-6">
            {cart.length === 0 ? (
              <div className="text-center py-12">
                <ShoppingBag size={64} className="mx-auto text-gray-300 mb-4" />
                <p className="text-gray-500">Your cart is empty</p>
                <button 
                  onClick={onClose}
                  className="mt-4 text-emerald-600 hover:text-emerald-700"
                >
                  Continue Shopping
                </button>
              </div>
            ) : (
              <div className="space-y-4">
                {cart.map((item) => (
                  <div key={item.id} className="flex items-center space-x-4 p-4 bg-gray-50 rounded-lg">
                    <img 
                      src={item.image} 
                      alt={item.name}
                      className="w-20 h-20 object-cover rounded"
                    />
                    <div className="flex-1">
                      <h3 className="font-medium">{item.name}</h3>
                      <p className="text-emerald-600 font-semibold">
                        ${item.price.toFixed(2)}
                      </p>
                      <div className="flex items-center space-x-2 mt-2">
                        <button 
                          onClick={() => updateQuantity(item.id, item.quantity - 1)}
                          className="p-1 hover:bg-gray-200 rounded"
                        >
                          <Minus size={16} />
                        </button>
                        <span className="px-3 py-1 bg-white border rounded">
                          {item.quantity}
                        </span>
                        <button 
                          onClick={() => updateQuantity(item.id, item.quantity + 1)}
                          className="p-1 hover:bg-gray-200 rounded"
                        >
                          <Plus size={16} />
                        </button>
                        <button 
                          onClick={() => removeFromCart(item.id)}
                          className="ml-4 text-red-500 hover:text-red-700 text-sm"
                        >
                          Remove
                        </button>
                      </div>
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>

          {cart.length > 0 && (
            <div className="border-t p-6">
              <div className="space-y-2 mb-6">
                <div className="flex justify-between">
                  <span>Subtotal</span>
                  <span className="font-semibold">${subtotal.toFixed(2)}</span>
                </div>
                <div className="flex justify-between">
                  <span>Shipping</span>
                  <span>Calculated at checkout</span>
                </div>
                <div className="flex justify-between text-lg font-bold pt-2 border-t">
                  <span>Total</span>
                  <span>${subtotal.toFixed(2)}</span>
                </div>
              </div>
              
              <button 
                onClick={proceedToCheckout}
                className="w-full bg-emerald-600 text-white py-3 rounded-lg hover:bg-emerald-700 transition-colors font-medium"
              >
                Proceed to Checkout
              </button>
              
              <button 
                onClick={onClose}
                className="w-full mt-3 py-3 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors"
              >
                Continue Shopping
              </button>
            </div>
          )}
        </div>
      </div>
    </div>
  )
}
EOF

# Create components/ProductDetail.jsx
cat > components/ProductDetail.jsx << 'EOF'
'use client'

import { useState } from 'react'
import { ShoppingCart, Truck, Shield, RefreshCw, Star } from 'lucide-react'

export default function ProductDetail({ product }) {
  const [quantity, setQuantity] = useState(1)

  const addToCart = () => {
    const cart = JSON.parse(localStorage.getItem('shophub-cart') || '[]')
    const existingItem = cart.find(item => item.id === product.id)
    
    if (existingItem) {
      existingItem.quantity += quantity
    } else {
      cart.push({
        id: product.id,
        name: product.name,
        price: product.price,
        image: product.image_url,
        quantity: quantity
      })
    }
    
    localStorage.setItem('shophub-cart', JSON.stringify(cart))
    window.dispatchEvent(new Event('cartUpdated'))
    
    alert(`Added ${quantity} ${product.name} to cart!`)
  }

  const imageUrls = [
    product.image_url,
    'https://images.pexels.com/photos/90946/pexels-photo-90946.jpeg',
    'https://images.pexels.com/photos/214487/pexels-photo-214487.jpeg',
    'https://images.pexels.com/photos/40751/running-runner-long-distance-fitness-40751.jpeg'
  ]

  return (
    <div className="container mx-auto px-4 py-8">
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-12">
        {/* Image Gallery */}
        <div>
          <div className="mb-4 rounded-lg overflow-hidden">
            <img 
              src={imageUrls[0]} 
              alt={product.name}
              className="w-full h-96 object-cover"
            />
          </div>
          
          <div className="flex space-x-2">
            {imageUrls.map((url, index) => (
              <button
                key={index}
                className={`w-20 h-20 rounded-lg overflow-hidden border-2 ${
                  index === 0 ? 'border-emerald-500' : 'border-gray-200'
                }`}
              >
                <img 
                  src={url} 
                  alt={`${product.name} view ${index + 1}`}
                  className="w-full h-full object-cover"
                />
              </button>
            ))}
          </div>
        </div>

        {/* Product Info */}
        <div>
          <div className="mb-4">
            {product.featured && (
              <span className="inline-block bg-emerald-100 text-emerald-800 text-sm px-3 py-1 rounded-full mb-2">
                Featured Product
              </span>
            )}
            <h1 className="text-3xl font-bold text-gray-900 mb-2">{product.name}</h1>
            <div className="flex items-center space-x-4 mb-4">
              <div className="flex items-center">
                {[1, 2, 3, 4, 5].map((star) => (
                  <Star 
                    key={star}
                    size={20} 
                    className={`${star <= 4 ? 'fill-yellow-400 text-yellow-400' : 'text-gray-300'}`}
                  />
                ))}
                <span className="ml-2 text-gray-600">4.5 (128 reviews)</span>
              </div>
              <span className={`px-2 py-1 text-sm rounded ${
                product.stock > 0 
                  ? 'bg-green-100 text-green-800' 
                  : 'bg-red-100 text-red-800'
              }`}>
                {product.stock > 0 ? 'In Stock' : 'Out of Stock'}
              </span>
            </div>
          </div>

          <div className="mb-6">
            <span className="text-4xl font-bold text-emerald-600">
              ${product.price.toFixed(2)}
            </span>
            <p className="text-gray-500 line-through text-lg">${(product.price * 1.2).toFixed(2)}</p>
          </div>

          <div className="mb-8">
            <p className="text-gray-700 leading-relaxed">{product.description}</p>
          </div>

          {/* Quantity Selector */}
          <div className="mb-8">
            <p className="text-gray-700 mb-2">Quantity</p>
            <div className="flex items-center space-x-4">
              <div className="flex items-center border border-gray-300 rounded-lg">
                <button 
                  onClick={() => setQuantity(Math.max(1, quantity - 1))}
                  className="px-4 py-2 hover:bg-gray-50"
                >
                  -
                </button>
                <span className="px-4 py-2 min-w-[60px] text-center">{quantity}</span>
                <button 
                  onClick={() => setQuantity(Math.min(product.stock, quantity + 1))}
                  className="px-4 py-2 hover:bg-gray-50"
                >
                  +
                </button>
              </div>
              <span className="text-gray-600">
                {product.stock} units available
              </span>
            </div>
          </div>

          {/* Action Buttons */}
          <div className="flex space-x-4 mb-8">
            <button 
              onClick={addToCart}
              disabled={product.stock === 0}
              className={`flex-1 py-3 px-6 rounded-lg font-medium transition-colors ${
                product.stock > 0
                  ? 'bg-emerald-600 text-white hover:bg-emerald-700'
                  : 'bg-gray-200 text-gray-400 cursor-not-allowed'
              }`}
            >
              <ShoppingCart className="inline mr-2" size={20} />
              Add to Cart
            </button>
            <button 
              disabled={product.stock === 0}
              className={`flex-1 py-3 px-6 rounded-lg font-medium transition-colors ${
                product.stock > 0
                  ? 'bg-gray-900 text-white hover:bg-black'
                  : 'bg-gray-200 text-gray-400 cursor-not-allowed'
              }`}
            >
              Buy Now
            </button>
          </div>

          {/* Features */}
          <div className="grid grid-cols-3 gap-4 py-6 border-t border-b">
            <div className="text-center">
              <Truck className="text-emerald-600 mx-auto mb-2" size={24} />
              <p className="text-sm text-gray-600">Free Shipping</p>
            </div>
            <div className="text-center">
              <Shield className="text-emerald-600 mx-auto mb-2" size={24} />
              <p className="text-sm text-gray-600">2-Year Warranty</p>
            </div>
            <div className="text-center">
              <RefreshCw className="text-emerald-600 mx-auto mb-2" size={24} />
              <p className="text-sm text-gray-600">30-Day Returns</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}
EOF

# Create components/CategoryFilter.jsx
cat > components/CategoryFilter.jsx << 'EOF'
'use client'

import { useRouter } from 'next/navigation'
import { Filter } from 'lucide-react'

export default function CategoryFilter({ categories, currentCategory }) {
  const router = useRouter()

  const handleCategoryChange = (categoryId) => {
    if (categoryId === 'all') {
      router.push('/products')
    } else {
      router.push(`/products?category=${categoryId}`)
    }
  }

  return (
    <div className="bg-white p-6 rounded-lg shadow-sm border">
      <div className="flex items-center mb-4">
        <Filter size={20} className="text-emerald-600 mr-2" />
        <h3 className="font-semibold text-gray-900">Categories</h3>
      </div>
      
      <div className="space-y-2">
        <button
          onClick={() => handleCategoryChange('all')}
          className={`w-full text-left px-4 py-2 rounded-lg transition-colors ${
            currentCategory === 'all' 
              ? 'bg-emerald-50 text-emerald-600 font-medium' 
              : 'hover:bg-gray-50'
          }`}
        >
          All Categories
        </button>
        
        {categories.map((category) => (
          <button
            key={category.id}
            onClick={() => handleCategoryChange(category.id)}
            className={`w-full text-left px-4 py-2 rounded-lg transition-colors ${
              currentCategory === category.id
                ? 'bg-emerald-50 text-emerald-600 font-medium' 
                : 'hover:bg-gray-50'
            }`}
          >
            {category.name}
          </button>
        ))}
      </div>
    </div>
  )
}
EOF

# Create lib/db.js
cat > lib/db.js << 'EOF'
// Mock database for development
// In production, replace with actual Bolt Database client

const mockProducts = [
  {
    id: 'prod1',
    name: 'Wireless Headphones',
    description: 'Premium noise-cancelling wireless headphones with 30-hour battery life',
    price: 199.99,
    stock: 50,
    category_id: 'cat1',
    image_url: 'https://images.pexels.com/photos/3394666/pexels-photo-3394666.jpeg',
    featured: true
  },
  {
    id: 'prod2',
    name: 'Smartphone Pro',
    description: 'Latest smartphone with advanced camera and 5G connectivity',
    price: 899.99,
    stock: 30,
    category_id: 'cat1',
    image_url: 'https://images.pexels.com/photos/799443/pexels-photo-799443.jpeg',
    featured: false
  },
  {
    id: 'prod3',
    name: 'Laptop Ultra',
    description: 'Thin and light laptop with powerful performance for professionals',
    price: 1299.99,
    stock: 25,
    category_id: 'cat1',
    image_url: 'https://images.pexels.com/photos/18105/pexels-photo.jpg',
    featured: true
  },
  {
    id: 'prod4',
    name: 'Smart Watch',
    description: 'Fitness tracker with heart rate monitor and GPS',
    price: 249.99,
    stock: 100,
    category_id: 'cat1',
    image_url: 'https://images.pexels.com/photos/437037/pexels-photo-437037.jpeg',
    featured: false
  },
  {
    id: 'prod5',
    name: 'Cotton T-Shirt',
    description: '100% cotton comfortable t-shirt in various colors',
    price: 24.99,
    stock: 200,
    category_id: 'cat2',
    image_url: 'https://images.pexels.com/photos/2294342/pexels-photo-2294342.jpeg',
    featured: false
  },
  {
    id: 'prod6',
    name: 'Designer Jeans',
    description: 'Premium denim jeans with modern fit',
    price: 89.99,
    stock: 75,
    category_id: 'cat2',
    image_url: 'https://images.pexels.com/photos/1082529/pexels-photo-1082529.jpeg',
    featured: true
  },
  {
    id: 'prod7',
    name: 'Winter Jacket',
    description: 'Waterproof winter jacket with thermal insulation',
    price: 149.99,
    stock: 40,
    category_id: 'cat2',
    image_url: 'https://images.pexels.com/photos/1300550/pexels-photo-1300550.jpeg',
    featured: false
  },
  {
    id: 'prod8',
    name: 'Running Shoes',
    description: 'Lightweight running shoes with cushion technology',
    price: 119.99,
    stock: 60,
    category_id: 'cat2',
    image_url: 'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg',
    featured: true
  }
];

const mockCategories = [
  { id: 'cat1', name: 'Electronics', description: 'Latest gadgets and electronics' },
  { id: 'cat2', name: 'Clothing', description: 'Fashionable clothing for all' },
  { id: 'cat3', name: 'Home & Garden', description: 'Everything for your home and garden' },
  { id: 'cat4', name: 'Sports', description: 'Sports equipment and accessories' }
];

// Mock database client
export const db = {
  query: async (sql, params = []) => {
    // Simple mock query parser for development
    if (sql.includes('SELECT * FROM products WHERE featured = true')) {
      return mockProducts.filter(p => p.featured);
    }
    
    if (sql.includes('SELECT * FROM products WHERE id = $1')) {
      return mockProducts.find(p => p.id === params[0]);
    }
    
    if (sql.includes('SELECT * FROM products')) {
      if (params[0]) {
        return mockProducts.filter(p => p.category_id === params[0]);
      }
      return mockProducts;
    }
    
    if (sql.includes('SELECT * FROM categories')) {
      return mockCategories;
    }
    
    return [];
  }
};
EOF

# Create database schema SQL file
cat > database-schema.sql << 'EOF'
-- ShopHub Database Schema
-- Run this in your Bolt Database

CREATE TABLE IF NOT EXISTS categories (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INTEGER NOT NULL,
    category_id TEXT NOT NULL,
    image_url TEXT,
    featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE IF NOT EXISTS cart_items (
    id TEXT PRIMARY KEY,
    session_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE IF NOT EXISTS orders (
    id TEXT PRIMARY KEY,
    session_id TEXT NOT NULL,
    customer_name TEXT NOT NULL,
    customer_email TEXT NOT NULL,
    customer_address TEXT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status TEXT DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_items (
    id TEXT PRIMARY KEY,
    order_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    price_at_time DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Enable Row Level Security
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE cart_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

-- Insert sample categories
INSERT INTO categories (id, name, description) VALUES
    ('cat1', 'Electronics', 'Latest gadgets and electronics'),
    ('cat2', 'Clothing', 'Fashionable clothing for all'),
    ('cat3', 'Home & Garden', 'Everything for your home and garden'),
    ('cat4', 'Sports', 'Sports equipment and accessories');

-- Insert sample products
INSERT INTO products (id, name, description, price, stock, category_id, image_url, featured) VALUES
    ('prod1', 'Wireless Headphones', 'Premium noise-cancelling wireless headphones with 30-hour battery life', 199.99, 50, 'cat1', 'https://images.pexels.com/photos/3394666/pexels-photo-3394666.jpeg', TRUE),
    ('prod2', 'Smartphone Pro', 'Latest smartphone with advanced camera and 5G connectivity', 899.99, 30, 'cat1', 'https://images.pexels.com/photos/799443/pexels-photo-799443.jpeg', FALSE),
    ('prod3', 'Laptop Ultra', 'Thin and light laptop with powerful performance for professionals', 1299.99, 25, 'cat1', 'https://images.pexels.com/photos/18105/pexels-photo.jpg', TRUE),
    ('prod4', 'Smart Watch', 'Fitness tracker with heart rate monitor and GPS', 249.99, 100, 'cat1', 'https://images.pexels.com/photos/437037/pexels-photo-437037.jpeg', FALSE),
    ('prod5', 'Cotton T-Shirt', '100% cotton comfortable t-shirt in various colors', 24.99, 200, 'cat2', 'https://images.pexels.com/photos/2294342/pexels-photo-2294342.jpeg', FALSE),
    ('prod6', 'Designer Jeans', 'Premium denim jeans with modern fit', 89.99, 75, 'cat2', 'https://images.pexels.com/photos/1082529/pexels-photo-1082529.jpeg', TRUE),
    ('prod7', 'Winter Jacket', 'Waterproof winter jacket with thermal insulation', 149.99, 40, 'cat2', 'https://images.pexels.com/photos/1300550/pexels-photo-1300550.jpeg', FALSE),
    ('prod8', 'Running Shoes', 'Lightweight running shoes with cushion technology', 119.99, 60, 'cat2', 'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg', TRUE),
    ('prod9', 'Coffee Maker', 'Programmable coffee maker with thermal carafe', 79.99, 35, 'cat3', 'https://images.pexels.com/photos/719396/pexels-photo-719396.jpeg', FALSE),
    ('prod10', 'Blender Pro', 'High-speed blender for smoothies and soups', 129.99, 45, 'cat3', 'https://images.pexels.com/photos/4397919/pexels-photo-4397919.jpeg', TRUE),
    ('prod11', 'Garden Set', 'Complete gardening tool set with storage case', 49.99, 80, 'cat3', 'https://images.pexels.com/photos/6208081/pexels-photo-6208081.jpeg', FALSE),
    ('prod12', 'Desk Lamp', 'Adjustable LED desk lamp with touch controls', 34.99, 120, 'cat3', 'https://images.pexels.com/photos/1176516/pexels-photo-1176516.jpeg', FALSE),
    ('prod13', 'Yoga Mat', 'Non-slip yoga mat with carrying strap', 29.99, 150, 'cat4', 'https://images.pexels.com/photos/1812963/pexels-photo-1812963.jpeg', TRUE),
    ('prod14', 'Dumbbell Set', 'Adjustable dumbbell set 5-25kg', 149.99, 30, 'cat4', 'https://images.pexels.com/photos/221247/pexels-photo-221247.jpeg', FALSE),
    ('prod15', 'Basketball', 'Official size basketball with grip texture', 24.99, 90, 'cat4', 'https://images.pexels.com/photos/4971634/pexels-photo-4971634.jpeg', FALSE),
    ('prod16', 'Camping Tent', '4-person waterproof camping tent', 199.99, 20, 'cat4', 'https://images.pexels.com/photos/803891/pexels-photo-803891.jpeg', TRUE);
EOF

echo "✅ ShopHub project setup completed!"
echo ""
echo "📦 Next steps:"
echo "1. cd shophub"
echo "2. npm install"
echo "3. Update .env.local with your Bolt Database credentials"
echo "4. Run database-schema.sql in your Bolt Database"
echo "5. npm run dev"
echo ""
echo "🌐 Your app will be available at: http://localhost:3000"