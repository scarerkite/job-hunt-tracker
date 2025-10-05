import { Controller } from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

export default class extends Controller {
  async toggle(event) {
    event.preventDefault()
    
    const url = this.element.dataset.url
    
    const response = await fetch(url, {
      method: "PATCH",
      headers: {
        "X-CSRF-Token": document.querySelector("[name='csrf-token']").content,
        "Accept": "text/vnd.turbo-stream.html"
      }
    })
    
    const turboStream = await response.text()
    Turbo.renderStreamMessage(turboStream)
  }
}