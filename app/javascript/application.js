// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import { Turbo } from "@hotwired/turbo-rails"
import "controllers"

window.__APP_MODULE_MARK = "app/javascript/application.js"

// Ensure Turbo is available globally and keep Turbo Drive enabled
window.Turbo = Turbo
window.Turbo.session.drive = true

const initChecklistTemplateForms = () => {
  document.querySelectorAll('[data-controller~="checklist-form"]').forEach((form) => {
    if (form.dataset.checklistFormInitialized === "true") return
    form.dataset.checklistFormInitialized = "true"

    const itemsTarget = form.querySelector('[data-checklist-form-target="items"]')
    const templateTarget = form.querySelector('[data-checklist-form-target="template"]')
    const countTarget = form.querySelector('[data-checklist-form-target="count"]')
    const emptyTarget = form.querySelector('[data-checklist-form-target="empty"]')
    const addButton = form.querySelector('[data-action~="checklist-form#addItem"]')

    if (!itemsTarget || !templateTarget || !addButton) return

    const assignSequence = () => {
      let next = 1
      let visibleRows = 0

      itemsTarget.querySelectorAll("[data-checklist-form-row]").forEach((row) => {
        if (row.hidden) return

        const input = row.querySelector('[data-checklist-form-item-no]')
        if (input) input.value = String(next)
        next += 1
        visibleRows += 1
      })

      if (countTarget) countTarget.textContent = String(visibleRows)
      if (emptyTarget) emptyTarget.hidden = visibleRows > 0
    }

    addButton.addEventListener("click", (event) => {
      event.preventDefault()

      const html = templateTarget.innerHTML.replace(/NEW_RECORD/g, `${Date.now()}${Math.floor(Math.random() * 1000)}`)
      itemsTarget.insertAdjacentHTML("beforeend", html)
      assignSequence()
    })

    form.addEventListener("click", (event) => {
      const removeButton = event.target.closest('[data-action~="checklist-form#removeItem"]')
      if (!removeButton || !form.contains(removeButton)) return

      event.preventDefault()
      const row = removeButton.closest("[data-checklist-form-row]")
      if (!row) return

      const destroyField = row.querySelector('input[name*="[_destroy]"]')
      const persistedField = row.querySelector('input[name*="[id]"]')

      if (destroyField && persistedField) {
        destroyField.value = "1"
        row.hidden = true
      } else {
        row.remove()
      }

      assignSequence()
    })

    assignSequence()
  })
}

// Turbo diagnostics removed after verification

// Prevent navigation for placeholder links and collapse toggles
document.addEventListener("click", (event) => {
  const link = event.target.closest("a")
  if (!link) return

  const href = (link.getAttribute("href") || "").trim()
  const isPlaceholder =
    href === "#" ||
    href.startsWith("#") ||
    href.startsWith("/#") ||
    href.startsWith("javascript:") ||
    href.startsWith("/javascript:")

  const isCollapseToggle =
    link.getAttribute("data-bs-toggle") === "collapse" ||
    link.dataset.bsToggle === "collapse"

  if (isPlaceholder || isCollapseToggle) {
    event.preventDefault()
    return
  }

})

document.addEventListener("turbo:load", initChecklistTemplateForms)
document.addEventListener("DOMContentLoaded", initChecklistTemplateForms)

// Fallback: force Turbo visits for side-nav links if Turbo isn't intercepting
document.addEventListener("click", (event) => {
  const link = event.target.closest(".side-nav a.side-nav-link")
  if (!link) return
  if (!window.Turbo?.session?.drive) return
  if (link.dataset.turbo === "false") return
  if (link.target && link.target !== "_self") return
  if (link.dataset.method || link.hasAttribute("data-method")) return
  if (link.hasAttribute("download")) return

  const href = (link.getAttribute("href") || "").trim()
  if (!href || href.startsWith("#") || href.startsWith("javascript:") || href.startsWith("/javascript:")) return

  event.preventDefault()
  window.Turbo.visit(href)
}, true)
