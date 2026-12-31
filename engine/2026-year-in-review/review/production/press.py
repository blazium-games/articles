"""Combine the recorded MP4s, article copy, offline previews and stills."""
from html import escape
from pathlib import Path
import re
import shutil
import sys
from zipfile import ZipFile, ZIP_DEFLATED

import markdown


article = Path(__file__).resolve().parents[2]
out = Path(sys.argv[1]).resolve()
images = out/'images'
images.mkdir(exist_ok=True, parents=True)
for f in (article/'social').glob('*.txt'):
    shutil.copyfile(f, out/f.name)
for name in ('cover', 'studio-split', 'starwatch', 'beacon-run', 'results', 'free-harbor'):
    shutil.copyfile(article/'assets'/f'{name}.png', images/f'{name}.png')
for name in ('storm', 'world'):
    shutil.copyfile(article/'review/scenes'/f'{name}.png', images/f'{name}.png')
art = article/'beacon-run/art'
for name in ('blazium.svg', 'LOGO_LICENSE.txt'):
    shutil.copyfile(art/name, images/name)
(out/'type').mkdir(exist_ok=True)
for name in ('Inter.ttf', 'Inter-SemiBold.ttf', 'LICENSE.Inter.txt'):
    shutil.copyfile(art/name, out/'type'/name)


def preview(name, title, body):
    other, label = ('IndieDB', 'IndieDB') if name == 'X-Article' else ('X-Article', 'X')
    template = Path(__file__).with_name('preview.html').read_text('utf-8')
    words = len(re.sub(r'<[^>]+>', '', body).split())
    headline = escape(title).replace("Beacon Run", "Beacon&nbsp;Run")
    doc = (template.replace('__TITLE__', headline).replace('__READ__', str(max(1, round(words/215))))
           .replace('__OTHER__', other).replace('__ALT__', label).replace('__FILE__', name)
           .replace('__BODY__', body))
    assert not re.search(r'__[A-Z]+__', doc)
    (out/f'{name}.html').write_text(doc, 'utf-8')


indie = (out/'IndieDB.txt').read_text('utf-8')
title, summary, body = indie.strip().split('\n\n', 2)
title = title.removeprefix('# ')
html = markdown.markdown(body)
# Keep the publisher's separate headline and summary out of the paste-ready body.
plain = html.replace('src="images/', 'style="max-width:100%;height:auto" src="images/')
(out/'IndieDB-body.html').write_text(
    '<!doctype html>\n<html lang="en"><meta charset="utf-8"><title>'+escape(title)+'</title>\n'
    '<body><article>\n'+plain+'\n</article></body></html>\n', 'utf-8')
html, count = re.subn(r'<p>(<img [^>]+>)</p>\s*<p><em>(.*?)</em></p>',
                      r'<figure>\1<figcaption>\2</figcaption></figure>', html)
assert count == html.count('<img ') == 5
links, rest = html.split('</p>', 1)
links = links.replace('<p>', '<p class="links">').replace(' · ', ' ')
preview('IndieDB', title, markdown.markdown(summary)+'\n'+links+'</p>'+rest)

# X uses plain-text paragraphs and standalone URLs as the source of record.
title, *paragraphs = (out/'X-Article.txt').read_text('utf-8').strip().split('\n\n')
headers = {
    'December 24, 2026', 'Why there were still two editors in December',
    'Eight islands, one very productive windmill', 'Fitting a game inside an article',
    'One last thing to look for',
}
blocks = []
for p in paragraphs:
    tag = 'h2' if p in headers else 'p'
    value = escape(p)
    if p.startswith('https://'):
        value = f'<a href="{value}">{value}</a>'
    blocks.append(f'<{tag}>{value}</{tag}>')
preview('X-Article', title, '\n'.join(blocks))

assert len((out/'X-post.txt').read_text('utf-8').strip()) <= 280
assert len(list(out.glob('*.mp4'))) == 2
with ZipFile(out.with_suffix('.zip'), 'w', compression=ZIP_DEFLATED) as archive:
    for file in sorted(out.rglob('*')):
        if file.is_file():
            archive.write(file, file.relative_to(out.parent))
with ZipFile(out.with_suffix('.zip')) as archive:
    assert archive.testzip() is None
    print('Social package', len(archive.namelist()), 'files', out.with_suffix('.zip').stat().st_size)
