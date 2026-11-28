-- conditional_include.lua
function Pandoc(doc)
  local params = quarto.doc.metadata.params
  if params and params.run == true then
    -- Read the content of sub.qmd
    local sub_qmd = io.open("sub.qmd", "r"):read("*all")
    local include = pandoc.RawBlock("markdown", sub_qmd)
    
    -- Find the placeholder and replace it with the content of sub.qmd
    for i, block in ipairs(doc.blocks) do
      if block.t == "Para" and block.content[1].text == "{{< include sub.qmd >}}" then
        table.remove(doc.blocks, i)
        table.insert(doc.blocks, i, include)
      end
    end
  end
  return doc
end
