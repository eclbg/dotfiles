-- Like tmux-open: Ctrl+O in copy mode opens the selected link in the browser.
-- Loaded by init.lua to bind Ctrl+O, and run by `rex do` to do the work: only a
-- script's queued client actions run at once, so it can yank the selection
-- (which leaves copy mode) and then read it from the clipboard.
local source = debug.getinfo(1, "S").source:gsub("^@", "")

if rex.args then
  rex.client.queue("pane.copy_mode.yank")
  local result = rex.exec({ "pbpaste" })
  local link = result and result.ok and result.stdout:match("^%s*(.-)%s*$") or ""
  if not link:match("^%a[%w+.-]*://%S+$") then
    error("Not a link: " .. link, 0)
  end
  rex.exec({ "open", link })
else
  rex.action{
    name = "open_selected_link",
    title = "Open Selected Link",
    description = "Yank copy mode's selection and open it as a link.",
    run = function(ctx)
      -- The server's PATH has no rex, so use the CLI the Mac app installs.
      local cli = os.getenv("HOME") .. "/Library/Application Support/"
        .. "com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex"
      assert(rex.exec.start({ cli, "-C", ctx.client_id, "do", source }, { detach = true }))
    end,
  }
  -- Ctrl+O, so o keeps its default of swapping the selection ends.
  rex.bind("copy/ctrl+o", "open_selected_link")
end
