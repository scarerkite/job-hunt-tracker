# Clear existing data
Company.destroy_all

# Create some companies
Company.create!([
  {
    name: "Pixelforge Studios",
    website: "https://pixelforge.example",
    careers_url: "https://pixelforge.example/careers",
    favourite: true,
    currently_hiring: true,
    job_spotted_at: 2.days.ago,
    glassdoor_rating: 4.2,
    tech_stack: "Ruby on Rails, React, PostgreSQL",
    size: "200-500",
    remote: :remote_option,
    why_interested: "Creative tech company, good engineering culture",
    general_notes: "Known for flexible work arrangements"
  },
  {
    name: "DataStream Analytics",
    website: "https://datastream.example",
    careers_url: "https://datastream.example/jobs",
    favourite: true,
    last_checked_at: 1.week.ago,
    glassdoor_rating: 4.1,
    tech_stack: "Ruby on Rails, Python, Kafka",
    size: "500-1000",
    remote: :hybrid,
    why_interested: "Interesting data problems at scale"
  },
  {
    name: "CloudNest Technologies",
    website: "https://cloudnest.example",
    careers_url: "https://cloudnest.example/careers",
    last_checked_at: 3.days.ago,
    glassdoor_rating: 4.3,
    tech_stack: "Ruby on Rails, Vue.js, Redis",
    size: "50-100",
    remote: :fully_remote,
    why_interested: "Small team, fully remote, modern stack"
  },
  {
    name: "Velocity Commerce",
    website: "https://velocitycommerce.example",
    careers_url: "https://velocitycommerce.example/jobs",
    currently_hiring: true,
    job_spotted_at: Date.today,
    glassdoor_rating: 3.8,
    tech_stack: "Ruby on Rails, Hotwire, Tailwind",
    size: "1000+",
    remote: :office,
    why_interested: "E-commerce at scale, good benefits mentioned"
  },
  {
    name: "Brightwave Consulting",
    website: "https://brightwave.example",
    careers_url: "https://brightwave.example/careers",
    last_checked_at: 10.days.ago,
    glassdoor_rating: 4.5,
    tech_stack: "Ruby on Rails, React, GraphQL",
    size: "20-50",
    remote: :remote_option,
    why_interested: "Consultancy with varied projects, mentorship focus"
  },
  {
    name: "Meridian Financial",
    website: "https://meridianfin.example",
    careers_url: "https://meridianfin.example/jobs",
    glassdoor_rating: 3.9,
    tech_stack: "Ruby on Rails, Angular, PostgreSQL",
    size: "2000+",
    remote: :hybrid,
    why_interested: "Fintech sector, stable company"
  }
])

puts "Created #{Company.count} companies"
