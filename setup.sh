#!/bin/bash

# Next.js MongoDB Boilerplate Setup Script
# This script helps you get started with the boilerplate quickly

set -e

echo "🚀 Next.js MongoDB Boilerplate Setup"
echo "===================================="

# Check if pnpm is installed
if ! command -v pnpm &> /dev/null; then
    echo "❌ pnpm is not installed. Please install it first:"
    echo "   npm install -g pnpm"
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install it first."
    exit 1
fi

echo "📦 Installing dependencies..."
pnpm install

echo "🔐 Generating secure secrets..."
pnpm generate:secrets

echo "🐳 Starting Docker development environment..."
pnpm docker:dev

echo "✅ Setup complete!"
echo ""
echo "🚀 To start development:"
echo "   pnpm dev"
echo ""
echo "📚 Useful commands:"
echo "   pnpm build          - Build for production"
echo "   pnpm test           - Run tests"
echo "   pnpm test:e2e       - Run E2E tests"
echo "   pnpm lint           - Run linter"
echo "   pnpm type-check     - Run TypeScript check"
echo ""
echo "📖 Documentation:"
echo "   LOCAL_SETUP.md      - Complete setup guide"
echo "   DEPLOYMENT.md       - Deployment instructions"
echo "   README.md           - Project overview"