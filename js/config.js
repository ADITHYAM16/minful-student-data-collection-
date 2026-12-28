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
      heading: "Learn Beyond the Classroom",
      description: "Discover practical knowledge and develop skills for your future.",
      theme: "lavender",
      icon: "graduation-cap",
      image: "" // Optional: "assets/slideshow/slide-1.jpg"
    },
    {
      id: "industry",
      badge: "Industry Skills",
      heading: "Build Skills That Matter",
      description: "Explore real-world knowledge and industry-relevant concepts.",
      theme: "blue",
      icon: "briefcase",
      image: ""
    },
    {
      id: "challenge",
      badge: "Knowledge Challenge",
      heading: "Challenge Your Knowledge",
      description: "Explore interesting questions from Engineering and Medical sciences.",
      theme: "white",
      icon: "brain-circuit",
      image: ""
    },
    {
      id: "achievement",
      badge: "Achievement",
      heading: "Celebrate Your Learning",
      description: "Complete your knowledge challenge and receive a personalised certificate.",
      theme: "ivory",
      icon: "award",
      image: ""
    },
    {
      id: "future",
      badge: "Future Opportunities",
      heading: "Your Future Starts Now",
      description: "Stay connected and discover upcoming learning opportunities.",
      theme: "mint",
      icon: "sparkles",
      image: ""
    }
  ]
};
