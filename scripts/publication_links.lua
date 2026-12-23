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

function Pandoc(doc)
  return pandoc.utils.citeproc(doc):walk({Div = add_links})
end
