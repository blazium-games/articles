"""Build the offline 2026 review. See BUILD.txt for export names and arguments."""
import argparse
import base64
import gzip
import json
from pathlib import Path
import re
import shutil
import subprocess
from zipfile import ZipFile, ZIP_DEFLATED

import markdown

HERE = Path(__file__).resolve().parent
ARTICLE = HERE.parent
PROJECT = ARTICLE / 'beacon-run'
MD = ARTICLE / '2026-year-in-review.md'
VERSION = 'v0.9.198'
SECTIONS = [
    ('islands', 'Beacon Run', 'The year-end project'),
    ('work', 'Building on 4.3', 'January to August'),
    ('transition', 'Move to 4.8', 'September and October'),
    ('players', 'Players', 'Multiplayer and publishing'),
    ('ai', 'Local AI', 'December'),
    ('defork', 'Deforking', 'December 24, 2026'),
    ('branches', 'Releases', 'At year-end'),
]
ALBUM = """<section class="wide album" aria-label="Screenshots of the eight islands">
<div class="controls"><span class="cap">Island gallery</span><div>
<button id="back" aria-label="Previous island">←</button><button id="ahead" aria-label="Next island">→</button>
<button id="show">▷ Slideshow</button></div></div>
<button class="slide" aria-label="Enlarge the current screenshot"><img src="assets/pilot-village.png" alt="Pilot Village"></button>
<div class="thumbs"></div><p id="description" aria-live="polite"></p>
</section>"""


def pack(target, files):
    with ZipFile(target, 'w', compression=ZIP_DEFLATED, compresslevel=5) as archive:
        for source, name in files:
            archive.write(source, str(name).replace('\\', '/'))
    return f'{target.stat().st_size / 1_000_000:.1f}'


def player(web, target):
    # The article can run from a file URL without a local web server.
    payload = {f.name: base64.b64encode(gzip.compress(f.read_bytes(), compresslevel=6, mtime=0)).decode()
               for f in (web/'index.wasm', web/'index.pck')}
    starter = (web/'index.engine.starter.js').read_text('utf-8')
    config = re.search(r'const GODOT_CONFIG = (.+);', starter).group(1)
    loader = (web/'index.js').read_text('utf-8')
    # PWA registration is unavailable under file://. This project is silent.
    loader = loader.replace('if("serviceWorker"in navigator){try{const cb=',
                            'if(location.protocol!=="file:"&&"serviceWorker"in navigator){try{const cb=')
    html = (HERE/'player.html').read_text('utf-8')
    html = html.replace('__CONFIG__', config).replace('__ENGINE__', loader.replace('</script>', r'<\/script>'))
    target.write_text(html.replace('__RESOURCES__', json.dumps(payload)), 'utf-8')


def figure(match):
    img, description = match.groups()
    if 'pilot-village.png' in img:
        return ALBUM
    start = '<div class="shots">' if 'assets/autowork.png' in img else ''
    end = '</div>' if 'assets/results.png' in img else ''
    return (f'{start}<figure><button class="zoom" aria-label="Enlarge screenshot">{img}</button>'
            f'<figcaption>{description}</figcaption></figure>{end}')


def render(out, sizes):
    raw = MD.read_text('utf-8').split('\n---\n', 1)[1]
    # The local edition supplies the player and both ZIPs without a network request.
    raw, links = re.subn(r'^\[Play Beacon Run[^\]]*\]\(https://blazium\.app/beacon-run/.*$', '[Play or download Beacon Run](#downloads)', raw, flags=re.M)
    assert links == 1, "Expected one player and download paragraph"
    body = markdown.markdown(raw)
    if re.search(r'\]\[[^\]]+\]',body):
        raise ValueError('Unresolved Markdown reference')
    body = re.sub('<h1>.*?</h1>', '', body)
    body = re.sub(r'<p>(<img [^>]+>)</p>\s*<p><em>(.*?)</em></p>', figure, body)
    assert body.count('<figure>') == 6 and ALBUM in body
    assert body.count('class="shots"') == 1 and '</figure></div>' in body
    sections = iter(SECTIONS)
    def heading(match):
        key, _, label = next(sections)
        return f'<h2 id="{key}"><span class="cap">{label}</span>{match[1]}</h2>'
    body = re.sub(r'<h2>(.+?)</h2>', heading, body)
    assert next(sections, None) is None
    nav = ''.join(f'<a href="#{key}">{text}</a>' for key,text,_ in SECTIONS)
    nav += '<a href="#downloads">Downloads</a>'
    doc = (HERE/'template.html').read_text('utf-8').replace('__NAV__',nav).replace('__BODY__',body)
    words = len(re.sub(r'<[^>]+>', '', body).split())
    doc = doc.replace('__READ__', str(max(1, round(words / 215))))
    for key, value in sizes.items():
        doc = doc.replace('__'+key+'__',value)
    assert not re.search(r'__[A-Z]+__',doc)
    for name in re.findall(r'(?:src|href)="(?!https?://|#)([^"]+)"',doc):
        assert (out/name).exists(), name
    (out/'index.html').write_text(doc,'utf-8')


def main():
    cli = argparse.ArgumentParser()
    cli.add_argument('exports',type=Path)
    cli.add_argument('engine',type=Path)
    cli.add_argument('output',type=Path)
    cli.add_argument('--refresh', action='store_true', help='Update the article and archives using the existing game exports')
    args = cli.parse_args()
    out = args.output.resolve()
    assets = out/'assets'
    notices = out/'licenses'
    assets.mkdir(exist_ok=True,parents=True)
    notices.mkdir(exist_ok=True)
    for f in [*(ARTICLE/'assets').glob('*.png'),*(HERE/'scenes').glob('*.png'),
              *(PROJECT/'art').glob('*.ttf'),PROJECT/'art/blazium.svg',HERE/'review.css',HERE/'review.js']:
        shutil.copyfile(f,assets/f.name)
    windows = out/'Beacon-Run-Windows.zip'
    source = out/'Beacon-Run-source.zip'
    if not args.refresh:
        for name in ['LICENSE.txt','COPYRIGHT.txt']:
            data = subprocess.check_output(['git','-C',str(args.engine),'show',VERSION+':'+name])
            (notices/name).write_bytes(data)
        for f in (PROJECT/'art').glob('*.txt'):
            shutil.copyfile(f,notices/f.name)
        (notices/'NOTICE.txt').write_text(
            'Beacon Run and the 2026 Year in Review\n\nBlazium Engine 0.9.198, built on Godot.\n'
            'LICENSE.txt contains the engine license. COPYRIGHT.txt lists third-party notices.\n'
            'The Blazium logo is covered by LOGO_LICENSE.txt. Inter is covered by LICENSE.Inter.txt.\n'
            'Engine source and release: https://github.com/blazium-games/blazium/releases/tag/v0.9.198\n','utf-8')
        pack(windows, [(args.exports/'windows/Beacon Run.exe','Beacon Run.exe'),(PROJECT/'README.txt','README.txt')]
             + [(f,f.relative_to(out)) for f in notices.glob('*.txt')])
        clean = [(f,Path('beacon-run')/f.relative_to(PROJECT)) for f in PROJECT.rglob('*')
                 if f.is_file() and not any(part.startswith('.') and part!='.gitignore' for part in f.relative_to(PROJECT).parts)
                 and f.suffix not in ('.log','.tmp') and f.name!='export_credentials.cfg']
        pack(source,clean)
        player(args.exports/'web',out/'play.html')
    article = out/'Blazium-2026-article.zip'
    pack(article, [(MD,MD.name)]+[(f,f.relative_to(ARTICLE)) for f in (ARTICLE/'assets').glob('*.png')])
    render(out,{key:f'{p.stat().st_size / 1_000_000:.1f}' for key,p in [('WIN',windows),('SRC',source),('MD',article)]})
    (out/'START HERE.txt').write_text(
        'Blazium Engine 2026 Year in Review\n\nExtract this entire archive, then open index.html in a recent browser.\n'
        'Choose Play Beacon Run or Autoplay for the 72-second tour. The game needs WebGL 2.\n'
        'The slideshow works without WebGL. For Windows x64, extract Beacon-Run-Windows.zip.\n'
        'See Beacon-Run-source.zip for the project and controls, or Blazium-2026-article.zip for the Markdown.\n'
        'The article, game and gallery work offline. External source links require internet access.\n','utf-8')
    files = [(p,p.relative_to(out.parent)) for p in out.rglob('*') if p.is_file()]
    print('Archive size in MB',pack(out.with_suffix('.zip'), files))
    print(out/'index.html')


if __name__ == '__main__':
    main()
