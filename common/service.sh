#!/system/bin/sh
# 请不要硬编码/magisk/modname/...;相反，请使用$MODDIR/...
# 这将使您的脚本兼容，即使Magisk以后改变挂载点
MODDIR=${0%/*}

# 该脚本将在设备开机后作为延迟服务启动

# 等待系统启动完成
sleep 30

# 清除 Gboard 字体缓存
rm -rf /data/data/com.google.android.inputmethod.latin/cache/*
rm -rf /data/user_de/*/com.google.android.inputmethod.latin/cache/*
rm -rf /data/dalvik-cache/*

# 强制停止时钟和 Gboard 进程
am force-stop com.google.android.deskclock
am force-stop com.google.android.inputmethod.latin
am force-stop com.android.deskclock

# 清除系统字体缓存
rm -rf /data/system/package_cache/*
rm -rf /data/resource-cache/*

# 重新构建资源缓存
pm compile -m all

# 再次等待，确保清理完成
sleep 5

# 重新启动 Gboard（可选，让用户重新选择键盘时生效）



