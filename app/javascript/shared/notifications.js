/**
 * Reusable Toast and Alert Functions
 * Usage:
 * - Toast: Toast.show(message, type, duration)
 * - Alert: Alert.confirm(title, message, onConfirm, onCancel)
 * - SweetAlert: Swal.success(title, text), Swal.error(title, text), Swal.warning(title, text), Swal.info(title, text), Swal.question(title, text)
 */

// Toast Notification Class with Timer Progress Bar
class Toast {
    static containerId = 'toast-container'
    static defaultDuration = 3000

    static init() {
        if (!document.getElementById(this.containerId)) {
            const container = document.createElement('div')
            container.id = this.containerId
            container.className = 'toast-container position-fixed top-0 end-0 p-3'
            container.style.zIndex = '9999'
            container.style.maxWidth = '400px'
            document.body.appendChild(container)
        }
    }

    static show(message, type = 'success', duration = this.defaultDuration) {
        this.init()

        const container = document.getElementById(this.containerId)
        const toastId = `toast-${Date.now()}`

        // Color configuration for each type
        const colors = {
            success: { bg: '#10b981', icon: 'check-circle', light: '#d1fae5' },
            error: { bg: '#ef4444', icon: 'x-circle', light: '#fee2e2' },
            warning: { bg: '#f59e0b', icon: 'alert-triangle', light: '#fef3c7' },
            info: { bg: '#3b82f6', icon: 'info', light: '#dbeafe' }
        }

        const color = colors[type] || colors.info

        const toastHTML = `
            <div id="${toastId}" class="toast shadow-lg rounded-3 border-0 mb-2" role="alert" aria-live="assertive" aria-atomic="true" style="overflow: hidden;">
                <div class="d-flex align-items-center p-3" style="background: ${color.light};">
                    <div class="flex-shrink-0 me-2">
                        <i data-lucide="${color.icon}" style="color: ${color.bg}; width: 24px; height: 24px;"></i>
                    </div>
                    <div class="flex-grow-1 me-2">
                        <span class="fw-semibold" style="color: #1f2937; font-size: 14px;">${message}</span>
                    </div>
                    <button type="button" class="btn-close p-1" data-bs-dismiss="toast" aria-label="Close" style="font-size: 12px;"></button>
                </div>
                <div class="progress" style="height: 4px; margin: 0;">
                    <div id="${toastId}-progress" class="progress-bar" role="progressbar" style="width: 100%; background: ${color.bg}; transition: width ${duration}ms linear;"></div>
                </div>
            </div>
        `

        container.insertAdjacentHTML('beforeend', toastHTML)

        // Re-initialize icons for the new element
        if (typeof lucide !== 'undefined') {
            const toastEl = document.getElementById(toastId)
            if (toastEl) {
                lucide.createIcons({ root: toastEl })
            }
        }

        const toastElement = document.getElementById(toastId)
        const progressBar = document.getElementById(`${toastId}-progress`)

        // Animate progress bar
        requestAnimationFrame(() => {
            progressBar.style.width = '0%'
        })

        const toast = new bootstrap.Toast(toastElement, { delay: duration })
        toast.show()

        // Remove element after hidden
        toastElement.addEventListener('hidden.bs.toast', () => {
            toastElement.remove()
        })

        return toastId
    }

    static success(message, duration) {
        return this.show(message, 'success', duration)
    }

    static error(message, duration) {
        return this.show(message, 'error', duration)
    }

    static warning(message, duration) {
        return this.show(message, 'warning', duration)
    }

    static info(message, duration) {
        return this.show(message, 'info', duration)
    }
}

// Alert Confirmation Class
class Alert {
    static modalId = 'custom-alert-modal'

    static init() {
        if (!document.getElementById(this.modalId)) {
            const modalHTML = `
                <div id="${this.modalId}" class="modal fade" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered modal-sm">
                        <div class="modal-content border-0 shadow-lg rounded-4">
                            <div class="modal-header border-0 pb-0">
                                <button type="button" class="btn-close position-absolute top-0 end-0 m-3" data-bs-dismiss="modal" aria-label="Close"></button>
                                <div class="text-center w-100" id="alert-icon-container">
                                    <div id="alert-icon" class="mb-2"></div>
                                </div>
                            </div>
                            <div class="modal-body text-center px-4 pb-4">
                                <h5 class="mb-2 fw-bold" id="alert-title" style="color: #1f2937;">Confirm Action</h5>
                                <p class="text-muted mb-0" id="alert-message" style="font-size: 14px;">Are you sure you want to proceed?</p>
                            </div>
                            <div class="modal-footer border-0 pt-0 px-4 pb-4 justify-content-center gap-2">
                                <button type="button" class="btn btn-light px-4 rounded-pill" data-bs-dismiss="modal" id="alert-cancel">Cancel</button>
                                <button type="button" class="btn btn-primary px-4 rounded-pill" id="alert-confirm">Confirm</button>
                            </div>
                        </div>
                    </div>
                </div>
            `
            document.body.insertAdjacentHTML('beforeend', modalHTML)
        }
    }

    static _setIcon(type) {
        const iconContainer = document.getElementById('alert-icon')
        const iconMap = {
            success: { bg: '#d1fae5', icon: 'check-circle', color: '#10b981' },
            danger: { bg: '#fee2e2', icon: 'trash-2', color: '#ef4444' },
            warning: { bg: '#fef3c7', icon: 'alert-triangle', color: '#f59e0b' },
            info: { bg: '#dbeafe', icon: 'info', color: '#3b82f6' }
        }

        const config = iconMap[type] || iconMap.info
        iconContainer.innerHTML = `
            <div class="d-inline-flex align-items-center justify-content-center rounded-circle p-3" style="background: ${config.bg};">
                <i data-lucide="${config.icon}" style="color: ${config.color}; width: 32px; height: 32px;"></i>
            </div>
        `

        if (typeof lucide !== 'undefined') {
            lucide.createIcons({ root: iconContainer })
        }
    }

    static confirm(options = {}) {
        const {
            title = 'Confirm Action',
            message = 'Are you sure you want to proceed?',
            confirmText = 'Confirm',
            cancelText = 'Cancel',
            type = 'primary',
            onConfirm = () => {},
            onCancel = () => {}
        } = options

        this.init()

        const modalElement = document.getElementById(this.modalId)
        const modal = new bootstrap.Modal(modalElement)

        // Update modal content
        document.getElementById('alert-title').textContent = title
        document.getElementById('alert-message').textContent = message

        const confirmBtn = document.getElementById('alert-confirm')
        const cancelBtn = document.getElementById('alert-cancel')

        // Set icon based on type
        this._setIcon(type)

        // Configure button
        confirmBtn.textContent = confirmText
        confirmBtn.className = `btn btn-${type} px-4 rounded-pill`
        cancelBtn.textContent = cancelText

        // Remove previous event listeners
        const newConfirmBtn = confirmBtn.cloneNode(true)
        const newCancelBtn = cancelBtn.cloneNode(true)

        confirmBtn.parentNode.replaceChild(newConfirmBtn, confirmBtn)
        cancelBtn.parentNode.replaceChild(newCancelBtn, cancelBtn)

        // Add new event listeners
        newConfirmBtn.addEventListener('click', () => {
            modal.hide()
            onConfirm()
        })

        newCancelBtn.addEventListener('click', () => {
            modal.hide()
            onCancel()
        })

        modal.show()

        return { modal, confirmButton: newConfirmBtn, cancelButton: newCancelBtn }
    }

    static success(title, text) {
        return this.confirm({
            title,
            message: text,
            type: 'success'
        })
    }

    static danger(title, text, onConfirm) {
        return this.confirm({
            title,
            message: text,
            type: 'danger',
            onConfirm
        })
    }

    static warning(title, text) {
        return this.confirm({
            title,
            message: text,
            type: 'warning'
        })
    }

    static info(title, text) {
        return this.confirm({
            title,
            message: text,
            type: 'info'
        })
    }
}

// SweetAlert2 Wrapper Class
class Swal {
    static fire(options = {}) {
        const defaultOptions = {
            title: 'Are you sure?',
            text: 'You won\'t be able to revert this!',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Yes, delete it!',
            cancelButtonText: 'No, cancel!',
            reverseButtons: true,
            customClass: {
                confirmButton: 'btn btn-danger rounded-pill px-4',
                cancelButton: 'btn btn-light rounded-pill px-4'
            }
        }

        return window.Swal.fire({ ...defaultOptions, ...options })
    }

    static success(title = 'Success!', text = '') {
        return window.Swal.fire({
            title,
            text,
            icon: 'success',
            showCancelButton: false,
            confirmButtonText: 'OK',
            customClass: {
                confirmButton: 'btn btn-success rounded-pill px-4'
            }
        })
    }

    static error(title = 'Error!', text = 'Something went wrong!') {
        return window.Swal.fire({
            title,
            text,
            icon: 'error',
            showCancelButton: false,
            confirmButtonText: 'OK',
            customClass: {
                confirmButton: 'btn btn-danger rounded-pill px-4'
            }
        })
    }

    static warning(title = 'Warning!', text = '') {
        return window.Swal.fire({
            title,
            text,
            icon: 'warning',
            showCancelButton: false,
            confirmButtonText: 'OK',
            customClass: {
                confirmButton: 'btn btn-warning rounded-pill px-4'
            }
        })
    }

    static info(title = 'Info', text = '') {
        return window.Swal.fire({
            title,
            text,
            icon: 'info',
            showCancelButton: false,
            confirmButtonText: 'OK',
            customClass: {
                confirmButton: 'btn btn-info rounded-pill px-4'
            }
        })
    }

    static question(title = 'Question', text = '') {
        return window.Swal.fire({
            title,
            text,
            icon: 'question',
            showCancelButton: true,
            confirmButtonText: 'Yes',
            cancelButtonText: 'No',
            customClass: {
                confirmButton: 'btn btn-primary rounded-pill px-4',
                cancelButton: 'btn btn-light rounded-pill px-4'
            }
        })
    }

    static toast(message, type = 'success', duration = 3000) {
        const iconMap = {
            success: 'success',
            error: 'error',
            warning: 'warning',
            info: 'info'
        }

        return window.Swal.fire({
            toast: true,
            position: 'top-end',
            icon: iconMap[type] || 'success',
            title: message,
            showConfirmButton: false,
            timer: duration,
            timerProgressBar: true,
            didOpen: (toast) => {
                toast.addEventListener('mouseenter', window.Swal.stopTimer)
                toast.addEventListener('mouseleave', window.Swal.resumeTimer)
            }
        })
    }

    static confirmDelete(onConfirm, onCancel) {
        return window.Swal.fire({
            title: 'Are you sure?',
            text: 'You won\'t be able to revert this!',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Yes, delete it!',
            cancelButtonText: 'No, cancel!',
            reverseButtons: true,
            customClass: {
                confirmButton: 'btn btn-danger rounded-pill px-4',
                cancelButton: 'btn btn-light rounded-pill px-4'
            }
        }).then((result) => {
            if (result.isConfirmed) {
                onConfirm && onConfirm()
            } else if (result.dismiss === window.Swal.DismissReason.cancel) {
                onCancel && onCancel()
            }
        })
    }
}

// Export for use in other modules
window.Toast = Toast
window.Alert = Alert
window.Swal = Swal
