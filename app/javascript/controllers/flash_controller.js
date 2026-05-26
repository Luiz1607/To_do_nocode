import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["message"]

  connect() {
    this.timeout = setTimeout(() => {
      this.messageTargets.forEach((message) => message.remove())
    }, 4500)
  }

  disconnect() {
    clearTimeout(this.timeout)
  }
}
