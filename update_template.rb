#!/usr/bin/env ruby -E utf-8
# -*- coding: utf-8 -*-

CHILDREN_FOLDERS = {
  '' => 'Top (トップ)',
  'publications' => 'Publications (業績)',
  'funds' => 'Research Funds (研究費)',
  'lectures' => 'Lectures (講義)',
  'memo' => 'Notes about research (研究関連メモ)',
}

def html_by_operator(operator, path)
  case operator
  when 'navigation'
    html = '<hr><div style="line-height: 2.2">' + CHILDREN_FOLDERS.map{ |k, v|
      bgcolor = ((((path.empty? || path.first == '.') && k == '') || (path.first == k)) ? 'background: #ffd;' : '')
      "<span style=\"margin: 0.5em; padding: 0.7em; border: 1px solid #333; #{bgcolor}\"><a style=\"display: inline-block; white-space: nowrap\" href=\"#{'../' * path.size}#{k}\">#{v}</a></span>"
    }.join('') + '</div><hr>'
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
      path = File.dirname(infile).split('/')
      outhtml = html_by_operator(operator, path)

      begin_tag + "\n" + outhtml + "\n" + end_tag + "\n"
    }
    open(infile, 'w'){ |f| f.write(buf) }
  end
end
