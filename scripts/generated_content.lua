-- Append the generated file named in the page's "generated" metadata field.
function Pandoc(doc)
  local file = assert(io.open(pandoc.utils.stringify(doc.meta.generated), 'r'))
  local content = file:read('*a')
  file:close()
  doc.blocks:extend(pandoc.read(content, 'markdown').blocks)
  return doc
end
