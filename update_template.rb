#!/usr/bin/env ruby -K utf-8

CHILDREN_FOLDERS = {
  'publications' => 'Publications (業績)',
  'funds' => 'Research Funds (研究費)',
  'lectures' => 'Lectures (講義)',
  'memo' => 'Notes about research (研究関連メモ)',
}

def html_by_operator(operator, depth)
  case operator
  when 'navigation'
    html = '<hr><div style="display: flex; justify-content: space-between;"><span style="margin: 0em 0.5em; padding: 0.5em; border: 1px solid #333;">' + CHILDREN_FOLDERS.map{ |k, v| "<a href=\"#{'../' * depth}#{k}\">#{v}</a>" }.join('</span><span style="margin: 0em 0.5em; border: 1px solid #333;">') + '</span></div></hr>'
  else
    raise ArgumentError, "Unknown operator: #{operator}"
  end
  html
end

Dir.glob('**/index.md').each do |infile|
  STDERR.puts "Applying template for #{infile}..."
  if File.exist?(infile)
    buf = File.read(infile)

    buf.gsub!(/(<!--\[begin (.+?)\]-->).+?(<!--\[end \2\]-->)/m){
      begin_tag, operator, end_tag = $1, $2, $3
      depth = File.dirname(infile).split('/').size
      outhtml = html_by_operator(operator, depth)

      begin_tag + outhtml + end_tag
    }
    open(infile, 'w'){ |f| f.write(buf) }
  end
end

