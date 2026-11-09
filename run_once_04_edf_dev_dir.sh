#!/usr/bin/env sh

# Digital Guardian の除外フォルダ (~/EDF/Yumemi) に ghq root の実体を置き、
# 旧パス ~/dev からシンボリックリンクを張る

EDF_DEV_DIR="$HOME/EDF/Yumemi/dev"
LINK_PATH="$HOME/dev"

mkdir -p "$(dirname "$EDF_DEV_DIR")"

if [ -L "$LINK_PATH" ]; then
    if [ "$(readlink "$LINK_PATH")" = "$EDF_DEV_DIR" ]; then
        echo "~/dev は既に $EDF_DEV_DIR へのリンクです"
    else
        echo "~/dev は別の場所へのリンクです ($(readlink "$LINK_PATH"))。手動で確認してください"
    fi
    exit 0
fi

if [ -d "$LINK_PATH" ]; then
    if [ -e "$EDF_DEV_DIR" ]; then
        echo "~/dev と $EDF_DEV_DIR が両方存在します。手動で統合してください"
        exit 0
    fi
    echo "~/dev を $EDF_DEV_DIR に移動します"
    mv "$LINK_PATH" "$EDF_DEV_DIR"
elif [ -e "$LINK_PATH" ]; then
    echo "~/dev がディレクトリ以外で存在します。手動で確認してください"
    exit 0
else
    mkdir -p "$EDF_DEV_DIR"
fi

ln -s "$EDF_DEV_DIR" "$LINK_PATH"
echo "~/dev -> $EDF_DEV_DIR のリンクを作成しました"
