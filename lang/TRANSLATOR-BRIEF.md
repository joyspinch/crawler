# 地底爬行 翻译说明（给译者）

源文件：`lang/zh-Hans.json`（键 → 简体中文）。为每种目标语言写 `lang/<code>.json`：结构完全相同的平铺对象 `{"键": "译文"}`，**701 个键一个不少**，值不能为空。

游戏：回合制地牢探险 roguelike（深色奇幻、略带幽默）。玩家是提灯的地底探险者，下潜十层，击败守关者和首领。语气：简洁、有冒险感，像正式发行的 roguelike（参考同类游戏的本地化习惯，**不要逐字直译**）。

## 硬规则
- `{0}` `{1}` `{2}` 占位符必须原样保留（数量一致，位置可按语序调整）。
- 数字、`+`、`-`、`%`、键名（WASD、Q、Esc、F11、H、M、Enter、1–8）保持原样。
- `\n` 换行按原样保留（如有）。
- 中文书名号「」在西文里换成该语言惯用的引号（英语 “ ” 或不加引号、德语 „ “、法语 « »、俄语 « »、波兰语 „ ” 等）；日文保留「」；韩文用 ‘ ’ 或「」。
- 非中日语言里**不得残留任何汉字**。

## 长度
- 按钮（键名含 `drawMenu`、`drawPause`、`drawSettings`、`drawResult`、`drawShop`、`drawEvent`、`drawClass`、`drawCamp`、`set.`、`shop.`）：尽量短。英语控制在原文中文字数 ×2.5 个字母以内，宁可意译。
- `relic.N.glyph`：遗物图标上的**单个字**。中日韩/繁体给 1 个字；拉丁/西里尔/越南/印尼/土耳其/波兰语给 1–2 个大写字母（取名字首字母，如 Vampire Fang → "VF" 或 "F"）；泰语给 1 个字符。
- `art.shopSign`（商人头顶招牌，极小）：≤ 4 个拉丁字母（如 "SHOP"），CJK 1 个字。
- `ui.drawResult.11`（结算印章「新纪录」）：CJK ≤ 4 字；其他语言 ≤ 6 个字母（如 "BEST!"、"RECORD"）。
- 标题类（`banner.*`、`hud.floorN` 等）简短。
- `mob.N.name`、`class.N.*` 等专有名词意译为该语言自然的奇幻名词。

## 术语表
在 `lang/glossary-<你负责的语言代码用-连接>.md` 里写一张表：本游戏专有名词与关键词（职业名与称号、技能、首领、地貌、货币「灵魂碎片/金币」、「守关者」「精英」「词缀」「遗物」「天赋」「行囊」「深渊难度」「营地」、状态词 中毒/灼烧/冻结/护盾/眩晕/隐身/暴击/闪避/经验 等）→ 你各语言的译名。全文统一使用这些译名。

## 自检（必须做）
```bash
cd /Users/qq/Desktop/game/crawler
python3 ../tools/lang.py check client/src        # 你的语言那一行：missing 0, placeholder 0, extra 0
python3 ../common/platform/tools/loc.py check lang --base zh-Hans --langs all   # 残留汉字/长度异常/空串
```
只写 `lang/<code>.json` 和自己的 glossary 文件，不要改其他任何文件、不要编译。
