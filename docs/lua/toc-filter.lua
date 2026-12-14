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
    for prefix, _ in pairs(nokeep) do
      if title:sub(1, #prefix) == prefix then
        el.classes:insert("unlisted")
        break
      end
    end
  end

  return el
end
