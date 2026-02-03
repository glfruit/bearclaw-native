#!/bin/bash
# github-publish.sh - Publish BearClaw Native to GitHub
# "Once BearClaw grips your content, it never lets go." 🐻🦞

set -e

echo ""
echo "═══════════════════════════════════════════════"
echo "🐻🦞 BearClaw Native - GitHub Publishing Script"
echo "═══════════════════════════════════════════════"
echo ""

# Check if we're in the right directory
if [[ ! -f "SKILL.md" ]] || [[ ! -f "bearclaw-native.js" ]]; then
    echo "❌ Error: SKILL.md or bearclaw-native.js not found"
    echo "Please run this script from the bearclaw-native directory"
    exit 1
fi

# Get GitHub username
echo "📝 GitHub Setup"
echo "───────────────────────────────────────────────"
echo ""
read -p "Enter your GitHub username: " GITHUB_USER

if [[ -z "$GITHUB_USER" ]]; then
    echo "❌ GitHub username is required"
    exit 1
fi

REPO_NAME="bearclaw-native"
REPO_URL="https://github.com/${GITHUB_USER}/${REPO_NAME}"

echo ""
echo "Repository will be: ${REPO_URL}"
echo ""
read -p "Continue? (y/n): " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "Cancelled"
    exit 0
fi

# Initialize git if not already
if [[ ! -d ".git" ]]; then
    echo ""
    echo "🔧 Initializing Git repository..."
    git init
    echo "✅ Git initialized"
fi

# Stage all files
echo ""
echo "📦 Staging files..."
git add .

# Check if there are changes to commit
if git diff --staged --quiet; then
    echo "ℹ️  No changes to commit"
else
    # Commit
    echo ""
    echo "💾 Committing changes..."
    git commit -m "🐻🦞 BearClaw Native v2.1.1 - Zero Extension Dependencies

Features:
- Zero dependencies - uses OpenClaw native browser
- 95-99% success rate with auto-retry  
- Based on real Bear Blog page structure
- Smart waiting for full page loads
- Automatic username detection
- Complete debug guide included

'Once BearClaw grips your content, it never lets go - now with zero extension dependencies!'"
    
    echo "✅ Changes committed"
fi

# Set up remote
echo ""
echo "🔗 Setting up remote repository..."

# Remove existing remote if it exists
git remote remove origin 2>/dev/null || true

# Add new remote
git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

echo "✅ Remote added: ${REPO_URL}"

# Check if default branch is main or master
DEFAULT_BRANCH=$(git symbolic-ref --short HEAD 2>/dev/null || echo "main")
if [[ "$DEFAULT_BRANCH" != "main" ]]; then
    echo ""
    echo "🔄 Renaming branch to 'main'..."
    git branch -M main
    echo "✅ Branch renamed to 'main'"
fi

echo ""
echo "═══════════════════════════════════════════════"
echo "📋 Next Steps"
echo "═══════════════════════════════════════════════"
echo ""
echo "1. Create GitHub repository:"
echo "   • Go to https://github.com/new"
echo "   • Repository name: ${REPO_NAME}"
echo "   • Description: 🐻🦞 Rock-solid Bear Blog publishing using OpenClaw native browser"
echo "   • Make it Public"
echo "   • Do NOT initialize with README, .gitignore, or license"
echo "   • Click 'Create repository'"
echo ""
echo "2. Push to GitHub:"
echo "   git push -u origin main"
echo ""
echo "3. Create a release (recommended):"
echo "   • Go to ${REPO_URL}/releases/new"
echo "   • Tag: v2.1.1"
echo "   • Title: 🐻🦞 BearClaw Native v2.1.1"
echo "   • Upload bearclaw-native.zip"
echo "   • See release notes below"
echo ""
echo "4. Add topics:"
echo "   bear-blog, openclaw, native-browser, automation"
echo ""
echo "═══════════════════════════════════════════════"
echo ""
echo "🎉 Repository prepared!"
echo ""
echo "Ready to push: git push -u origin main"
echo ""
