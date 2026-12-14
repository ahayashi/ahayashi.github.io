function Header(el)
  local title = pandoc.utils.stringify(el.content)

  local nokeep = {
    ["Courses"] = true,
    ["Tutorials"] = true,
    ["Conferences"] = true,
    ["Workshops"] = true,
    ["Journal Publications"] = true,
    ["Conference Publications"] = true,
    ["Workshop Publications"] = true,
  }

  if el.level >= 3 then
    local selected = true

    for prefix, _ in pairs(nokeep) do
      if title:sub(1, #prefix) == prefix then
        selected = false
        break
      end
    end

    if not selected then
      el.attributes["unlisted"] = "true"
    end
  end

  return el
end
