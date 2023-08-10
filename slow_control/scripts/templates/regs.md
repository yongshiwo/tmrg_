<%
    html_lines = []
    for r in registers:
        f_idx = 0
        line  = '<tr>'
        line += '<td rowspan="'+str(len(r['fields']))+'">'+r['name']+'</td>'
        line += '<td rowspan="'+str(len(r['fields']))+'">'+r['type']+'</td>'
        line += '<td rowspan="'+str(len(r['fields']))+'">'+'0x{:x}'.format(r["addr"])+'</td>'
        for f in r["fields"]:
            if f_idx != 0:
                line = '<tr>'
            else:
                f_idx = 1

            line += '<td>'+f['name']+'</td>'
            if f["msb"] == f["lsb"]:
                line += '<td>'+str(f['msb'])+'</td>'
            else:
                line += '<td>['+str(f['msb'])+':'+str(f['lsb'])+']</td>'
            if str(f['reset']) != "None":
                line += '<td>'+'0x{:x}'.format(f["reset"])+'</td>'
            else:
                line += '<td></td>'
            line += '<td>'+f['desc']+'</td>'
            line += '</tr>'

            html_lines.append(line)


%>

<table>
<thead>
  <tr>
    <th>Register Name</th>
    <th>Register Type</th>
    <th>Register Address</th>
    <th>Field Name</th>
    <th>Field Offset</th>
    <th>Reset Value</th>
    <th>Description</th>
  </tr>
</thead>
<tbody>
%for l in html_lines:
  ${l}
%endfor

</tbody>
</table>
