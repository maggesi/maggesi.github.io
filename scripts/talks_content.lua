function Pandoc(doc)
  local file = assert(io.open('_generated-talks.qmd', 'r'))
  local content = file:read('*a')
  file:close()
  doc.blocks:extend(pandoc.read(content, 'markdown').blocks)
  return doc
end
