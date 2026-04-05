/**
 * Template Name: Paces - Admin & Dashboard Template
 * By (Author): Coderthemes
 * Module/App (File Name): Plugins Clipboard
 * Version: 0.0.1
 */

const elements = document.querySelectorAll("[data-clipboard-target]")

if (elements && elements.length > 0) {
    new ClipboardJS(elements)
}
