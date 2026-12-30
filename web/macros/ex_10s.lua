-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 Samuil Germanovich Arkanum (https://t.me/Arcanum7)
-- every 10s: effect = "rainbow" (ENUM — только буквенное имя).
meta{ desc = "every 10s: effect = rainbow" }

every("*/10 * * * * *", function()
    e7.effect = "rainbow"
end)
