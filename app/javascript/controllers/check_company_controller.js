import { Controller } from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

export default class extends Controller {
  async check(event) {
    event.preventDefault()
    
    const url = this.element.dataset.url
    const careersUrl = this.element.dataset.careersUrl
    
    // Open careers page in new tab
    window.open(careersUrl, "_blank")
    
    // Send POST request to update last_checked_at
    const response = await fetch(url, {
      method: "POST",
      headers: {
        "X-CSRF-Token": document.querySelector("[name='csrf-token']").content,
        "Accept": "text/vnd.turbo-stream.html"
      }
    })
    
    // Get the Turbo Stream HTML and let Turbo process it
    const turboStream = await response.text()
    Turbo.renderStreamMessage(turboStream)
  }
}