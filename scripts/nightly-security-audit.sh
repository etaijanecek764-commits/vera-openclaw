#!/bin/bash
# ============================================================
# OpenClaw 夜间安全巡检脚本
# 执行时间: 每天凌晨 03:00 (Asia/Shanghai)
# 功能: 配置基线校验 + 安全审计 + 异常告警
# ============================================================

set -e

OC_DIR="${OPENCLAW_DIR:-$HOME/.openclaw}"
LOG_DIR="$OC_DIR/logs"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
LOG_FILE="$LOG_DIR/nightly-audit-$(date '+%Y%m%d').log"

# 确保日志目录存在
mkdir -p "$LOG_DIR"

log() {
    echo "[$TIMESTAMP] $1" | tee -a "$LOG_FILE"
}

log "========== 夜间安全巡检开始 =========="

# ---- 1. 配置文件哈希基线校验 ----
log "[1/3] 校验配置文件基线..."
BASELINE_FILE="$OC_DIR/.config-baseline.sha256"
CONFIG_FILE="$OC_DIR/openclaw.json"

if [ -f "$BASELINE_FILE" ]; then
    if sha256sum -c "$BASELINE_FILE" > /dev/null 2>&1; then
        log "[OK] 配置文件哈希校验通过"
    else
        log "[ALERT] 配置文件已被修改！需要人工检查！"
        # 输出差异供人工审查
        sha256sum "$CONFIG_FILE" | tee -a "$LOG_FILE"
    fi
else
    log "[WARN] 未找到基线文件，跳过校验"
fi

# ---- 2. 安全审计（预筛选关键项）----
log "[2/3] 运行安全审计..."
AUDIT_OUTPUT=$(openclaw security audit 2>&1 || true)

# 只保留关键行：WARNING/ALERT/ERROR/audit/summary
echo "$AUDIT_OUTPUT" | grep -iE '(warn|alert|error|summary|attack surface|issue|fix)' | head -30 >> "$LOG_FILE" || true

# 检查是否有 ERROR 或 ALERT
if echo "$AUDIT_OUTPUT" | grep -qiE '(error|alert|critical)'; then
    log "[ALERT] 安全审计发现问题，请查看完整日志"
else
    log "[OK] 安全审计无严重警告"
fi

# ---- 3. credentials 目录权限检查 ----
log "[3/3] 检查敏感目录权限..."
CREDS_PERMS=$(stat -c '%a' "$OC_DIR/credentials" 2>/dev/null || echo "N/A")
if [ "$CREDS_PERMS" = "700" ]; then
    log "[OK] credentials 权限正常 ($CREDS_PERMS)"
else
    log "[ALERT] credentials 权限异常: $CREDS_PERMS (应为 700)"
fi

log "========== 夜间安全巡检完成 =========="
log ""
