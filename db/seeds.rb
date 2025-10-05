# Clear existing data
Company.destroy_all

# Create some companies
Company.create!([
  {
    name: "Pixelforge Studios",
    website: "https://pixelforge.example",
    careers_url: "https://google.com",
    favourite: true,
    currently_hiring: true,
    job_spotted_at: 2.days.ago,
    glassdoor_rating: 4.2,
    tech_stack: "Ruby on Rails, React, PostgreSQL",
    size: "200-500",
    remote: :remote_option,
    general_notes: "Known for flexible work arrangements"
  },
  {
    name: "DataStream Analytics",
    website: "https://datastream.example",
    careers_url: "https://google.com",
    favourite: true,
    last_checked_at: 1.week.ago,
    glassdoor_rating: 4.1,
    tech_stack: "Ruby on Rails, Python, Kafka",
    size: "500-1000",
    remote: :hybrid
  },
  {
    name: "CloudNest Technologies",
    website: "https://cloudnest.example",
    careers_url: "https://google.com",
    last_checked_at: 3.days.ago,
    glassdoor_rating: 4.3,
    tech_stack: "Ruby on Rails, Vue.js, Redis",
    size: "50-100"
  },
  {
    name: "Velocity Commerce",
    website: "https://velocitycommerce.example",
    careers_url: "https://google.com",
    currently_hiring: true,
    job_spotted_at: Date.today,
    glassdoor_rating: 3.8,
    tech_stack: "Ruby on Rails, Hotwire, Tailwind",
    size: "1000+",
    remote: :office
  },
  {
    name: "Brightwave Consulting",
    website: "https://brightwave.example",
    careers_url: "https://google.com",
    last_checked_at: 10.days.ago,
    glassdoor_rating: 4.5,
    tech_stack: "Ruby on Rails, React, GraphQL",
    size: "20-50",
    remote: :remote_option,
    general_notes: "Consultancy with varied projects, mentorship focus"
  },
  {
    name: "Meridian Financial",
    website: "https://meridianfin.example",
    careers_url: "https://google.com",
    glassdoor_rating: 3.9,
    tech_stack: "Ruby on Rails, Angular, PostgreSQL",
    size: "2000+",
    remote: :hybrid,
    general_notes: "Fintech sector, stable company"
  }
])

puts "Created #{Company.count} companies"
