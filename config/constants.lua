local CRITICAL = 2
local ERROR = 3
local WARNING = 4
local NOTICE = 5
local INFO = 6
local DEBUG = 7

gcs:send_text(INFO, "Motor initialized")
gcs:send_text(WARNING, "Connection unstable")
gcs:send_text(CRITICAL, "Motor controller fault")
