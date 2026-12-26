
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
    .navbar-wrapper {
        background: #eef5fb;
        padding: 20px;
        font-family: "Segoe UI", system-ui, sans-serif;
    }

    .navbar {
        max-width: 1200px;
        min-height: 68px;
        margin: auto;
        padding: 12px 24px;
        background: #ffffff;
        border: 1px solid #dce7f2;
        border-radius: 18px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 18px;
        box-shadow: 0 10px 28px rgba(23, 54, 93, 0.07);
    }

    .navbar-title {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        flex-shrink: 0;
        color: #17365d;
        text-decoration: none;
        font-size: 19px;
        font-weight: 750;
        letter-spacing: -0.3px;
    }

    .navbar-title i {
        color: #0d9488;
        font-size: 22px;
    }

    .navbar-title:hover {
        color: #0d9488;
    }

    .navbar-menu {
        display: flex;
        align-items: center;
        justify-content: center;
        flex-wrap: wrap;
        gap: 5px;
    }

    .navbar-menu a {
        display: inline-flex;
        align-items: center;
        padding: 10px 12px;
        border-radius: 10px;
        color: #526782;
        text-decoration: none;
        font-size: 13px;
        font-weight: 600;
        white-space: nowrap;
        transition: background 0.2s ease, color 0.2s ease;
    }

    .navbar-menu a:hover,
    .navbar-menu a:focus-visible {
        background: #e6f7f3;
        color: #0d9488;
        outline: none;
    }

    .logout-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        padding: 10px 16px;
        background: #fff0f0;
        border: 1px solid #f5cccc;
        border-radius: 11px;
        color: #dc5555;
        font-size: 13px;
        font-weight: 700;
        cursor: pointer;
        white-space: nowrap;
        transition: background 0.2s ease, color 0.2s ease;
    }

    .logout-btn:hover {
        background: #dc5555;
        border-color: #dc5555;
        color: #ffffff;
    }

    .navbar-toggle {
        display: none;
        width: 42px;
        height: 40px;
        border: 1px solid #dce7f2;
        border-radius: 10px;
        background: #f3f7fc;
        color: #17365d;
        font-size: 18px;
        cursor: pointer;
    }

    @media (max-width: 1050px) {
        .navbar {
            flex-wrap: wrap;
        }

        .navbar-menu {
            order: 3;
            width: 100%;
        }
    }

    @media (max-width: 768px) {
        .navbar-wrapper {
            padding: 12px;
        }

        .navbar {
            padding: 14px;
            gap: 12px;
        }

        .navbar-title {
            font-size: 17px;
        }

        .navbar-toggle {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-left: auto;
        }

        .navbar-menu {
            display: none;
            flex-direction: column;
            align-items: stretch;
            gap: 5px;
        }

        .navbar-menu.open {
            display: flex;
        }

        .navbar-menu a {
            width: 100%;
            padding: 12px;
        }

        .navbar form {
            margin-left: auto;
        }
    }

    @media (prefers-reduced-motion: reduce) {
        .navbar *,
        .navbar *::before,
        .navbar *::after {
            transition: none;
        }
    }
</style>

<div class="navbar-wrapper">
    <nav class="navbar" aria-label="Main navigation">

        <a href="dashboard" class="navbar-title">
            <i class="fa-solid fa-wallet" aria-hidden="true"></i>
            <span>Finance Dashboard</span>
        </a>

        <button type="button"
                class="navbar-toggle"
                id="navbarToggle"
                aria-label="Toggle navigation"
                aria-controls="navbarMenu"
                aria-expanded="false">

            <i class="fa-solid fa-bars" aria-hidden="true"></i>
        </button>

        <div class="navbar-menu" id="navbarMenu">

            <a href="/transactions">
                Transactions
            </a>

            <a href="/addtransaction">
                Add Transaction
            </a>

            <a href="/budget">
                Budget
            </a>

            <a href="category">
                Category
            </a>

            <a href="report">
                Report
            </a>

        </div>

        <form action="logout" method="post" style="margin:0;">
            <button type="submit" class="logout-btn">
                <i class="fa-solid fa-right-from-bracket"
                   aria-hidden="true"></i>
                Logout
            </button>
        </form>

    </nav>
</div>

<script>
    (function () {
        const toggle = document.getElementById("navbarToggle");
        const menu = document.getElementById("navbarMenu");

        if (toggle && menu) {
            toggle.addEventListener("click", function () {

                const isOpen = menu.classList.toggle("open");

                toggle.setAttribute("aria-expanded", String(isOpen));

                const icon = toggle.querySelector("i");

                if (icon) {
                    icon.className = isOpen
                        ? "fa-solid fa-xmark"
                        : "fa-solid fa-bars";
                }
            });
        }
    })();
</script>
