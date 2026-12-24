local function add_links(div)
  if div.identifier == 'refs' and #div.content > 0 then
    local link = pandoc.Link('Download bibliography (BibTeX)', 'data/publications.bib')
    link.attributes.download = 'publications.bib'
    return {pandoc.Para({link}), div}
  end

  local id = div.identifier:match('^ref%-([a-z0-9][a-z0-9%-]*)$')
  if id then
    local file = io.open('papers/' .. id .. '.qmd', 'r')
    if file then
      file:close()
      div.content:insert(pandoc.Plain({pandoc.Link('Details and open access', 'papers/' .. id .. '.html')}))
      return div
    end
  end
end

-- Order the references by year, newest first, under a heading for each year.
-- Within a year, keep the order chosen by citeproc.
local function group_by_year(blocks, years)
  local groups, order = {}, {}
  for _, block in ipairs(blocks) do
    local id = (block.identifier or ''):match('^ref%-(.+)$')
    local year = assert(years[id], 'No publication year for ' .. tostring(id))
    if not groups[year] then
      groups[year] = {}
      table.insert(order, year)
    end
    table.insert(groups[year], block)
  end
  table.sort(order, function(a, b) return a > b end)
  local result = pandoc.Blocks({})
  for _, year in ipairs(order) do
    result:insert(pandoc.Header(2, tostring(year), {id = 'year-' .. year}))
    result:extend(groups[year])
  end
  return result
end

function Pandoc(doc)
  local years = {}
  for _, reference in ipairs(pandoc.utils.references(doc)) do
    local issued = reference.issued and reference.issued['date-parts']
    years[reference.id] = issued and tonumber(issued[1][1])
  end
  doc = pandoc.utils.citeproc(doc)
  doc = doc:walk({Div = function(div)
    if div.identifier == 'refs' and #div.content > 0 then
      div.content = group_by_year(div.content, years)
      return div
    end
  end})
  return doc:walk({Div = add_links})
end
