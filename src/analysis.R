# =====================================================================
# HỒI QUY LOGISTIC: NGUY CƠ SẢN PHỤ (6.058 hồ sơ)
# Chạy từ trên xuống dưới. Bảng lưu trong ket_qua/, hình lưu trong anh/
# Các bước: làm sạch, giả định (Brant, VIF, Spearman, Box-Tidwell),
# phân nhóm, 2 mô hình nhị phân (so với mid), hậu kiểm, ROC,
# độ quan trọng (LR, giảm accuracy, giảm AUC), Cook's distance
# =====================================================================

# 0. KHAI BÁO ---------------------------------------------------------
# Chạy từ thư mục gốc repo, hoặc gọi Rscript bằng đường dẫn tuyệt đối.
script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
ROOT <- if (length(script_arg)) dirname(dirname(normalizePath(sub("^--file=", "", script_arg[1])))) else normalizePath(".")
library(MASS)      # polr
library(car)       # vif
library(ggplot2)   # biểu đồ độ quan trọng
has_brant    <- requireNamespace("brant", quietly = TRUE)
has_corrplot <- requireNamespace("corrplot", quietly = TRUE)
if (!has_brant)    stop("Thiếu gói brant: install.packages('brant')")
if (!has_corrplot) stop("Thiếu gói corrplot: install.packages('corrplot')")

DATA_FILE <- file.path(ROOT, "data", "processed", "data_final_da_lam_sach.csv")
K_FOLD    <- 10      # số fold của kiểm định chéo
set.seed(2026)       # cố định cách chia fold
stopifnot("Không tìm thấy DATA_FILE" = file.exists(DATA_FILE))
dir.create(file.path(ROOT, "reports", "r_results"), recursive = TRUE, showWarnings = FALSE)
setwd(file.path(ROOT, "reports", "r_results"))
dir.create("ket_qua", showWarnings = FALSE)
dir.create("anh", showWarnings = FALSE)

# 1. ĐỌC VÀ LÀM SẠCH DỮ LIỆU -------------------------------------------
ext <- tolower(tools::file_ext(DATA_FILE))
if (ext %in% c("xlsx", "xls")) {
  # file Excel: cần gói readxl, install.packages("readxl") nếu thiếu
  data_raw <- as.data.frame(readxl::read_excel(DATA_FILE))
  names(data_raw) <- make.names(names(data_raw))   # đổi tên cột giống read.csv
} else {
  # file csv: nếu vẫn báo "embedded nul", file là UTF-16, đổi thành fileEncoding = "UTF-16LE"
  data_raw <- read.csv(DATA_FILE, fileEncoding = "UTF-8")
}
print(names(data_raw))
data_clean <- data_raw[, !(names(data_raw) %in% c("Patient.ID", "Name"))]
stopifnot("Dữ liệu thiếu" = !anyNA(data_clean))
stopifnot(ncol(data_clean) == 9)   # 8 biến độc lập + Status
names(data_clean) <- c("Age", "Temp", "HR", "SBP", "DBP", "BMI", "HbA1c", "Glu", "Status")
data_clean$Status <- sub("^(low|mid|high)$", "\\1 risk", as.character(data_clean$Status))
data_clean$Status <- factor(data_clean$Status,
                            levels  = c("low risk", "mid risk", "high risk"),
                            ordered = TRUE)
stopifnot(!anyNA(data_clean$Status))   # lỗi ở đây nghĩa là nhãn Status khác "low/mid/high risk"
vars <- c("Age", "Temp", "HR", "SBP", "DBP", "BMI", "HbA1c", "Glu")
chr  <- as.character(data_clean$Status)

cat("Số mẫu sau làm sạch:", nrow(data_clean), "\n")
print(table(data_clean$Status))
stopifnot(nrow(data_clean) == 6058, all(as.integer(table(data_clean$Status)) == c(1999, 2043, 2016)))

# 2. KIỂM TRA GIẢ ĐỊNH (trên dữ liệu gốc, chưa phân nhóm) -----------------
## 2.1 Brant: mô hình logistic thứ bậc
model_polr <- polr(Status ~ ., data = data_clean, Hess = TRUE)
if (has_brant) {
  brant_res <- brant::brant(model_polr)
  brant_tab <- as.data.frame(brant_res)
  print(brant_tab)
  write.csv(brant_tab, "ket_qua/brant.csv", fileEncoding = "UTF-8")
}

## 2.2 Đa cộng tuyến: VIF
vif_model <- lm(as.numeric(Status) ~ ., data = data_clean[, c(vars, "Status")])
vif_tab <- data.frame(Bien = names(vif(vif_model)), VIF = as.numeric(vif(vif_model)))
vif_tab$R2 <- 1 - 1 / vif_tab$VIF
print(vif_tab)
write.csv(vif_tab, "ket_qua/vif.csv", row.names = FALSE, fileEncoding = "UTF-8")

## 2.3 Ma trận tương quan Spearman (chỉ 8 biến độc lập)
R_sp <- cor(data_clean[, vars], method = "spearman")
dimnames(R_sp) <- list(c("Tuổi", "Nhiệt độ", "Nhịp tim", "SBP", "DBP", "BMI", "HbA1c", "FBG"),
                       c("Tuổi", "Nhiệt độ", "Nhịp tim", "SBP", "DBP", "BMI", "HbA1c", "FBG"))
print(round(R_sp, 2))
cat("|rho| lớn nhất ngoài đường chéo:", round(max(abs(R_sp[upper.tri(R_sp)])), 3), "\n")
if (has_corrplot) {
  png("anh/ma_tran_tuong_quan.png", width = 1600, height = 1600, res = 300)
  corrplot::corrplot(R_sp, method = "color", type = "upper", addCoef.col = "black",
                     number.cex = 0.7, tl.cex = 0.8, tl.col = "black", diag = FALSE)
  dev.off()
}

## 2.4 Tuyến tính với logit: Box-Tidwell, tham chiếu là mid
pairs <- list("high vs mid" = "high risk", "low vs mid" = "low risk")
bt <- do.call(rbind, lapply(names(pairs), function(nm) {
  idx <- which(chr %in% c(pairs[[nm]], "mid risk"))
  d <- data_clean[idx, vars]
  d$y <- as.integer(chr[idx] == pairs[[nm]])
  do.call(rbind, lapply(vars, function(v) {
    d$xlx <- d[[v]] * log(d[[v]])
    f   <- as.formula(paste("y ~", paste(vars, collapse = " + "), "+ xlx"))
    fit <- suppressWarnings(glm(f, family = binomial, data = d))
    p   <- coef(summary(fit))["xlx", "Pr(>|z|)"]
    data.frame(so_sanh = nm, bien = v, p_value = p,
               ket_luan = ifelse(p < 0.05, "Vi pham", "Dat"))
  }))
}))
print(bt)
cat("Ngưỡng Bonferroni (16 kiểm định):", 0.05 / nrow(bt), "\n")
write.csv(bt, "ket_qua/box_tidwell.csv", row.names = FALSE, fileEncoding = "UTF-8")

# 3. PHÂN NHÓM BIẾN (nhóm đầu tiên trong "ref" là nhóm tham chiếu) -------
# Khoảng dạng [a, b). Nếu bảng đếm bên dưới lệch với slide thì đổi right = FALSE thành TRUE.
cfg <- list(
  Age   = list(b = c(-Inf, 20, 30, 38, Inf),   l = c("<20", "20-30", "30-38", ">=38"),          ref = "20-30"),
  HR    = list(b = c(-Inf, 60, 90, Inf),       l = c("<60", "60-90", ">=90"),                    ref = "60-90"),
  SBP   = list(b = c(-Inf, 119, 140, 160, Inf), l = c("<119", "119-140", "140-160", ">=160"),    ref = "119-140"),
  DBP   = list(b = c(-Inf, 80, 90, 100, Inf),  l = c("<80", "80-90", "90-100", ">=100"),         ref = "80-90"),
  BMI   = list(b = c(-Inf, 17, 25, Inf),       l = c("<17", "17-25", ">=25"),                    ref = "17-25"),
  HbA1c = list(b = c(-Inf, 32, 42, 47, Inf),   l = c("<32", "32-42", "42-47", ">=47"),           ref = "32-42"),
  Temp  = list(b = c(-Inf, 97.5, 99, Inf),     l = c("<97.5", "97.5-99", ">=99"),                ref = "97.5-99"),
  Glu   = list(b = c(-Inf, 5.9, 6.7, Inf),     l = c("<5.9", "5.9-6.7", ">=6.7"),                ref = "5.9-6.7")
)
for (v in names(cfg)) {
  g <- cut(data_clean[[v]], breaks = cfg[[v]]$b, labels = cfg[[v]]$l, right = FALSE)
  data_clean[[paste0(v, "_g")]] <- relevel(g, ref = cfg[[v]]$ref)
}
vars_g <- paste0(vars, "_g")
stopifnot(!anyNA(data_clean[, vars_g]))

# Bảng đếm số mẫu theo nhóm và lớp: so với bảng trong slide
bang_dem <- do.call(rbind, lapply(vars_g, function(v) {
  t <- table(data_clean[[v]], data_clean$Status)
  data.frame(bien = v, nhom = rownames(t), high = t[, "high risk"],
             mid = t[, "mid risk"], low = t[, "low risk"], row.names = NULL)
}))
print(bang_dem)
write.csv(bang_dem, "ket_qua/bang_dem_nhom.csv", row.names = FALSE, fileEncoding = "UTF-8")

# 4. HAI MÔ HÌNH NHỊ PHÂN SO VỚI MID --------------------------------------
# Ma trận biến giả (nhóm tham chiếu bị bỏ), mỗi cột là một biến giả
X_all <- as.data.frame(model.matrix(~ ., data = data_clean[, vars_g])[, -1])

D <- lapply(pairs, function(pos) {
  idx <- which(chr %in% c(pos, "mid risk"))
  d <- X_all[idx, , drop = FALSE]
  d$y <- as.integer(chr[idx] == pos)   # 1 = lớp đang so (high hoặc low), 0 = mid
  d
})

fit_glm <- function(d, cols = setdiff(names(d), "y")) {
  f <- reformulate(sprintf("`%s`", cols), response = "y")
  suppressWarnings(glm(f, family = binomial, data = d))
}
fits <- lapply(D, fit_glm)

for (nm in names(fits)) {
  cat("\n===", nm, "| số mẫu:", nrow(D[[nm]]), "| số hệ số ước lượng được:", fits[[nm]]$rank, "===\n")
  bi_loai <- names(coef(fits[[nm]]))[is.na(coef(fits[[nm]]))]
  if (length(bi_loai) > 0) cat("Biến giả bị NA (cột toàn 0 hoặc cộng tuyến hoàn toàn):",
                               paste(bi_loai, collapse = ", "), "\n")
}

# Bảng OR, khoảng tin cậy Wald 95%, mức tin cậy
or_tab <- do.call(rbind, lapply(names(fits), function(nm) {
  s <- coef(summary(fits[[nm]]))
  s <- s[rownames(s) != "(Intercept)", , drop = FALSE]
  data.frame(mo_hinh = nm, bien = rownames(s), beta = s[, 1], SE = s[, 2],
             OR = exp(s[, 1]), lo = exp(s[, 1] - 1.96 * s[, 2]),
             hi = exp(s[, 1] + 1.96 * s[, 2]), p = s[, 4], row.names = NULL)
}))
# Số mẫu nhỏ nhất trong hai lớp đang so sánh, tại nhóm của biến giả đó
bien_g <- sub("^`?([A-Za-z0-9]+_g).*$", "\\1", or_tab$bien)
nhom_g <- sub("`$", "", sub("^`?[A-Za-z0-9]+_g", "", or_tab$bien))
or_tab$n_nho <- unlist(mapply(function(m, b, n) {
  r <- bang_dem[bang_dem$bien == b & bang_dem$nhom == n, ]
  if (m == "high vs mid") min(r$high, r$mid) else min(r$low, r$mid)
}, or_tab$mo_hinh, bien_g, nhom_g, USE.NAMES = FALSE))
N_MIN <- 5   # nhóm có ít hơn N_MIN mẫu ở một trong hai lớp thì OR không đáng tin
or_tab$muc_tin_cay <- with(or_tab, ifelse(SE > 10 | !is.finite(hi) | lo == 0 | n_nho < N_MIN, "Không đáng tin",
                                   ifelse(p < 0.05, "Đáng tin", "Chưa đủ bằng chứng")))
print(or_tab)
write.csv(or_tab, "ket_qua/bang_OR.csv", row.names = FALSE, fileEncoding = "UTF-8")

# 5. HÀM ĐÁNH GIÁ ---------------------------------------------------------
metrics <- function(y, p, thr = 0.5) {
  pred <- as.integer(p >= thr)
  TP <- sum(pred == 1 & y == 1); TN <- sum(pred == 0 & y == 0)
  FP <- sum(pred == 1 & y == 0); FN <- sum(pred == 0 & y == 1)
  Recall <- TP / (TP + FN); Precision <- TP / (TP + FP)
  c(TP = TP, TN = TN, FP = FP, FN = FN,
    Accuracy = (TP + TN) / (TP + TN + FP + FN), Recall = Recall,
    Specificity = TN / (TN + FP), Precision = Precision, NPV = TN / (TN + FN),
    FPR = FP / (FP + TN), FNR = FN / (FN + TP),
    F1 = 2 * Precision * Recall / (Precision + Recall))
}
acc <- function(y, p, thr = 0.5) mean((p >= thr) == (y == 1))
auc <- function(y, p) {   # AUC theo Mann-Whitney, xử lý đúng các giá trị trùng nhau
  r <- rank(p); n1 <- sum(y == 1); n0 <- sum(y == 0)
  (sum(r[y == 1]) - n1 * (n1 + 1) / 2) / (n1 * n0)
}
roc_xy <- function(y, p) {
  thr <- sort(unique(p), decreasing = TRUE)
  data.frame(fpr = c(0, sapply(thr, function(t) mean(p[y == 0] >= t))),
             tpr = c(0, sapply(thr, function(t) mean(p[y == 1] >= t))))
}
make_folds <- function(y, k = K_FOLD) {   # chia fold phân tầng theo lớp
  f <- integer(length(y))
  for (cl in 0:1) {
    i <- which(y == cl)
    f[i] <- sample(rep(seq_len(k), length.out = length(i)))
  }
  f
}
cv_pred <- function(d, cols, folds) {   # xác suất dự đoán ngoài mẫu (out-of-fold)
  p <- numeric(nrow(d))
  for (k in sort(unique(folds))) {
    te <- folds == k
    m  <- fit_glm(d[!te, , drop = FALSE], cols)
    p[te] <- suppressWarnings(predict(m, newdata = d[te, , drop = FALSE], type = "response"))
  }
  p
}

FOLDS     <- lapply(D, function(d) make_folds(d$y))
P_CV_FULL <- lapply(names(D), function(nm) cv_pred(D[[nm]], setdiff(names(D[[nm]]), "y"), FOLDS[[nm]]))
names(P_CV_FULL) <- names(D)

# 6. HẬU KIỂM -------------------------------------------------------------
# Trong mẫu (như slide) và kiểm định chéo 10 fold (đáng tin hơn)
hk_in <- t(sapply(names(fits), function(nm)
  c(n = nrow(D[[nm]]), metrics(D[[nm]]$y, fitted(fits[[nm]])), AUC = auc(D[[nm]]$y, fitted(fits[[nm]])))))
hk_cv <- t(sapply(names(fits), function(nm)
  c(n = nrow(D[[nm]]), metrics(D[[nm]]$y, P_CV_FULL[[nm]]), AUC = auc(D[[nm]]$y, P_CV_FULL[[nm]]))))
cat("\n=== Hậu kiểm trong mẫu ===\n");        print(round(hk_in, 4))
cat("\n=== Hậu kiểm kiểm định chéo ===\n");   print(round(hk_cv, 4))
write.csv(round(hk_in, 4), "ket_qua/hau_kiem_trong_mau.csv", fileEncoding = "UTF-8")
write.csv(round(hk_cv, 4), "ket_qua/hau_kiem_cv.csv", fileEncoding = "UTF-8")

# ROC (trong mẫu), trục x là FPR
png("anh/roc.png", width = 1800, height = 1800, res = 300)
plot(NULL, xlim = c(0, 1), ylim = c(0, 1), xlab = "FPR (1 - Specificity)", ylab = "Recall (Sensitivity)")
abline(0, 1, col = "grey")
cols_roc <- c("royalblue", "tomato")
for (i in seq_along(fits)) {
  r <- roc_xy(D[[i]]$y, fitted(fits[[i]]))
  lines(r$fpr, r$tpr, col = cols_roc[i], lwd = 2)
}
legend("bottomright", legend = sprintf("%s (AUC=%.3f)", names(fits), hk_in[, "AUC"]),
       col = cols_roc, lwd = 2, bty = "n")
dev.off()

# 7. ĐỘ QUAN TRỌNG CỦA BIẾN -------------------------------------------------
# Bỏ toàn bộ biến giả của một biến, ước lượng lại, so với mô hình đầy đủ
pct <- function(x) { x <- pmax(x, 0); x / sum(x, na.rm = TRUE) * 100 }   # giá trị âm gán 0

importance <- function(nm) {
  d <- D[[nm]]; full <- fits[[nm]]; full_cols <- setdiff(names(d), "y")
  b <- c(acc_in = acc(d$y, fitted(full)), auc_in = auc(d$y, fitted(full)),
         acc_cv = acc(d$y, P_CV_FULL[[nm]]), auc_cv = auc(d$y, P_CV_FULL[[nm]]))
  res <- do.call(rbind, lapply(vars_g, function(v) {
    cols  <- full_cols[!startsWith(full_cols, v)]
    red   <- fit_glm(d, cols)
    p_cv  <- cv_pred(d, cols, FOLDS[[nm]])
    LR    <- max(as.numeric(2 * (logLik(full) - logLik(red))), 0)
    ddf   <- full$rank - red$rank
    data.frame(Bien = sub("_g$", "", v), df = ddf, LR = LR,
               p = ifelse(ddf > 0, pchisq(LR, ddf, lower.tail = FALSE), NA),
               LR_per_df = ifelse(ddf > 0, LR / ddf, NA),
               dAcc_in = unname(b["acc_in"] - acc(d$y, fitted(red))),
               dAUC_in = unname(b["auc_in"] - auc(d$y, fitted(red))),
               dAcc_cv = unname(b["acc_cv"] - acc(d$y, p_cv)),
               dAUC_cv = unname(b["auc_cv"] - auc(d$y, p_cv)))
  }))
  res$C_LR     <- pct(res$LR_per_df)
  res$C_Acc_in <- pct(res$dAcc_in)
  res$C_Acc_cv <- pct(res$dAcc_cv)
  res$C_AUC_cv <- pct(res$dAUC_cv)
  res[order(-res$LR_per_df), ]
}
imp <- setNames(lapply(names(fits), importance), names(fits))
for (nm in names(imp)) {
  cat("\n=== Độ quan trọng:", nm, "===\n")
  print(imp[[nm]], digits = 4, row.names = FALSE)
  write.csv(imp[[nm]], sprintf("ket_qua/do_quan_trong_%s.csv", gsub(" ", "_", nm)),
            row.names = FALSE, fileEncoding = "UTF-8")
}

# Biểu đồ: phần trăm đóng góp theo LR và theo giảm AUC hoặc accuracy (kiểm định chéo)
CHON_DO <- "AUC"   # thước đo thứ hai: "AUC" (không phụ thuộc ngưỡng 0,5) hoặc "Acc" (accuracy)
nhan_do <- if (CHON_DO == "AUC") "Theo giảm AUC" else "Theo giảm accuracy"
thu_tu <- rev(c("SBP", "HbA1c", "BMI", "HR", "Glu", "Age", "Temp", "DBP"))
imp_long <- do.call(rbind, lapply(names(imp), function(nm) {
  r <- imp[[nm]]
  rbind(data.frame(mo_hinh = nm, Bien = r$Bien, do_do = "Theo LR", pct = r$C_LR),
        data.frame(mo_hinh = nm, Bien = r$Bien, do_do = nhan_do,
                   pct = if (CHON_DO == "AUC") r$C_AUC_cv else r$C_Acc_cv))
}))
imp_long <- imp_long[!is.na(imp_long$pct), ]   # bỏ biến không có hệ số ước lượng được (df = 0)
imp_long$Bien <- factor(imp_long$Bien, levels = thu_tu)
g <- ggplot(imp_long, aes(x = pct, y = Bien, fill = do_do)) +
  geom_col(position = position_dodge(0.8), width = 0.7) +
  geom_text(aes(label = sprintf("%.1f%%", pct)), position = position_dodge(0.8), hjust = -0.1, size = 2.8) +
  facet_wrap(~ mo_hinh) +
  scale_fill_manual(values = setNames(c("#2878D6", "#EE6A35"), c("Theo LR", nhan_do))) +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.15))) +
  labs(x = "Phần trăm đóng góp (%)", y = NULL, fill = NULL) +
  theme_minimal() + theme(legend.position = "top")
ggsave("anh/do_quan_trong.png", g, width = 10, height = 5, dpi = 300)

# 8. ĐIỂM NGOẠI LỆ VÀ ĐIỂM ẢNH HƯỞNG LỚN: Cook's distance ---------------------
for (nm in names(fits)) {
  cd <- cooks.distance(fits[[nm]])
  cat("\n===", nm, "| Cook's distance lớn nhất:", round(max(cd), 4),
      "| số mẫu > 4/n:", sum(cd > 4 / length(cd)), "| số mẫu > 1:", sum(cd > 1), "\n")
  print(round(sort(cd, decreasing = TRUE)[1:5], 4))
}

cat("\nXong. Bảng trong ket_qua/, hình trong anh/ (ma_tran_tuong_quan, roc, do_quan_trong).\n")

writeLines(capture.output(sessionInfo()), "ket_qua/sessionInfo.txt")
