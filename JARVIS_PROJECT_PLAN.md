# Project Jarvis - Development Plan

> Your personal AI assistant, running locally on M4 MacBook Air

---

## Project Overview

**Goal:** Transform Khoj into "Jarvis" - a minimal, clean, dark-themed personal AI that runs completely offline.

**Platform:** M4 MacBook Air (Apple Silicon)

**Core Principles:**
- Works without internet
- Private - all data stays on your machine
- Minimal, clean, dark aesthetic
- Testable milestones at each phase

---

## Phase 1: Foundation (Make It Run Locally)

### Objective
Get Khoj running on your Mac with a local AI model. No customization yet - just prove it works offline.

### What We'll Do
1. Install Docker Desktop for Mac
2. Set up Ollama with a local AI model
3. Configure Khoj to use local LLM instead of cloud APIs
4. Disable telemetry (phone-home)
5. Verify core features work without internet

### Configuration Changes
- `KHOJ_TELEMETRY_DISABLE=True`
- `OPENAI_BASE_URL=http://host.docker.internal:11434/v1/`
- Remove all cloud API keys

### Milestone Test ✓
**"The Airplane Test"**
1. Turn off WiFi completely
2. Open Jarvis in browser (localhost:42110)
3. Ask it a question → Get a response
4. Upload a document → It gets indexed
5. Search for content in that document → Find it

**Success = All 5 steps work with WiFi OFF**

---

## Phase 2: Rebrand to Jarvis

### Objective
Change all visible branding from "Khoj" to "Jarvis". Still using default styling, but it's YOUR product now.

### What We'll Do
1. Change application name in configs
2. Update page titles and meta tags
3. Replace logo/favicon
4. Update welcome messages and UI text
5. Change browser tab title

### Files to Modify
- `src/interface/web/app/layout.tsx` - App metadata
- `src/interface/web/public/` - Favicon and icons
- `src/interface/web/app/page.tsx` - Landing page
- Various component files with "Khoj" text

### Milestone Test ✓
**"The Brand Test"**
1. Open the app in browser
2. Check browser tab says "Jarvis"
3. Look at the UI - no "Khoj" visible anywhere
4. Welcome message mentions "Jarvis"
5. About/settings pages show "Jarvis"

**Success = Zero instances of "Khoj" visible to user**

---

## Phase 3: Dark Theme Foundation

### Objective
Implement the core dark color scheme. Minimal and clean - not just "dark mode toggle" but dark-first design.

### Design Tokens
```
Background:      #0a0a0a (near black)
Surface:         #141414 (cards, containers)
Border:          #262626 (subtle borders)
Text Primary:    #fafafa (white)
Text Secondary:  #a1a1a1 (muted)
Accent:          #3b82f6 (blue) or custom
```

### What We'll Do
1. Update Tailwind config with dark color palette
2. Set dark mode as default (no toggle needed)
3. Update global CSS variables
4. Apply to main layout components
5. Ensure readability and contrast

### Files to Modify
- `src/interface/web/tailwind.config.ts`
- `src/interface/web/app/globals.css`
- `src/interface/web/app/layout.tsx`

### Milestone Test ✓
**"The Screenshot Test"**
1. Open the app
2. Take a screenshot
3. Background should be dark (#0a0a0a or similar)
4. Text should be light and readable
5. No bright white panels or jarring contrast

**Success = Dark theme visible on all main pages (home, chat, search)**

---

## Phase 4: Clean Up the Interface

### Objective
Simplify the UI. Remove clutter, focus on core features. Minimal = only what you need.

### What We'll Remove/Hide
- Marketing/promotional elements
- Features you don't use (initially)
- Unnecessary navigation items
- Visual clutter and decorations

### What We'll Keep
- Chat interface (primary)
- Document search
- File upload
- Settings (minimal)

### Layout Changes
- Cleaner navigation
- More whitespace (or "darkspace")
- Larger, more readable text
- Simplified chat interface

### Milestone Test ✓
**"The Clarity Test"**
1. Open the app
2. Can you immediately see how to chat?
3. Is the interface uncluttered?
4. Count visible buttons/options (should be < 10 on main screen)
5. Does it feel calm, not overwhelming?

**Success = Someone unfamiliar could use it in 10 seconds**

---

## Phase 5: Chat Experience Polish

### Objective
Make the chat interface feel premium. This is where you'll spend most time, so it should feel great.

### Improvements
1. Better message bubbles/styling
2. Smooth animations for responses
3. Improved code block styling
4. Better loading/thinking indicators
5. Clean input area

### Design Details
- Your messages: Right-aligned, subtle background
- Jarvis responses: Left-aligned, clean typography
- Code blocks: Dark with syntax highlighting
- Input: Large, comfortable to type

### Milestone Test ✓
**"The Conversation Test"**
1. Have a 5-message conversation
2. Ask it to write some code
3. Ask a follow-up question
4. Does it feel smooth and responsive?
5. Is the conversation easy to read?

**Success = Chat feels polished, not like a prototype**

---

## Phase 6: Document & Search Experience

### Objective
Make searching your documents feel powerful but simple.

### Improvements
1. Clean file upload experience
2. Visual feedback when documents are indexed
3. Search results that are easy to scan
4. Clear source attribution (where info came from)

### Milestone Test ✓
**"The Research Test"**
1. Upload 3 different documents (PDF, markdown, text)
2. See confirmation they're indexed
3. Search for something in one of them
4. Get results with clear source indication
5. Click through to see context

**Success = You can find information in your docs within seconds**

---

## Phase 7: Performance & Reliability

### Objective
Make sure Jarvis is fast, stable, and resource-friendly on your M4 Mac.

### Optimizations
1. Choose optimal local model for M4 (balance speed/quality)
2. Tune memory usage
3. Faster startup time
4. Better error handling (graceful failures)
5. Offline resilience (no crashes without internet)

### Configuration Tuning
- Model selection (likely `llama3.2` or `mistral`)
- Context window optimization
- Embedding model efficiency

### Milestone Test ✓
**"The Daily Driver Test"**
1. Cold start Jarvis - should be ready in < 60 seconds
2. Use it for 30 minutes continuously
3. Check Activity Monitor - RAM usage reasonable (< 8GB total)
4. No crashes or freezes
5. Responses come within 5-10 seconds

**Success = Reliable enough to use every day without frustration**

---

## Phase 8: Final Polish & Personal Touches

### Objective
Add any final customizations that make it feel uniquely yours.

### Potential Additions
- Custom Jarvis "personality" via system prompt
- Keyboard shortcuts for power users
- Custom welcome message
- Any personal branding touches
- Documentation for yourself (how to restart, update, etc.)

### Milestone Test ✓
**"The Show-Off Test"**
1. Demo Jarvis to someone (or record a video)
2. Can you explain what it does in one sentence?
3. Does it look professional?
4. Are you proud of it?
5. Would you use this daily?

**Success = You're excited to use your own AI assistant**

---

## Summary: The 8 Phases

| Phase | Name | Key Milestone |
|-------|------|---------------|
| 1 | Foundation | Works offline (airplane test) |
| 2 | Rebrand | Zero "Khoj" visible |
| 3 | Dark Theme | Dark background everywhere |
| 4 | Clean UI | Uncluttered interface |
| 5 | Chat Polish | Smooth conversation feel |
| 6 | Search Polish | Find docs in seconds |
| 7 | Performance | Daily driver reliable |
| 8 | Final Polish | Proud to show off |

---

## Tech Stack Summary

```
┌─────────────────────────────────────────┐
│              Your M4 Mac                │
├─────────────────────────────────────────┤
│  Browser → Jarvis UI (localhost:42110)  │
├─────────────────────────────────────────┤
│  Docker                                 │
│  ├── Jarvis Server (FastAPI + Django)   │
│  ├── PostgreSQL + pgvector              │
│  └── Terrarium (code sandbox)           │
├─────────────────────────────────────────┤
│  Ollama (local AI models)               │
│  └── llama3.2 or mistral                │
└─────────────────────────────────────────┘
```

---

## Ready to Start?

Once you approve this plan, I'll begin with **Phase 1: Foundation**.

I'll provide clear instructions for anything you need to do (like installing Docker), and handle all the technical configuration myself.

After each phase, we'll run the milestone test together to make sure everything works before moving on.

---

*Plan created for: Jarvis Personal AI Project*
*Platform: M4 MacBook Air*
*License: Based on Khoj (AGPL-3.0) - Personal use OK*
