
package com.pfm.controller;

import java.security.Principal;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.pfm.entity.Budget;
import com.pfm.entity.Category;
import com.pfm.entity.Transaction;
import com.pfm.entity.TxnType;
import com.pfm.entity.User;
import com.pfm.repo.BudgetRepo;
import com.pfm.repo.CategoryRepo;
import com.pfm.repo.TransactionRepo;
import com.pfm.repo.UserRepo;
import com.pfm.service.FinanceSummaryService;

import jakarta.servlet.http.HttpSession;

@Controller
public class DashboardController {

    @Autowired
    private CategoryRepo categoryRepo;

    @Autowired
    private UserRepo userRepo;

    @Autowired
    private BudgetRepo budgetRepo;

    @Autowired
    private TransactionRepo transactionRepo;

    @Autowired
    private FinanceSummaryService financeSummaryService;

    // ================= DASHBOARD =================

    @GetMapping("/dashboard")
    public String dashboard(
            HttpSession session,
            Principal principal,
            Model model) {

        // Check authentication
        if (principal == null) {
            return "redirect:/login";
        }

        // Get logged-in user's email
        String email = principal.getName();

        // Find user in database
        User user = userRepo.findByEmail(email).orElse(null);

        if (user == null) {
            return "redirect:/login?error=User not found";
        }

        // Get user ID directly from existing user
        Integer uid = user.getId();

        // Store username in session
        session.setAttribute("userName", user.getName());
        session.setAttribute("userId", uid);

        // Current month date range
        YearMonth ym = YearMonth.now();

        LocalDate fromDate = ym.atDay(1);
        LocalDate toDate = ym.atEndOfMonth();

        // ================= CHART 1: CATEGORY-WISE EXPENSE =================

        List<Transaction> expenses =
                transactionRepo.findByUserIdAndTypeAndDateBetween(
                        uid,
                        TxnType.EXPENSE,
                        fromDate,
                        toDate
                );

        Map<String, Double> categoryExpenseMap =
                new LinkedHashMap<>();

        for (Transaction t : expenses) {

            String category = (t.getCategory() != null)
                    ? t.getCategory().getName()
                    : "Uncategorized";

            categoryExpenseMap.put(
                    category,
                    categoryExpenseMap.getOrDefault(category, 0.0)
                            + t.getAmount()
            );
        }

        model.addAttribute(
                "categoryExpenseMap",
                categoryExpenseMap
        );

        // ================= CHART 2: INCOME VS EXPENSE =================

        List<Transaction> incomes =
                transactionRepo.findByUserIdAndTypeAndDateBetween(
                        uid,
                        TxnType.INCOME,
                        fromDate,
                        toDate
                );

        Double totalIncome = 0.0;

        for (Transaction i : incomes) {
            totalIncome += i.getAmount();
        }

        Double totalExpense = 0.0;

        for (Transaction e : expenses) {
            totalExpense += e.getAmount();
        }

        model.addAttribute("totalIncome", totalIncome);
        model.addAttribute("totalExpense", totalExpense);

        // ================= CHART 3: EXPENSE TREND =================

        Map<LocalDate, Double> dateExpenseMap =
                new TreeMap<>();

        for (Transaction e : expenses) {

            if (e.getDate() == null) {
                continue;
            }

            dateExpenseMap.put(
                    e.getDate(),
                    dateExpenseMap.getOrDefault(e.getDate(), 0.0)
                            + e.getAmount()
            );
        }

        model.addAttribute(
                "dateExpenseMap",
                dateExpenseMap
        );

        // ================= CHART 4: BUDGET VS EXPENSE =================

        int month = ym.getMonthValue();
        int year = ym.getYear();

        List<Budget> budgets =
                budgetRepo.findByUserId(uid);

        Map<String, Double> budgetMap =
                new LinkedHashMap<>();

        for (Budget b : budgets) {

            if (b.getMonth() != month ||
                    b.getYear() != year) {
                continue;
            }

            String category = (b.getCategory() != null)
                    ? b.getCategory().getName()
                    : "Unknown";

            budgetMap.put(
                    category,
                    b.getAmount()
            );
        }

        // Calculate category-wise expense
        Map<String, Double> expenseMap =
                new LinkedHashMap<>();

        for (Transaction e : expenses) {

            String category = (e.getCategory() != null)
                    ? e.getCategory().getName()
                    : "Uncategorized";

            expenseMap.put(
                    category,
                    expenseMap.getOrDefault(category, 0.0)
                            + e.getAmount()
            );
        }

        model.addAttribute("budgetMap", budgetMap);
        model.addAttribute("expenseMap", expenseMap);

        // ================= CACHE MANAGEMENT =================

        financeSummaryService.evictSummary(uid);

        return "dashboard";
    }

    // ================= CATEGORY PAGE =================

    @GetMapping("/category")
    public String CategoryPage(Model model) {

        List<Category> categories =
                categoryRepo.findAll();

        model.addAttribute(
                "categories",
                categories
        );

        return "category";
    }
}
