-- Ghostty mental model -> Rex: a Ghostty window is a Rex session, a Ghostty
-- tab is a Rex tab. One Rex window holds everything.

-- Sessions (what used to be separate Ghostty windows)
rex.action{
  name     = "session_goto",
  title    = "Go to Session by Number",
  category = "Session",
  args     = { index = "integer" },
  run      = function(ctx, args)
    local res, err = rex.call("session.list")
    if not res then return nil, err end
    local s = (res.sessions or {})[args.index]
    if s then
      rex.client.queue("session.select", { session_id = s.session_id })
    end
  end,
}

for i = 1, 9 do
  rex.bind("cmd+alt+" .. i, "session_goto", { index = i })
end

rex.bind("cmd+`", "session.next")             -- like cycling app windows
rex.bind("cmd+shift+`", "session.previous")
rex.bind("cmd+shift+o", "session.switch")     -- fuzzy session picker
rex.bind("cmd+shift+r", "session.rename")
rex.bind("cmd+n", "session.new")              -- "new window" now means new session

-- Tabs (same as Ghostty)
for i = 1, 8 do
  rex.bind("cmd+" .. i, "client.tab.goto", { index = i })
end
rex.bind("cmd+9", "client.tab.goto", { index = -1 })
rex.bind("cmd+shift+]", "client.tab.next")
rex.bind("cmd+shift+[", "client.tab.previous")
rex.bind("cmd+t", "client.tab.new")
rex.bind("cmd+alt+r", "client.tab.rename")
