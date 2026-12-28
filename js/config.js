window.CONFIG = {
  org: "MindFulAI",
  logo: "assets/logo.png",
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

  // Configurable 5-card stacked slideshow content
  slideshow: [
    {
      id: "welcome",
      badge: "Welcome",
      heading: "Learn Beyond Classrooms",
      description: "Practical skills for your future.",
      theme: "lavender",
      icon: "graduation-cap",
      image: "assets/slideshow/slide-1.webp"
    },
    {
      id: "industry",
      badge: "Industry Skills",
      heading: "Skills That Matter",
      description: "Real-world, industry-ready concepts.",
      theme: "blue",
      icon: "briefcase",
      image: "assets/slideshow/slide-2.webp"
    },
    {
      id: "challenge",
      badge: "Challenge",
      heading: "Test Your Knowledge",
      description: "Engineering & Medical quizzes.",
      theme: "white",
      icon: "brain-circuit",
      image: "assets/slideshow/slide-3.webp"
    },
    {
      id: "achievement",
      badge: "Achievement",
      heading: "Earn Your Certificate",
      description: "Personalised participation certificate.",
      theme: "ivory",
      icon: "award",
      image: "assets/slideshow/slide-4.webp"
    },
    {
      id: "future",
      badge: "Opportunities",
      heading: "Your Future Starts Now",
      description: "Discover upcoming workshops.",
      theme: "mint",
      icon: "sparkles",
      image: "assets/slideshow/slide-5.webp"
    }
  ]
};
