-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 Samuil Germanovich Arkanum (https://t.me/Arcanum7)
-- каждая минута: яркость = 8.
meta{ desc = "every minute: brightness = 8" }

every("0 * * * * *", function()
    e7.brightness = 8
end)
