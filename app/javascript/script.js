// 1. Навігація між вкладками без перезавантаження (SPA)
function navigateTo(pageId) {
    // Приховуємо всі секції
    document.querySelectorAll('.page-section').forEach(section => {
        section.classList.remove('active');
    });

    // Показуємо обрану секцію
    const target = document.getElementById('page-' + pageId);
    if (target) {
        target.classList.add('active');
    }

    // Оновлюємо активний стан кнопок у десктопному та мобільному меню
    document.querySelectorAll('[data-nav]').forEach(btn => {
        if (btn.getAttribute('data-nav') === pageId) {
            btn.classList.add('active');
        } else {
            btn.classList.remove('active');
        }
    });

    // Закриваємо мобільне меню після кліку
    const mobileMenu = document.getElementById('mobileMenu');
    if (!mobileMenu.classList.contains('hidden')) {
        toggleMobileMenu();
    }

    // Плавний скрол вгору
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// 2. Перемикання мобільного меню
function toggleMobileMenu() {
    const menu = document.getElementById('mobileMenu');
    const iconOpen = document.getElementById('menuIconOpen');
    const iconClose = document.getElementById('menuIconClose');

    menu.classList.toggle('hidden');
    iconOpen.classList.toggle('hidden');
    iconClose.classList.toggle('hidden');
}

// 3. Живий інтерактивний таймер зворотного відліку (стартує з 38д 12г 31хв 24с як на макеті)
(function initCountdown() {
    let totalSeconds = (38 * 86400) + (12 * 3600) + (31 * 60) + 24;

    const elDays = document.getElementById('timer-days');
    const elHours = document.getElementById('timer-hours');
    const elMinutes = document.getElementById('timer-minutes');
    const elSeconds = document.getElementById('timer-seconds');

    if (!elDays || !elHours || !elMinutes || !elSeconds) return;

    function updateDisplay() {
        if (totalSeconds < 0) totalSeconds = 38 * 86400;

        const days = Math.floor(totalSeconds / 86400);
        const hours = Math.floor((totalSeconds % 86400) / 3600);
        const minutes = Math.floor((totalSeconds % 3600) / 60);
        const seconds = totalSeconds % 60;

        elDays.textContent = String(days).padStart(2, '0');
        elHours.textContent = String(hours).padStart(2, '0');
        elMinutes.textContent = String(minutes).padStart(2, '0');
        elSeconds.textContent = String(seconds).padStart(2, '0');

        totalSeconds--;
    }

    updateDisplay();
    setInterval(updateDisplay, 1000);
})();
function filterEvents(status, btn) {
    // Оновлюємо активний стан кнопок
    document.querySelectorAll('.event-filter-btn').forEach(b => {
        b.classList.remove('btn-pill-solid');
        b.classList.add('btn-pill-outline');
    });
    btn.classList.remove('btn-pill-outline');
    btn.classList.add('btn-pill-solid');

    // Показуємо або ховаємо картки за data-status (використовуємо .event-item)
    document.querySelectorAll('.event-item').forEach(card => {
        const cardStatus = card.getAttribute('data-status');

        if (status === 'all' || cardStatus === status) {
            card.classList.remove('hidden');
        } else {
            card.classList.add('hidden');
        }
    });
}
function openA4FromCard(btn) {
    const card = btn.closest('.event-item');
    const reportEl = card ? card.querySelector('.event-report-text') : null;

    document.getElementById('a4Text').innerHTML = reportEl ? reportEl.innerHTML : '';

    const modal = document.getElementById('a4Modal');
    modal.classList.remove('hidden');
    modal.classList.add('flex');
}

function closeA4() {
    const modal = document.getElementById('a4Modal');
    modal.classList.add('hidden');
    modal.classList.remove('flex');
}

// 5. Фільтрація галереї (Gallery)
function filterGallery(category, clickedBtn) {
    document.querySelectorAll('.gallery-filter-btn').forEach(btn => {
        btn.classList.remove('btn-pill-solid');
        btn.classList.add('btn-pill-outline');
    });
    clickedBtn.classList.remove('btn-pill-outline');
    clickedBtn.classList.add('btn-pill-solid');

    document.querySelectorAll('.gallery-item').forEach(item => {
        if (category === 'all' || item.getAttribute('data-gallery') === category) {
            item.style.display = '';
        } else {
            item.style.display = 'none';
        }
    });
}

// 6. Модальне вікно реєстрації
function openRegisterModal(eventOrName) {
    const modal = document.getElementById('registerModal');
    const title = document.getElementById('modalTitle');
    const form = document.getElementById('registerForm');
    const eventButton = eventOrName instanceof HTMLElement ? eventOrName : null;
    const eventName = eventButton ? eventButton.dataset.eventName : eventOrName;
    const registrationUrl = eventButton ? eventButton.dataset.registrationUrl : null;

    title.textContent = eventName || 'Подія';
    if (registrationUrl) {
        form.action = registrationUrl;
        form.dataset.registrationUrl = registrationUrl;
    } else {
        form.action = '#';
        delete form.dataset.registrationUrl;
    }
    modal.classList.remove('hidden');
    modal.classList.add('flex');
}

function closeRegisterModal() {
    const modal = document.getElementById('registerModal');
    modal.classList.add('hidden');
    modal.classList.remove('flex');
}

function handleRegisterSubmit(e) {
    if (e.currentTarget.dataset.registrationUrl) return;

    e.preventDefault();
    const name = document.getElementById('reg-name').value;
    const eventTitle = document.getElementById('modalTitle').textContent;
    e.target.reset();
    closeRegisterModal();
    showToast(`Дякуємо, ${name}! Ви записані на «${eventTitle}».`);
}

// 7. Лайтбокс для перегляду фото у галереї
function openLightbox(src, caption) {
    const modal = document.getElementById('lightboxModal');
    document.getElementById('lightboxImg').src = src;
    document.getElementById('lightboxCaption').textContent = caption;
    modal.classList.remove('hidden');
    modal.classList.add('flex');
}

function closeLightbox() {
    const modal = document.getElementById('lightboxModal');
    modal.classList.add('hidden');
    modal.classList.remove('flex');
}

// 8. Обробка форми контактів
function handleContactSubmit(e) {
    e.preventDefault();
    const name = document.getElementById('contact-name').value;
    e.target.reset();
    showToast(`Повідомлення відправлено! Очікуйте відповідь, ${name}.`);
}

// 9. Спливаючі сповіщення (замість alert)
let toastTimeout;
function showToast(message) {
    const box = document.getElementById('toastBox');
    const text = document.getElementById('toastText');
    text.textContent = message;

    box.classList.remove('hidden');
    box.classList.add('flex');

    clearTimeout(toastTimeout);
    toastTimeout = setTimeout(() => {
        box.classList.add('hidden');
        box.classList.remove('flex');
    }, 3600);
}

// Закриття модальних вікон клавішею Escape
document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
        closeRegisterModal();
        closeLightbox();
    }
});

Object.assign(window, {
    navigateTo,
    toggleMobileMenu,
    filterEvents,
    openA4FromCard,
    closeA4,
    filterGallery,
    openRegisterModal,
    closeRegisterModal,
    handleRegisterSubmit,
    openLightbox,
    closeLightbox,
    handleContactSubmit,
    showToast
});
