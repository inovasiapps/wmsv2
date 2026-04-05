import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["items", "template", "count", "empty"]

  connect() {
    this.assignSequence()
  }

  addItem(event) {
    event.preventDefault()

    const content = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, Date.now().toString())
    this.itemsTarget.insertAdjacentHTML("beforeend", content)
    this.assignSequence()
  }

  removeItem(event) {
    event.preventDefault()

    const row = event.target.closest("[data-checklist-form-row]")
    if (!row) return

    const destroyField = row.querySelector('input[name*="[_destroy]"]')
    const persistedField = row.querySelector('input[name*="[id]"]')

    if (destroyField && persistedField) {
      destroyField.value = "1"
      row.hidden = true
    } else {
      row.remove()
    }

    this.assignSequence()
  }

  assignSequence() {
    const rows = this.itemsTarget.querySelectorAll("[data-checklist-form-row]")
    let next = 1
    let visibleRows = 0

    rows.forEach((row) => {
      if (row.hidden) return

      const input = row.querySelector('[data-checklist-form-item-no]')
      if (input) input.value = next
      next += 1
      visibleRows += 1
    })

    if (this.hasCountTarget) this.countTarget.textContent = visibleRows.toString()
    if (this.hasEmptyTarget) this.emptyTarget.hidden = visibleRows > 0
  }
}
