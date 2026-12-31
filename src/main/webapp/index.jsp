<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#ffffff">

  <title>NexusShop - Everyday products, thoughtfully selected</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link
    href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap"
    rel="stylesheet"
  >
  <link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
  >

  <style>
    :root {
      color-scheme: light;
      --background: #f6f7f9;
      --surface: #ffffff;
      --surface-soft: #f0f3f6;
      --text: #121820;
      --muted: #66717f;
      --border: #dfe4ea;
      --primary: #176b5b;
      --primary-dark: #0d5245;
      --primary-soft: #e6f3ef;
      --accent: #f2a93b;
      --danger: #c84242;
      --header: rgb(255 255 255 / 94%);
      --shadow-sm: 0 4px 14px rgb(20 31 45 / 6%);
      --shadow-md: 0 18px 50px rgb(20 31 45 / 12%);
      --radius-sm: 10px;
      --radius-md: 18px;
      --radius-lg: 28px;
      --container: 1240px;
    }

    html[data-theme="dark"] {
      color-scheme: dark;
      --background: #101419;
      --surface: #181e25;
      --surface-soft: #202730;
      --text: #f3f5f7;
      --muted: #aeb7c2;
      --border: #303944;
      --primary: #67c5ad;
      --primary-dark: #8dd8c5;
      --primary-soft: #213d37;
      --accent: #f3b955;
      --danger: #ff8d8d;
      --header: rgb(16 20 25 / 94%);
      --shadow-sm: 0 4px 14px rgb(0 0 0 / 18%);
      --shadow-md: 0 18px 50px rgb(0 0 0 / 32%);
    }

    * {
      box-sizing: border-box;
    }

    html {
      scroll-behavior: smooth;
      scroll-padding-top: 104px;
    }

    body {
      margin: 0;
      background: var(--background);
      color: var(--text);
      font-family: "DM Sans", sans-serif;
      line-height: 1.55;
      -webkit-font-smoothing: antialiased;
    }

    body.menu-open {
      overflow: hidden;
    }

    button,
    input,
    select {
      font: inherit;
    }

    button,
    a {
      -webkit-tap-highlight-color: transparent;
    }

    button {
      cursor: pointer;
    }

    a {
      color: inherit;
      text-decoration: none;
    }

    img {
      display: block;
      max-width: 100%;
    }

    :focus-visible {
      outline: 3px solid rgb(23 107 91 / 30%);
      outline-offset: 3px;
    }

    .container {
      width: min(var(--container), calc(100% - 40px));
      margin-inline: auto;
    }

    .skip-link {
      position: fixed;
      top: 10px;
      left: 10px;
      z-index: 1000;
      padding: 10px 16px;
      border-radius: var(--radius-sm);
      background: var(--text);
      color: var(--surface);
      transform: translateY(-160%);
    }

    .skip-link:focus {
      transform: translateY(0);
    }

    .announcement {
      background: var(--primary);
      color: #ffffff;
      text-align: center;
      padding: 9px 18px;
      font-size: 13px;
    }

    .announcement a {
      margin-left: 8px;
      font-weight: 700;
      text-decoration: underline;
      text-underline-offset: 3px;
    }

    header {
      position: sticky;
      top: 0;
      z-index: 50;
      border-bottom: 1px solid var(--border);
      background: var(--header);
      backdrop-filter: blur(16px);
    }

    .header-row {
      min-height: 76px;
      display: grid;
      grid-template-columns: auto minmax(250px, 560px) auto;
      align-items: center;
      gap: 28px;
    }

    .brand {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      font-family: "Manrope", sans-serif;
      font-size: 22px;
      font-weight: 800;
      letter-spacing: -0.8px;
      white-space: nowrap;
    }

    .brand-mark {
      width: 38px;
      height: 38px;
      display: grid;
      place-items: center;
      border-radius: 12px;
      background: var(--primary);
      color: #ffffff;
      font-size: 15px;
    }

    .brand span span {
      color: var(--primary);
    }

    .desktop-search {
      position: relative;
    }

    .desktop-search i {
      position: absolute;
      top: 50%;
      left: 17px;
      color: var(--muted);
      transform: translateY(-50%);
      pointer-events: none;
    }

    .desktop-search input {
      width: 100%;
      height: 46px;
      padding: 0 46px;
      border: 1px solid var(--border);
      border-radius: 14px;
      outline: none;
      background: var(--surface-soft);
      color: var(--text);
    }

    .desktop-search input:focus {
      border-color: var(--primary);
      background: var(--surface);
      box-shadow: 0 0 0 4px rgb(23 107 91 / 10%);
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .icon-button {
      position: relative;
      width: 43px;
      height: 43px;
      display: grid;
      place-items: center;
      border: 1px solid var(--border);
      border-radius: 13px;
      background: var(--surface);
      color: var(--text);
    }

    .icon-button:hover {
      border-color: var(--primary);
      color: var(--primary);
    }

    .count {
      position: absolute;
      top: -6px;
      right: -6px;
      min-width: 20px;
      height: 20px;
      display: grid;
      place-items: center;
      padding: 0 5px;
      border: 2px solid var(--surface);
      border-radius: 999px;
      background: var(--danger);
      color: #ffffff;
      font-size: 10px;
      font-weight: 700;
    }

    .menu-button {
      display: none;
    }

    .main-nav {
      border-top: 1px solid var(--border);
    }

    .main-nav .container {
      min-height: 46px;
      display: flex;
      align-items: center;
      gap: 30px;
    }

    .main-nav a {
      color: var(--muted);
      font-size: 14px;
      font-weight: 600;
    }

    .main-nav a:hover {
      color: var(--primary);
    }

    .mobile-menu {
      display: none;
    }

    .hero {
      padding: 32px 0 18px;
    }

    .hero-grid {
      min-height: 540px;
      display: grid;
      grid-template-columns: minmax(0, 1.05fr) minmax(380px, 0.95fr);
      overflow: hidden;
      border-radius: var(--radius-lg);
      background: #dcece6;
      box-shadow: var(--shadow-sm);
    }

    .hero-content {
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: clamp(42px, 6vw, 82px);
      color: #10251f;
    }

    .eyebrow {
      width: fit-content;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      margin: 0;
      padding: 7px 11px;
      border-radius: 999px;
      background: rgb(255 255 255 / 70%);
      color: #176b5b;
      font-size: 12px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.09em;
    }

    .hero h1 {
      max-width: 680px;
      margin: 20px 0 18px;
      font-family: "Manrope", sans-serif;
      font-size: clamp(42px, 5vw, 68px);
      line-height: 1.04;
      letter-spacing: -3px;
    }

    .hero-description {
      max-width: 560px;
      margin: 0 0 28px;
      color: #415b54;
      font-size: 17px;
    }

    .hero-actions {
      display: flex;
      align-items: center;
      gap: 12px;
      flex-wrap: wrap;
    }

    .button {
      min-height: 46px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 9px;
      padding: 0 19px;
      border: 1px solid transparent;
      border-radius: 13px;
      font-weight: 700;
      transition: transform 160ms ease, background 160ms ease;
    }

    .button:hover {
      transform: translateY(-2px);
    }

    .button-primary {
      background: var(--primary);
      color: #ffffff;
    }

    html[data-theme="dark"] .button-primary {
      color: #10231e;
    }

    .button-primary:hover {
      background: var(--primary-dark);
    }

    .button-secondary {
      border-color: rgb(16 37 31 / 18%);
      background: rgb(255 255 255 / 62%);
      color: #10251f;
    }

    .hero-proof {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 30px;
      color: #415b54;
      font-size: 13px;
    }

    .hero-proof .stars {
      color: #bd7200;
    }

    .hero-image {
      min-height: 540px;
      position: relative;
    }

    .hero-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .hero-card {
      position: absolute;
      right: 24px;
      bottom: 24px;
      max-width: 230px;
      padding: 18px;
      border: 1px solid rgb(255 255 255 / 45%);
      border-radius: 17px;
      background: rgb(255 255 255 / 88%);
      color: #17221f;
      box-shadow: var(--shadow-md);
      backdrop-filter: blur(12px);
    }

    .hero-card strong {
      display: block;
      margin-bottom: 4px;
    }

    .hero-card span {
      color: #5c6965;
      font-size: 13px;
    }

    .benefits {
      padding: 16px 0 0;
    }

    .benefit-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      background: var(--surface);
      box-shadow: var(--shadow-sm);
    }

    .benefit {
      display: flex;
      align-items: center;
      gap: 13px;
      padding: 19px;
      border-right: 1px solid var(--border);
    }

    .benefit:last-child {
      border-right: 0;
    }

    .benefit-icon {
      width: 42px;
      height: 42px;
      flex: 0 0 auto;
      display: grid;
      place-items: center;
      border-radius: 13px;
      background: var(--primary-soft);
      color: var(--primary);
    }

    .benefit strong {
      display: block;
      font-size: 14px;
    }

    .benefit span {
      color: var(--muted);
      font-size: 12px;
    }

    .section {
      padding: 66px 0;
    }

    .section-heading {
      display: flex;
      align-items: end;
      justify-content: space-between;
      gap: 24px;
      margin-bottom: 25px;
    }

    .section-kicker {
      margin: 0 0 6px;
      color: var(--primary);
      font-size: 12px;
      font-weight: 700;
      letter-spacing: 0.09em;
      text-transform: uppercase;
    }

    .section h2 {
      margin: 0;
      font-family: "Manrope", sans-serif;
      font-size: clamp(28px, 3vw, 40px);
      line-height: 1.15;
      letter-spacing: -1.5px;
    }

    .section-description {
      max-width: 620px;
      margin: 9px 0 0;
      color: var(--muted);
    }

    .text-link {
      flex: 0 0 auto;
      color: var(--primary);
      font-weight: 700;
    }

    .category-grid {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 14px;
    }

    .category-card {
      min-height: 144px;
      padding: 18px;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      background: var(--surface);
      color: var(--text);
      text-align: left;
      box-shadow: var(--shadow-sm);
      transition: border-color 160ms ease, transform 160ms ease;
    }

    .category-card:hover {
      border-color: var(--primary);
      transform: translateY(-4px);
    }

    .category-card i {
      width: 44px;
      height: 44px;
      display: grid;
      place-items: center;
      margin-bottom: 17px;
      border-radius: 13px;
      background: var(--primary-soft);
      color: var(--primary);
    }

    .category-card strong,
    .category-card span {
      display: block;
    }

    .category-card span {
      margin-top: 3px;
      color: var(--muted);
      font-size: 12px;
    }

    .catalog-toolbar {
      display: grid;
      grid-template-columns: minmax(200px, 1fr) auto;
      align-items: center;
      gap: 18px;
      margin-bottom: 24px;
    }

    .filter-list {
      display: flex;
      gap: 9px;
      overflow-x: auto;
      padding: 3px;
      scrollbar-width: thin;
    }

    .filter-button {
      min-height: 40px;
      flex: 0 0 auto;
      padding: 0 16px;
      border: 1px solid var(--border);
      border-radius: 999px;
      background: var(--surface);
      color: var(--muted);
      font-weight: 600;
    }

    .filter-button:hover,
    .filter-button.active {
      border-color: var(--primary);
      background: var(--primary);
      color: #ffffff;
    }

    html[data-theme="dark"] .filter-button.active {
      color: #10231e;
    }

    .sort-control {
      min-height: 42px;
      padding: 0 38px 0 14px;
      border: 1px solid var(--border);
      border-radius: 12px;
      background: var(--surface);
      color: var(--text);
    }

    .result-summary {
      margin: -12px 0 20px;
      color: var(--muted);
      font-size: 13px;
    }

    .product-grid {
      display: grid;
      grid-template-columns: repeat(4, minmax(0, 1fr));
      gap: 20px;
    }

    .product-card {
      min-width: 0;
      overflow: hidden;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      background: var(--surface);
      box-shadow: var(--shadow-sm);
      transition: transform 180ms ease, box-shadow 180ms ease;
    }

    .product-card:hover {
      transform: translateY(-5px);
      box-shadow: var(--shadow-md);
    }

    .product-image {
      height: 276px;
      position: relative;
      overflow: hidden;
      background: var(--surface-soft);
    }

    .product-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 280ms ease;
    }

    .product-card:hover .product-image img {
      transform: scale(1.035);
    }

    .product-badge {
      position: absolute;
      top: 14px;
      left: 14px;
      padding: 6px 9px;
      border-radius: 8px;
      background: var(--surface);
      color: var(--text);
      font-size: 10px;
      font-weight: 700;
      box-shadow: var(--shadow-sm);
    }

    .product-badge.sale {
      background: var(--danger);
      color: #ffffff;
    }

    .wishlist-button {
      position: absolute;
      top: 12px;
      right: 12px;
      width: 40px;
      height: 40px;
      display: grid;
      place-items: center;
      border: 0;
      border-radius: 50%;
      background: rgb(255 255 255 / 92%);
      color: #38424d;
      box-shadow: var(--shadow-sm);
    }

    .wishlist-button.active {
      color: var(--danger);
    }

    .product-content {
      padding: 17px;
    }

    .product-category {
      color: var(--muted);
      font-size: 11px;
      font-weight: 700;
      letter-spacing: 0.07em;
      text-transform: uppercase;
    }

    .product-name {
      min-height: 48px;
      margin: 7px 0 6px;
      font-size: 16px;
      line-height: 1.45;
    }

    .product-rating {
      display: flex;
      align-items: center;
      gap: 7px;
      color: var(--accent);
      font-size: 12px;
    }

    .product-rating span {
      color: var(--muted);
    }

    .product-footer {
      display: flex;
      align-items: end;
      justify-content: space-between;
      gap: 12px;
      margin-top: 14px;
    }

    .product-price strong {
      display: block;
      font-family: "Manrope", sans-serif;
      font-size: 20px;
    }

    .product-price del {
      color: var(--muted);
      font-size: 12px;
    }

    .add-button {
      min-height: 40px;
      padding: 0 14px;
      border: 0;
      border-radius: 11px;
      background: var(--primary-soft);
      color: var(--primary);
      font-weight: 700;
    }

    .add-button:hover {
      background: var(--primary);
      color: #ffffff;
    }

    html[data-theme="dark"] .add-button:hover {
      color: #10231e;
    }

    .empty-state {
      grid-column: 1 / -1;
      padding: 64px 20px;
      border: 1px dashed var(--border);
      border-radius: var(--radius-md);
      background: var(--surface);
      text-align: center;
    }

    .empty-state i {
      margin-bottom: 14px;
      color: var(--muted);
      font-size: 30px;
    }

    .empty-state h3 {
      margin: 0 0 6px;
    }

    .empty-state p {
      margin: 0;
      color: var(--muted);
    }

    .feature-banner {
      display: grid;
      grid-template-columns: minmax(0, 0.9fr) minmax(420px, 1.1fr);
      overflow: hidden;
      border-radius: var(--radius-lg);
      background: var(--surface);
      box-shadow: var(--shadow-sm);
    }

    .feature-content {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      justify-content: center;
      padding: clamp(35px, 6vw, 72px);
    }

    .feature-content h2 {
      margin: 10px 0 14px;
    }

    .feature-content p {
      margin: 0 0 24px;
      color: var(--muted);
    }

    .feature-price {
      margin-bottom: 23px;
      font-family: "Manrope", sans-serif;
      font-size: 26px;
      font-weight: 800;
    }

    .feature-price del {
      margin-left: 8px;
      color: var(--muted);
      font-family: "DM Sans", sans-serif;
      font-size: 14px;
      font-weight: 400;
    }

    .feature-image {
      min-height: 430px;
    }

    .feature-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .review-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 18px;
    }

    .review-card {
      margin: 0;
      padding: 25px;
      border: 1px solid var(--border);
      border-radius: var(--radius-md);
      background: var(--surface);
      box-shadow: var(--shadow-sm);
    }

    .review-stars {
      color: var(--accent);
      letter-spacing: 2px;
    }

    .review-card blockquote {
      margin: 16px 0 22px;
      color: var(--muted);
      line-height: 1.75;
    }

    .review-card figcaption {
      font-weight: 700;
    }

    .review-card figcaption span {
      display: block;
      color: var(--muted);
      font-size: 12px;
      font-weight: 400;
    }

    .newsletter {
      padding: 0 0 66px;
    }

    .newsletter-panel {
      display: grid;
      grid-template-columns: 1fr minmax(350px, 0.75fr);
      align-items: center;
      gap: 40px;
      padding: 45px;
      border-radius: var(--radius-lg);
      background: var(--primary);
      color: #ffffff;
    }

    .newsletter-panel h2 {
      margin: 7px 0;
      font-family: "Manrope", sans-serif;
      font-size: clamp(28px, 3vw, 40px);
    }

    .newsletter-panel p {
      margin: 0;
      color: rgb(255 255 255 / 78%);
    }

    .newsletter-form {
      display: grid;
      grid-template-columns: 1fr auto;
      gap: 9px;
    }

    .newsletter-form input {
      min-width: 0;
      min-height: 48px;
      padding: 0 15px;
      border: 1px solid rgb(255 255 255 / 30%);
      border-radius: 12px;
      outline: 0;
      background: rgb(255 255 255 / 12%);
      color: #ffffff;
    }

    .newsletter-form input::placeholder {
      color: rgb(255 255 255 / 67%);
    }

    .newsletter-form .button {
      background: #ffffff;
      color: #174f45;
    }

    .form-message {
      min-height: 21px;
      grid-column: 1 / -1;
      margin: 2px 0 0;
      color: #ffffff;
      font-size: 13px;
    }

    footer {
      border-top: 1px solid var(--border);
      background: var(--surface);
    }

    .footer-grid {
      display: grid;
      grid-template-columns: 2fr repeat(3, 1fr);
      gap: 42px;
      padding: 54px 0 42px;
    }

    .footer-about p {
      max-width: 330px;
      color: var(--muted);
      font-size: 14px;
    }

    .footer-column h3 {
      margin: 0 0 15px;
      font-size: 14px;
    }

    .footer-column a {
      display: block;
      width: fit-content;
      margin: 9px 0;
      color: var(--muted);
      font-size: 13px;
    }

    .footer-column a:hover {
      color: var(--primary);
    }

    .footer-bottom {
      min-height: 65px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 18px;
      border-top: 1px solid var(--border);
      color: var(--muted);
      font-size: 12px;
    }

    .toast {
      position: fixed;
      right: 20px;
      bottom: 20px;
      z-index: 100;
      max-width: min(380px, calc(100% - 40px));
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 14px 17px;
      border-radius: 13px;
      background: var(--text);
      color: var(--surface);
      box-shadow: var(--shadow-md);
      opacity: 0;
      pointer-events: none;
      transform: translateY(16px);
      transition: opacity 180ms ease, transform 180ms ease;
    }

    .toast.show {
      opacity: 1;
      transform: translateY(0);
    }

    @media (max-width: 1050px) {
      .header-row {
        grid-template-columns: auto 1fr auto;
        gap: 16px;
      }

      .hero-grid {
        grid-template-columns: 1fr 0.85fr;
      }

      .category-grid {
        grid-template-columns: repeat(3, 1fr);
      }

      .product-grid {
        grid-template-columns: repeat(3, minmax(0, 1fr));
      }

      .benefit-grid {
        grid-template-columns: repeat(2, 1fr);
      }

      .benefit:nth-child(2) {
        border-right: 0;
      }

      .benefit:nth-child(-n+2) {
        border-bottom: 1px solid var(--border);
      }
    }

    @media (max-width: 780px) {
      .container {
        width: min(100% - 28px, var(--container));
      }

      .announcement {
        font-size: 12px;
      }

      .header-row {
        min-height: 66px;
        display: flex;
      }

      .desktop-search,
      .main-nav,
      .header-actions .desktop-only {
        display: none;
      }

      .header-actions {
        margin-left: auto;
      }

      .menu-button {
        display: grid;
      }

      .mobile-menu {
        position: fixed;
        inset: 0;
        z-index: 45;
        display: block;
        padding: 94px 20px 25px;
        background: var(--background);
        opacity: 0;
        visibility: hidden;
        transform: translateY(-12px);
        transition: 180ms ease;
      }

      .mobile-menu.open {
        opacity: 1;
        visibility: visible;
        transform: translateY(0);
      }

      .mobile-search {
        position: relative;
        margin-bottom: 18px;
      }

      .mobile-search i {
        position: absolute;
        top: 50%;
        left: 16px;
        color: var(--muted);
        transform: translateY(-50%);
      }

      .mobile-search input {
        width: 100%;
        height: 50px;
        padding: 0 45px;
        border: 1px solid var(--border);
        border-radius: 13px;
        background: var(--surface);
        color: var(--text);
      }

      .mobile-menu nav {
        display: grid;
        gap: 5px;
      }

      .mobile-menu nav a {
        padding: 14px 4px;
        border-bottom: 1px solid var(--border);
        font-weight: 700;
      }

      .hero {
        padding-top: 18px;
      }

      .hero-grid {
        min-height: auto;
        grid-template-columns: 1fr;
      }

      .hero-content {
        padding: 42px 27px;
      }

      .hero h1 {
        font-size: clamp(39px, 12vw, 58px);
        letter-spacing: -2px;
      }

      .hero-image {
        min-height: 390px;
      }

      .hero-card {
        right: 16px;
        bottom: 16px;
        left: 16px;
        max-width: none;
      }

      .section {
        padding: 50px 0;
      }

      .section-heading {
        align-items: flex-start;
      }

      .catalog-toolbar {
        grid-template-columns: 1fr;
      }

      .sort-control {
        width: 100%;
      }

      .product-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 12px;
      }

      .product-image {
        height: clamp(190px, 53vw, 300px);
      }

      .product-footer {
        display: block;
      }

      .add-button {
        width: 100%;
        margin-top: 12px;
      }

      .feature-banner {
        grid-template-columns: 1fr;
      }

      .feature-image {
        min-height: 340px;
        order: -1;
      }

      .review-grid {
        grid-template-columns: 1fr;
      }

      .newsletter-panel {
        grid-template-columns: 1fr;
        padding: 31px 24px;
      }

      .footer-grid {
        grid-template-columns: 1fr 1fr;
      }

      .footer-about {
        grid-column: 1 / -1;
      }
    }

    @media (max-width: 520px) {
      .brand {
        font-size: 19px;
      }

      .brand-mark {
        width: 35px;
        height: 35px;
      }

      .benefit-grid {
        grid-template-columns: 1fr;
      }

      .benefit {
        border-right: 0;
        border-bottom: 1px solid var(--border);
      }

      .benefit:nth-child(3) {
        border-bottom: 1px solid var(--border);
      }

      .benefit:last-child {
        border-bottom: 0;
      }

      .category-grid {
        grid-template-columns: repeat(2, 1fr);
      }

      .section-heading {
        display: block;
      }

      .section-heading .text-link {
        display: inline-block;
        margin-top: 16px;
      }

      .product-content {
        padding: 13px;
      }

      .product-name {
        min-height: 43px;
        font-size: 14px;
      }

      .newsletter-form {
        grid-template-columns: 1fr;
      }

      .newsletter-form .button {
        width: 100%;
      }

      .footer-grid {
        grid-template-columns: 1fr;
      }

      .footer-about {
        grid-column: auto;
      }

      .footer-bottom {
        align-items: flex-start;
        flex-direction: column;
        justify-content: center;
        padding: 16px 0;
      }
    }

    @media (prefers-reduced-motion: reduce) {
      *,
      *::before,
      *::after {
        scroll-behavior: auto !important;
        transition: none !important;
      }
    }
  </style>
</head>

<body>
  <a class="skip-link" href="#mainContent">Skip to main content</a>

  <div class="announcement">
    Free standard delivery on orders over $50.
    <a href="#products">Shop products</a>
  </div>

  <header>
    <div class="container header-row">
      <a class="brand" href="#top" aria-label="NexusShop home">
        <span class="brand-mark"><i class="fa-solid fa-n"></i></span>
        <span>Nexus<span>Shop</span></span>
      </a>

      <label class="desktop-search" aria-label="Search products">
        <i class="fa-solid fa-magnifying-glass"></i>
        <input
          id="searchInput"
          type="search"
          placeholder="Search products and categories"
          autocomplete="off"
        >
      </label>

      <div class="header-actions">
        <button
          class="icon-button desktop-only"
          id="themeToggle"
          type="button"
          aria-label="Switch theme"
          title="Switch theme"
        >
          <i class="fa-regular fa-moon"></i>
        </button>

        <button
          class="icon-button desktop-only"
          id="wishlistTop"
          type="button"
          aria-label="View wishlist"
          title="Wishlist"
        >
          <i class="fa-regular fa-heart"></i>
          <span class="count" id="wishlistCount">0</span>
        </button>

        <button
          class="icon-button"
          id="cartButton"
          type="button"
          aria-label="View shopping bag"
          title="Shopping bag"
        >
          <i class="fa-solid fa-bag-shopping"></i>
          <span class="count" id="cartCount">0</span>
        </button>

        <button
          class="icon-button menu-button"
          id="menuToggle"
          type="button"
          aria-label="Open menu"
          aria-controls="mobileMenu"
          aria-expanded="false"
        >
          <i class="fa-solid fa-bars"></i>
        </button>
      </div>
    </div>

    <nav class="main-nav" aria-label="Main navigation">
      <div class="container">
        <a href="#products">New arrivals</a>
        <a href="#categories">Categories</a>
        <a href="#featured">Featured deal</a>
        <a href="#reviews">Customer reviews</a>
        <a href="#newsletter">Get 10% off</a>
      </div>
    </nav>
  </header>

  <aside class="mobile-menu" id="mobileMenu" aria-hidden="true">
    <label class="mobile-search" aria-label="Search products">
      <i class="fa-solid fa-magnifying-glass"></i>
      <input
        id="mobileSearchInput"
        type="search"
        placeholder="Search products"
        autocomplete="off"
      >
    </label>

    <nav aria-label="Mobile navigation">
      <a href="#products">New arrivals</a>
      <a href="#categories">Categories</a>
      <a href="#featured">Featured deal</a>
      <a href="#reviews">Customer reviews</a>
      <a href="#newsletter">Get 10% off</a>
      <a href="#" id="mobileWishlistLink">My wishlist</a>
      <a href="#" id="mobileThemeLink">Switch theme</a>
    </nav>
  </aside>

  <main id="mainContent">
    <section class="hero" id="top">
      <div class="container">
        <div class="hero-grid">
          <div class="hero-content">
            <p class="eyebrow">
              <i class="fa-solid fa-sparkles"></i>
              Thoughtful everyday finds
            </p>

            <h1>Better essentials for the way you live.</h1>

            <p class="hero-description">
              Explore useful, beautifully designed products across fashion,
              technology, home, and everyday accessories.
            </p>

            <div class="hero-actions">
              <a class="button button-primary" href="#products">
                Shop new arrivals
                <i class="fa-solid fa-arrow-right"></i>
              </a>

              <a class="button button-secondary" href="#categories">
                Browse categories
              </a>
            </div>

            <div class="hero-proof">
              <span class="stars" aria-label="Five stars">★★★★★</span>
              <span>Trusted by more than 12,000 customers</span>
            </div>
          </div>

          <div class="hero-image">
            <img
              src="https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1200&q=88"
              alt="A curated collection of modern fashion products"
            >

            <div class="hero-card">
              <strong>Easy, risk-free shopping</strong>
              <span>Secure checkout and a 30-day return window.</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="benefits" aria-label="Shopping benefits">
      <div class="container benefit-grid">
        <div class="benefit">
          <span class="benefit-icon">
            <i class="fa-solid fa-truck-fast"></i>
          </span>
          <div>
            <strong>Free delivery</strong>
            <span>Orders over $50</span>
          </div>
        </div>

        <div class="benefit">
          <span class="benefit-icon">
            <i class="fa-solid fa-arrow-rotate-left"></i>
          </span>
          <div>
            <strong>Easy returns</strong>
            <span>30-day return period</span>
          </div>
        </div>

        <div class="benefit">
          <span class="benefit-icon">
            <i class="fa-solid fa-shield-halved"></i>
          </span>
          <div>
            <strong>Secure payment</strong>
            <span>Protected checkout</span>
          </div>
        </div>

        <div class="benefit">
          <span class="benefit-icon">
            <i class="fa-solid fa-headset"></i>
          </span>
          <div>
            <strong>Customer support</strong>
            <span>Friendly, practical help</span>
          </div>
        </div>
      </div>
    </section>

    <section class="section" id="categories">
      <div class="container">
        <div class="section-heading">
          <div>
            <p class="section-kicker">Browse quickly</p>
            <h2>Shop by category</h2>
            <p class="section-description">
              Choose a category to instantly filter the product collection.
            </p>
          </div>

          <a class="text-link" href="#products">View all products</a>
        </div>

        <div class="category-grid" id="categoryGrid"></div>
      </div>
    </section>

    <section class="section" id="products">
      <div class="container">
        <div class="section-heading">
          <div>
            <p class="section-kicker">Selected for you</p>
            <h2>Popular products</h2>
            <p class="section-description">
              Useful products with clear pricing, ratings, and quick actions.
            </p>
          </div>

          <button class="text-link" id="clearFilters" type="button">
            Reset filters
          </button>
        </div>

        <div class="catalog-toolbar">
          <div class="filter-list" id="filters" aria-label="Product filters">
            <button class="filter-button active" data-filter="All" type="button">
              All products
            </button>
            <button class="filter-button" data-filter="Fashion" type="button">
              Fashion
            </button>
            <button class="filter-button" data-filter="Tech" type="button">
              Technology
            </button>
            <button class="filter-button" data-filter="Accessories" type="button">
              Accessories
            </button>
            <button class="filter-button" data-filter="Home" type="button">
              Home
            </button>
          </div>

          <select class="sort-control" id="sortSelect" aria-label="Sort products">
            <option value="featured">Sort by: Featured</option>
            <option value="rating">Highest rated</option>
            <option value="low">Price: Low to high</option>
            <option value="high">Price: High to low</option>
          </select>
        </div>

        <p class="result-summary" id="resultSummary" aria-live="polite"></p>
        <div class="product-grid" id="productGrid"></div>
      </div>
    </section>

    <section class="section" id="featured">
      <div class="container">
        <div class="feature-banner">
          <div class="feature-content">
            <p class="section-kicker">Featured offer</p>
            <h2>Powerful performance without the clutter.</h2>
            <p>
              A lightweight premium laptop designed for focused work,
              entertainment, and everyday creativity.
            </p>

            <div class="feature-price">
              $999
              <del>$1,199</del>
            </div>

            <button class="button button-primary" id="dealButton" type="button">
              Add featured deal
              <i class="fa-solid fa-bag-shopping"></i>
            </button>
          </div>

          <div class="feature-image">
            <img
              src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=85"
              alt="A premium laptop on a clean workspace"
              loading="lazy"
            >
          </div>
        </div>
      </div>
    </section>

    <section class="section" id="reviews">
      <div class="container">
        <div class="section-heading">
          <div>
            <p class="section-kicker">Customer feedback</p>
            <h2>Why customers return</h2>
            <p class="section-description">
              Feedback from verified NexusShop customers.
            </p>
          </div>
        </div>

        <div class="review-grid">
          <figure class="review-card">
            <div class="review-stars" aria-label="Five stars">★★★★★</div>
            <blockquote>
              "The categories are easy to browse, checkout feels simple, and
              my order arrived sooner than expected."
            </blockquote>
            <figcaption>
              Olivia Bennett
              <span>Verified customer</span>
            </figcaption>
          </figure>

          <figure class="review-card">
            <div class="review-stars" aria-label="Five stars">★★★★★</div>
            <blockquote>
              "The product information was clear, and the quality exceeded my
              expectations."
            </blockquote>
            <figcaption>
              James Wilson
              <span>Verified customer</span>
            </figcaption>
          </figure>

          <figure class="review-card">
            <div class="review-stars" aria-label="Five stars">★★★★★</div>
            <blockquote>
              "I found what I needed quickly. The mobile shopping experience
              was especially smooth."
            </blockquote>
            <figcaption>
              Sophia Carter
              <span>Verified customer</span>
            </figcaption>
          </figure>
        </div>
      </div>
    </section>

    <section class="newsletter" id="newsletter">
      <div class="container">
        <div class="newsletter-panel">
          <div>
            <p class="section-kicker" style="color: rgb(255 255 255 / 72%);">
              Member offer
            </p>
            <h2>Get 10% off your first order.</h2>
            <p>
              Receive occasional product updates, useful recommendations,
              and member-only offers.
            </p>
          </div>

          <form class="newsletter-form" id="newsletterForm" novalidate>
            <input
              id="newsletterEmail"
              type="email"
              placeholder="Enter your email address"
              aria-label="Email address"
              required
            >
            <button class="button" type="submit">Get my discount</button>
            <p class="form-message" id="newsletterMessage" role="status"></p>
          </form>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <div class="container footer-grid">
      <div class="footer-about">
        <a class="brand" href="#top">
          <span class="brand-mark"><i class="fa-solid fa-n"></i></span>
          <span>Nexus<span>Shop</span></span>
        </a>

        <p>
          Thoughtfully selected fashion, technology, home, and lifestyle
          products for everyday use.
        </p>
      </div>

      <div class="footer-column">
        <h3>Shop</h3>
        <a href="#products">New arrivals</a>
        <a href="#categories">Categories</a>
        <a href="#featured">Featured offer</a>
      </div>

      <div class="footer-column">
        <h3>Customer care</h3>
        <a href="#reviews">Reviews</a>
        <a href="#top">Shipping information</a>
        <a href="#top">Returns and refunds</a>
      </div>

      <div class="footer-column">
        <h3>Contact</h3>
        <a href="mailto:hello@nexusshop.example">hello@nexusshop.example</a>
        <a href="#top">Monday-Friday</a>
        <a href="#top">9:00 AM-6:00 PM</a>
      </div>
    </div>

    <div class="container footer-bottom">
      <span>&copy; <span id="year"></span> NexusShop. All rights reserved.</span>
      <span>Secure shopping. Clear choices. Easy returns.</span>
    </div>
  </footer>

  <div class="toast" id="toast" role="status" aria-live="polite">
    <i class="fa-solid fa-circle-check"></i>
    <span id="toastText"></span>
  </div>

  <script>
    const products = [
      {
        id: 1,
        name: "Everyday Leather Tote",
        category: "Fashion",
        price: 89,
        oldPrice: 119,
        rating: 4.9,
        reviews: 128,
        badge: "Bestseller",
        image: "https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=800&q=85"
      },
      {
        id: 2,
        name: "Studio Wireless Headphones",
        category: "Tech",
        price: 149,
        oldPrice: 189,
        rating: 4.8,
        reviews: 96,
        badge: "Popular",
        image: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=800&q=85"
      },
      {
        id: 3,
        name: "Minimal Ceramic Table Set",
        category: "Home",
        price: 54,
        oldPrice: 69,
        rating: 4.7,
        reviews: 74,
        badge: "New",
        image: "https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?auto=format&fit=crop&w=800&q=85"
      },
      {
        id: 4,
        name: "Classic Everyday Sneakers",
        category: "Fashion",
        price: 78,
        oldPrice: 99,
        rating: 4.9,
        reviews: 211,
        badge: "",
        image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=85"
      },
      {
        id: 5,
        name: "Sculpted Desk Lamp",
        category: "Home",
        price: 64,
        oldPrice: 82,
        rating: 4.6,
        reviews: 58,
        badge: "Sale",
        image: "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=800&q=85"
      },
      {
        id: 6,
        name: "Modern Everyday Watch",
        category: "Accessories",
        price: 125,
        oldPrice: 159,
        rating: 4.8,
        reviews: 87,
        badge: "Limited",
        image: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=85"
      },
      {
        id: 7,
        name: "Compact Instant Camera",
        category: "Tech",
        price: 99,
        oldPrice: 129,
        rating: 4.7,
        reviews: 103,
        badge: "Trending",
        image: "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=800&q=85"
      },
      {
        id: 8,
        name: "Soft Knit Weekend Throw",
        category: "Home",
        price: 48,
        oldPrice: 65,
        rating: 4.9,
        reviews: 142,
        badge: "",
        image: "https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=800&q=85"
      }
    ];

    const categories = [
      {
        name: "Fashion",
        icon: "fa-shirt",
        description: "Clothing and bags"
      },
      {
        name: "Tech",
        icon: "fa-laptop",
        description: "Smart essentials"
      },
      {
        name: "Accessories",
        icon: "fa-gem",
        description: "Finishing touches"
      },
      {
        name: "Home",
        icon: "fa-house",
        description: "Comfort and decor"
      },
      {
        name: "Beauty",
        icon: "fa-spa",
        description: "Personal care"
      },
      {
        name: "Gifts",
        icon: "fa-gift",
        description: "Ideas for everyone"
      }
    ];

    const state = {
      cartCount: 0,
      filter: "All",
      search: "",
      wishlistOnly: false,
      wishlist: new Set()
    };

    const elements = {
      productGrid: document.getElementById("productGrid"),
      categoryGrid: document.getElementById("categoryGrid"),
      filters: document.getElementById("filters"),
      searchInput: document.getElementById("searchInput"),
      mobileSearchInput: document.getElementById("mobileSearchInput"),
      sortSelect: document.getElementById("sortSelect"),
      resultSummary: document.getElementById("resultSummary"),
      cartCount: document.getElementById("cartCount"),
      wishlistCount: document.getElementById("wishlistCount"),
      toast: document.getElementById("toast"),
      toastText: document.getElementById("toastText"),
      mobileMenu: document.getElementById("mobileMenu"),
      menuToggle: document.getElementById("menuToggle")
    };

    let toastTimer;

    function showToast(message) {
      elements.toastText.textContent = message;
      elements.toast.classList.add("show");

      clearTimeout(toastTimer);
      toastTimer = setTimeout(() => {
        elements.toast.classList.remove("show");
      }, 2400);
    }

    function renderCategories() {
      elements.categoryGrid.innerHTML = categories.map(category => `
        <button
          class="category-card"
          type="button"
          data-category="${category.name}"
          aria-label="Shop ${category.name}"
        >
          <i class="fa-solid ${category.icon}"></i>
          <strong>${category.name}</strong>
          <span>${category.description}</span>
        </button>
      `).join("");
    }

    function getVisibleProducts() {
      let list = products.filter(product => {
        const matchesCategory =
          state.filter === "All" || product.category === state.filter;

        const searchText = `${product.name} ${product.category}`.toLowerCase();
        const matchesSearch = searchText.includes(state.search.toLowerCase());

        const matchesWishlist =
          !state.wishlistOnly || state.wishlist.has(product.id);

        return matchesCategory && matchesSearch && matchesWishlist;
      });

      const sort = elements.sortSelect.value;

      if (sort === "low") {
        list.sort((a, b) => a.price - b.price);
      } else if (sort === "high") {
        list.sort((a, b) => b.price - a.price);
      } else if (sort === "rating") {
        list.sort((a, b) => b.rating - a.rating);
      }

      return list;
    }

    function renderProducts() {
      const visibleProducts = getVisibleProducts();

      elements.resultSummary.textContent =
        `${visibleProducts.length} ${visibleProducts.length === 1 ? "product" : "products"} shown`;

      if (!visibleProducts.length) {
        elements.productGrid.innerHTML = `
          <div class="empty-state">
            <i class="fa-solid fa-magnifying-glass"></i>
            <h3>No matching products</h3>
            <p>Try another search term or reset your filters.</p>
          </div>
        `;
        return;
      }

      elements.productGrid.innerHTML = visibleProducts.map(product => {
        const isSaved = state.wishlist.has(product.id);
        const badgeClass = product.badge === "Sale" ? "sale" : "";

        return `
          <article class="product-card">
            <div class="product-image">
              <img
                src="${product.image}"
                alt="${product.name}"
                loading="lazy"
              >

              ${product.badge ? `
                <span class="product-badge ${badgeClass}">
                  ${product.badge}
                </span>
              ` : ""}

              <button
                class="wishlist-button ${isSaved ? "active" : ""}"
                type="button"
                data-wishlist="${product.id}"
                aria-label="${isSaved ? "Remove" : "Add"} ${product.name} ${isSaved ? "from" : "to"} wishlist"
                title="${isSaved ? "Remove from wishlist" : "Add to wishlist"}"
              >
                <i class="${isSaved ? "fa-solid" : "fa-regular"} fa-heart"></i>
              </button>
            </div>

            <div class="product-content">
              <div class="product-category">${product.category}</div>
              <h3 class="product-name">${product.name}</h3>

              <div class="product-rating">
                <span aria-hidden="true" style="color: var(--accent);">★★★★★</span>
                <span>${product.rating} (${product.reviews})</span>
              </div>

              <div class="product-footer">
                <div class="product-price">
                  <strong>$${product.price}</strong>
                  <del>$${product.oldPrice}</del>
                </div>

                <button
                  class="add-button"
                  type="button"
                  data-add="${product.id}"
                  aria-label="Add ${product.name} to shopping bag"
                >
                  Add to bag
                </button>
              </div>
            </div>
          </article>
        `;
      }).join("");
    }

    function updateFilterButtons() {
      document.querySelectorAll("[data-filter]").forEach(button => {
        const active = button.dataset.filter === state.filter;
        button.classList.toggle("active", active);
        button.setAttribute("aria-pressed", String(active));
      });
    }

    function setFilter(filter) {
      state.filter = filter;
      state.wishlistOnly = false;
      updateFilterButtons();
      renderProducts();
    }

    function resetCatalog() {
      state.filter = "All";
      state.search = "";
      state.wishlistOnly = false;

      elements.searchInput.value = "";
      elements.mobileSearchInput.value = "";
      elements.sortSelect.value = "featured";

      updateFilterButtons();
      renderProducts();
    }

    function setSearch(value, sourceInput) {
      state.search = value.trim();
      state.wishlistOnly = false;

      if (sourceInput !== elements.searchInput) {
        elements.searchInput.value = value;
      }

      if (sourceInput !== elements.mobileSearchInput) {
        elements.mobileSearchInput.value = value;
      }

      renderProducts();
    }

    function addToCart(productId) {
      const product = products.find(item => item.id === productId);
      if (!product) return;

      state.cartCount += 1;
      elements.cartCount.textContent = state.cartCount;
      showToast(`${product.name} added to your bag.`);
    }

    function toggleWishlist(productId) {
      const product = products.find(item => item.id === productId);
      if (!product) return;

      if (state.wishlist.has(productId)) {
        state.wishlist.delete(productId);
        showToast(`${product.name} removed from your wishlist.`);
      } else {
        state.wishlist.add(productId);
        showToast(`${product.name} saved to your wishlist.`);
      }

      elements.wishlistCount.textContent = state.wishlist.size;
      renderProducts();
    }

    function showWishlist() {
      state.wishlistOnly = true;
      state.filter = "All";
      state.search = "";

      elements.searchInput.value = "";
      elements.mobileSearchInput.value = "";

      updateFilterButtons();
      renderProducts();
      closeMobileMenu();
      document.getElementById("products").scrollIntoView({ behavior: "smooth" });
    }

    function applyTheme(theme) {
      document.documentElement.dataset.theme = theme;

      const darkMode = theme === "dark";
      const icon = darkMode ? "fa-sun" : "fa-moon";
      const label = darkMode ? "Switch to light theme" : "Switch to dark theme";

      const themeButton = document.getElementById("themeToggle");
      themeButton.innerHTML = `<i class="fa-regular ${icon}"></i>`;
      themeButton.setAttribute("aria-label", label);
      themeButton.title = label;

      document.getElementById("mobileThemeLink").textContent = label;
      document.querySelector('meta[name="theme-color"]').content =
        darkMode ? "#101419" : "#ffffff";
    }

    function toggleTheme() {
      const nextTheme =
        document.documentElement.dataset.theme === "dark" ? "light" : "dark";

      applyTheme(nextTheme);
      localStorage.setItem("nexusshop-theme", nextTheme);
    }

    function openMobileMenu() {
      document.body.classList.add("menu-open");
      elements.mobileMenu.classList.add("open");
      elements.mobileMenu.setAttribute("aria-hidden", "false");
      elements.menuToggle.setAttribute("aria-expanded", "true");
      elements.menuToggle.setAttribute("aria-label", "Close menu");
      elements.menuToggle.innerHTML = '<i class="fa-solid fa-xmark"></i>';
    }

    function closeMobileMenu() {
      document.body.classList.remove("menu-open");
      elements.mobileMenu.classList.remove("open");
      elements.mobileMenu.setAttribute("aria-hidden", "true");
      elements.menuToggle.setAttribute("aria-expanded", "false");
      elements.menuToggle.setAttribute("aria-label", "Open menu");
      elements.menuToggle.innerHTML = '<i class="fa-solid fa-bars"></i>';
    }

    elements.categoryGrid.addEventListener("click", event => {
      const button = event.target.closest("[data-category]");
      if (!button) return;

      const category = button.dataset.category;
      const supportedFilter = [...document.querySelectorAll("[data-filter]")]
        .some(filterButton => filterButton.dataset.filter === category);

      setFilter(supportedFilter ? category : "All");

      if (!supportedFilter) {
        state.search = category;
        elements.searchInput.value = category;
        elements.mobileSearchInput.value = category;
        renderProducts();
      }

      document.getElementById("products").scrollIntoView({ behavior: "smooth" });
    });

    elements.filters.addEventListener("click", event => {
      const button = event.target.closest("[data-filter]");
      if (button) setFilter(button.dataset.filter);
    });

    elements.productGrid.addEventListener("click", event => {
      const addButton = event.target.closest("[data-add]");
      const wishlistButton = event.target.closest("[data-wishlist]");

      if (addButton) {
        addToCart(Number(addButton.dataset.add));
      }

      if (wishlistButton) {
        toggleWishlist(Number(wishlistButton.dataset.wishlist));
      }
    });

    elements.searchInput.addEventListener("input", event => {
      setSearch(event.target.value, elements.searchInput);
    });

    elements.mobileSearchInput.addEventListener("input", event => {
      setSearch(event.target.value, elements.mobileSearchInput);
    });

    elements.sortSelect.addEventListener("change", renderProducts);

    document.getElementById("clearFilters").addEventListener("click", resetCatalog);
    document.getElementById("wishlistTop").addEventListener("click", showWishlist);

    document.getElementById("mobileWishlistLink").addEventListener("click", event => {
      event.preventDefault();
      showWishlist();
    });

    document.getElementById("cartButton").addEventListener("click", () => {
      const message = state.cartCount
        ? `Your shopping bag contains ${state.cartCount} ${state.cartCount === 1 ? "item" : "items"}.`
        : "Your shopping bag is currently empty.";

      showToast(message);
    });

    document.getElementById("dealButton").addEventListener("click", () => {
      state.cartCount += 1;
      elements.cartCount.textContent = state.cartCount;
      showToast("The featured laptop was added to your bag.");
    });

    document.getElementById("themeToggle").addEventListener("click", toggleTheme);

    document.getElementById("mobileThemeLink").addEventListener("click", event => {
      event.preventDefault();
      toggleTheme();
    });

    elements.menuToggle.addEventListener("click", () => {
      const menuIsOpen = elements.mobileMenu.classList.contains("open");
      menuIsOpen ? closeMobileMenu() : openMobileMenu();
    });

    elements.mobileMenu.querySelectorAll("nav a[href^='#']").forEach(link => {
      if (link.id === "mobileWishlistLink" || link.id === "mobileThemeLink") return;
      link.addEventListener("click", closeMobileMenu);
    });

    document.addEventListener("keydown", event => {
      if (event.key === "Escape") closeMobileMenu();
    });

    document.getElementById("newsletterForm").addEventListener("submit", event => {
      event.preventDefault();

      const emailInput = document.getElementById("newsletterEmail");
      const message = document.getElementById("newsletterMessage");

      if (!emailInput.checkValidity()) {
        message.textContent = "Enter a valid email address.";
        emailInput.focus();
        return;
      }

      message.textContent =
        "You're subscribed. Your discount details are ready for your inbox.";
      emailInput.value = "";
    });

    const savedTheme = localStorage.getItem("nexusshop-theme");
    const preferredTheme = window.matchMedia("(prefers-color-scheme: dark)").matches
      ? "dark"
      : "light";

    applyTheme(savedTheme || preferredTheme);
    document.getElementById("year").textContent = new Date().getFullYear();

    renderCategories();
    updateFilterButtons();
    renderProducts();
  </script>
</body>
</html>
