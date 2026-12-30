function Pandoc(doc)
  local years = {}
  for _, bibliography in ipairs(doc.meta.bibliography or {}) do
    local path = pandoc.utils.stringify(bibliography)
    local file = assert(io.open(path, "r"))
    local contents = file:read("*a")
    file:close()
    local references = pandoc.read(contents, "biblatex").meta.references or {}
    for _, reference in ipairs(references) do
      local issued = reference.issued
      if issued then
        years[tostring(reference.id)] = tonumber(pandoc.utils.stringify(issued):match("^%s*(%d%d%d%d)"))
      end
    end
  end

  doc = pandoc.utils.citeproc(doc)
  return doc:walk({
    Div = function(div)
      if div.identifier ~= "refs" or not div.classes:includes("research-references") then
        return nil
      end

      local entries, positions = {}, {}
      for i, block in ipairs(div.content) do
        local key = block.t == "Div" and block.identifier:match("^ref%-(.+)$")
        if key then
          local year = assert(years[key], "Missing publication year for " .. key)
          entries[#entries + 1] = { block = block, year = year, index = i }
          positions[#positions + 1] = i
        end
      end
      table.sort(entries, function(a, b)
        if a.year ~= b.year then return a.year > b.year end
        return a.index < b.index
      end)
      for i, position in ipairs(positions) do
        div.content[position] = entries[i].block
      end
      return div
    end
  })
end
