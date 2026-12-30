window.CONFIG = {
  org: "MindFulAI",
  logo: "assets/logo.jpg",
  instagramUrl: "https://www.instagram.com/mindfulai_technologies",
  instagramUser: "@mindfulai_technologies",
  college: "Partner Engineering & Medical Campus",
  programme: "Campus Training & Knowledge Engagement Programme",
  eventDate: "2026",
  certTitle: "CERTIFICATE OF PARTICIPATION",
  signatories: [
    // Example: { name: "Dr. A. Sharma", title: "Programme Director", image: "assets/certificate/signatory-1.png" }
  ],
  sessionId: "default",

  // Supabase Public Configuration (Base URL + Anon Key only)
  supabaseUrl: "https://jckemcbubdzpqgjhtwma.supabase.co",
  supabaseAnonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Impja2VtY2J1YmR6cHFnamh0d21hIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTg0MzEzOTgsImV4cCI6MjExNDAwNzM5OH0.wPBF5uJJ9LY3sPVXXThefuBskoL1WelrOwR5NBkkY6s",

  // Set true when WhatsApp Business Cloud API credentials are configured on Vercel
  whatsappEnabled: true,

  // Configurable 4-card stacked slideshow content
  slideshow: [
    {
      id: "award",
      badge: "Award Winner",
      heading: "Global AI Pioneer 2026",
      description: "MindFulEdu awarded for excellence in purposeful AI education.",
      theme: "white",
      fullCard: true,
      image: "https://jckemcbubdzpqgjhtwma.supabase.co/storage/v1/object/public/slideshow-assets/card-3-clean.jpg",
      pillShine: { left: 3.4, top: 7.4, width: 31.8, height: 12.2, tone: "gold" },
      staggerText: {
        heading: "Global AI Pioneer 2026",
        subheading: "MindFulEdu awarded for excellence in purposeful AI education."
      }
    },
    {
      id: "impact",
      badge: "Massive Impact",
      heading: "2,10,000+ Students Empowered",
      description: "Across all-mode learning programmes nationwide.",
      theme: "lavender",
      fullCard: true,
      image: "https://jckemcbubdzpqgjhtwma.supabase.co/storage/v1/object/public/slideshow-assets/card-1-v2.jpg",
      pillShine: { left: 2.6, top: 6.1, width: 29.0, height: 10.2, tone: "light" }
    },
    {
      id: "journey",
      badge: "Learning Journey",
      heading: "MindFulEdu's Learning Journey",
      description: "Empowering young minds in AI, from 6th grade to college.",
      theme: "blue",
      fullCard: true,
      image: "https://jckemcbubdzpqgjhtwma.supabase.co/storage/v1/object/public/slideshow-assets/card-2.jpg",
      pillShine: { left: 5.0, top: 8.6, width: 34.4, height: 10.4, tone: "light" }
    },
    {
      id: "streams",
      badge: "For Every Stream",
      heading: "AI for Every Stream",
      description: "Whether you're in school, arts, commerce, or tech—no coding background needed.",
      theme: "mint",
      fullCard: true,
      image: "https://jckemcbubdzpqgjhtwma.supabase.co/storage/v1/object/public/slideshow-assets/card-4.jpg",
      pillShine: { left: 5.4, top: 8.8, width: 32.8, height: 10.2, tone: "light" }
    }
  ]
};
