PROJECT: AThinC (Academy Thinker Connect)
CONTEXT: Flutter mobile app for Nigerian high-school & university students to map majors to careers, discover internships/SIWES, pivot careers, and track learning progress. Hackathon: WeMakeDevs.org AgentHack 2025 — must integrate Portia SDK (Python) as backend agent.
GOAL (deliverable):
- Build an MVP Flutter app with Firebase backend and a Python Portia agent running as an HTTPS service.
- Must demonstrate: mascot chatbot backed by Portia, career mapping with pivot, dashboard with progress tracking, mocked or real opportunities feed, saved chat history, and at least one notification flow.

TECH STACK (expected)
- Frontend: Flutter (Dart)
- Auth: Firebase Auth (Email + Google)
- DB: Firestore (primary), SQLite local cache
- Notifications: FCM (Firebase Cloud Messaging)
- Agent backend: Portia SDK (Python) hosted on Cloud Run (or equivalent)
- Middleware: Firebase Cloud Functions (Node) to validate tokens and forward requests (optional)
- Devops: Container image for Portia service, store config in env vars / Secret Manager

FIRESTORE SCHEMA (seed these collections)
1) /users/{uid}
{
 displayName: string,
 email: string,
 institution: string,
 major: string,
 interests: [string],
 graduationYear: number?,
 createdAt: timestamp,
 lastActive: timestamp
}

2) /chat/{uid}/messages/{msgId}
{
 role: "user"|"assistant",
 text: string,
 createdAt: timestamp,
 source: "portia" | "curated" | "fallback",
 metadata: { intent?: string, actions?: [ { type, payload } ], confidence?: number }
}

3) /careerPaths/{careerId}
{
 title: string,
 description: string,
 typicalRoles: [string],
 requiredSkills: [string],
 recommendedCourses: [ { id, title, provider, link } ]
}

4) /opportunities/{oppId}
{
 title, source, type: "internship"|"event", region, deadline, link, verified: boolean
}

5) /recommendations/{uid}/{recId}
{
 careerId, generatedAt, plan: [ { step, description, resourceId? } ], source: "portia"|"static"
}

6) /badges/{uid}/{badgeId}
{
 name, earnedAt, xp
}

SEED DATA
- 10 careerPaths: e.g., Data Science, Software Engineering, Systems Engineering, Research, Accounting, Digital Marketing, Product Management, Civil Engineering, etc.
- 20 mocked course entries (Coursera/edX style), 10 mocked internship listings (include SIWES-like item).
- 1 test user with major "Physics" and interests ["Data", "Programming"].

PORTIA BACKEND (Python) — Requirements & high level
- Use Portia SDK (python). Containerize as `portia-service`.
- Provide endpoints:
  POST /agent/chat
    - input: { uid, message, context: { major, selectedCareer?, recentMessages[] } }
    - output: { reply: string, actions: [ { type, payload } ], metadata: { intent, confidence, source: "portia" } }
  POST /agent/generate_plan
    - input: { uid, fromMajor, targetCareer, constraints?: { timePerWeek, budget } }
    - output: { planId, plan: [ { stepNumber, title, description, estimatedTime, resourceLink? } ], meta }
- Agent must return structured JSON (not raw text) so frontend can show actions (Add to goals, Bookmark course, Apply to internship).
- Add basic safety: if agent confidence < 0.6, mark `human_review_needed: true` in response.

PORTIA BACKEND — example pseudocode (adapt to actual SDK)
```python
# pseudocode — adapt to actual portia SDK methods
from portia_sdk import PortiaClient, AgentConfig

client = PortiaClient(api_key=ENV["PORTIA_API_KEY"])
agent = client.create_agent( name="athinc-portia-agent",
    system_prompt="You are Portia, the AThinC mascot. Provide concise step-by-step career plans and resource suggestions for Nigerian students, always return JSON with actions."
)

def handle_chat(uid, message, context):
    response = agent.run( input=message, tools=[...], context=context )
    # normalize and return JSON with actions, confidence, intent
    return format_response(response)

(⚠️: adapt to the exact Portia SDK API — this is a template. The hackathon expects actual Portia SDK usage.)

SECURITY & AUTHENTICATION:
- Frontend sends Firebase ID token with requests.
- Middleware (Cloud Function or Cloud Run ingress) verifies token and attaches uid before forwarding to Portia service.
- Portia service should accept only validated requests (or be protected behind private network + proxy).

CLOUD / INFRA:
- Build container image for Portia backend (requirements.txt includes portia-sdk), deploy to Cloud Run.
- Add optional Node Cloud Function validateForward:
    POST /api/forwardToPortia
        validates Firebase ID token
        forwards to https://portia-run-url/... with X-Forwarded-User header

FRONTEND (Flutter) — screens & behavior:
- Onboarding/Profile: collect Name, Institution, Major, Interests.
- Bottom nav (4 tabs): Home / Chat / Explore / Profile.
- Chat screen: show mascot avatar + bubble chat UI, call /agent/chat. Show quick action chips from actions[].
- Dashboard (Home): current career, progress bars for skills, badges, weekly streak.
- Explore: list of careers + resources + opportunities. “Pivot” button on career detail creates generate_plan call.
- Profile: edit settings, toggle offline/text-only mode.

ACCEPTANCE CRITERIA (MVP):
- User signup (Email/Google) and profile saved to Firestore.
- User can start a chat; Portia service returns structured JSON; UI displays reply + actions.
- Conversation saved to /chat/{uid} and retrievable.
- User can select a career or pivot and receive a plan from generate_plan.
- User can mark steps as complete; dashboard updates and awards a badge.
- Notification sent for at least one scheduled goal.

TESTS
- Unit test: major → mapped careers (static mapping).
- Integration test: send request to /agent/generate_plan and assert valid JSON structure (plan array, each step has title).
- Manual test: run app in emulator, simulate slow network, ensure cached last chat visible.

DEV DELIVERABLES (for the hackathon submission):
- Flutter APK / build + source repo (GitHub).
- Dockerfile + Portia service source (GitHub) + deployment manifest.
- Firestore rules file + seeded data export JSON.
- Short README showing how to run Portia service locally (env vars) and how to run the Flutter app.
- Short demo script to show: Sign up -> Ask “What can I do with Physics?” -> Pivot to Data Science -> Mark first step complete -> show badge.

EXTRA (scoring & hackathon fit)
- Emphasize Portia usage: show code that uses Portia SDK (Python) and the agent’s JSON plan outputs.
- Provide admin page for viewing agent logs and flagging outputs (this demonstrates safety & traceability).
- Keep UI lightweight and text-first to optimize for low-bandwidth users in Nigeria.

DELIVER THIS:
    Firestore collection schemas (as above)
    Seed data JSON (10 careerPaths, 20 courses, 10 opportunities)
    Portia Python service scaffold (endpoints + container)
    Flutter skeleton (4 screens) with sample UI flows
    README + deployment steps
