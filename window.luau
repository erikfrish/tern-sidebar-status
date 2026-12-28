-- Moves a tab to position 1 of its session when its agent starts work, asks a question, or
-- finishes; never on focus. Highlights are CSS alone (status.css), from Tern's own tab states.
local function bump_tab(cx: any, pane_id: number)
	local tab_id = cx.session:tab_of(pane_id)
	if tab_id then
		pcall(function()
			cx.layout:order_tab(tab_id, 1)
		end)
	end
end

tern.on("agent_finished", function(ev, cx)
	if ev.result == "done" or ev.result == "failed" then
		bump_tab(cx, ev.pane)
	end
end)

tern.on("agent_state", function(ev, cx)
	if ev.old ~= ev.new and (ev.new == "working" or ev.new == "waiting_input") then
		bump_tab(cx, ev.pane)
	end
end)
