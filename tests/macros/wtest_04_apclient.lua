-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 Samuil Germanovich Arkanum (https://t.me/Arcanum7)
-- WTEST-04 (19:42): визуальный перебор цвета цифр (effect=mono) — каждые 2 мин.
meta{ desc = "WTEST-04 19:42 colors A" }

every("0 42 19 * * *", function() e7.color("#FF0000") end)
every("0 44 19 * * *", function() e7.color("#00FF00") end)
every("0 46 19 * * *", function() e7.color("#0000FF") end)
every("0 48 19 * * *", function() e7.color("#FFFF00") end)
every("0 50 19 * * *", function() e7.color("#FF00FF") end)
every("0 52 19 * * *", function() e7.color("#00FFFF") end)
every("0 54 19 * * *", function() e7.color("#FFFFFF") end)
every("0 56 19 * * *", function() e7.color("#FF0000") end)
