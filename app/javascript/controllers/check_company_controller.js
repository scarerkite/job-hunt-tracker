import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  check(event) {
    event.preventDefault()
    
    const url = this.element.dataset.url
    const careersUrl = this.element.dataset.careersUrl
    
    // Open careers page in new tab
    window.open(careersUrl, "_blank")
    
    // Send POST request to update last_checked_at
    fetch(url, {
      method: "POST",
      headers: {
        "X-CSRF-Token": document.querySelector("[name='csrf-token']").content
      }
    })
  }
}
