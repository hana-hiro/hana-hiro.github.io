#!/usr/bin/env ruby -K utf-8

CHILDREN_FOLDERS = {
  '' => 'Top (トップ)',
  'publications' => 'Publications (業績)',
  'funds' => 'Research Funds (研究費)',
  'lectures' => 'Lectures (講義)',
  'memo' => 'Notes about research (研究関連メモ)',
}

def html_by_operator(operator, depth)
  case operator
  when 'navigation'
    html = '<hr><div style="line-height: 2.2em">' + CHILDREN_FOLDERS.map{ |k, v| "<span style=\"margin: 0.5em; padding: 0.5em; border: 1px solid #333; background: #ddf;\"><a style=\"display: inline-block; white-space: nowrap\" href=\"#{'../' * depth}#{k}\">#{v}</a></span>" }.join('') + '</div><hr>'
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

