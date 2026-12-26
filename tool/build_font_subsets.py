import argparse
import json
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
LOCALISATIONS = ROOT / 'lib' / 'l10n'
LEGAL = ROOT / 'lib' / 'features' / 'legal' / 'eula_text.dart'
OUTPUT = ROOT / 'assets' / 'fonts'

EXTRA = ''.join(chr(code) for code in range(0x20, 0x7F))
EXTRA += '،؛؟ـ«»…—“”‘’°±×÷€£¥'
EXTRA += '上午下午年月日时分秒、。「」・ー！？（）'

LANGUAGES = {
    'ja': {'arb': 'app_ja.arb', 'font': 'NotoSansJP-Subset.ttf'},
    'zh': {'arb': 'app_zh.arb', 'font': 'NotoSansSC-Subset.ttf'},
}


def arb_characters(path):
    document = json.loads(path.read_text(encoding='utf-8'))
    text = ''.join(value for key, value in document.items() if not key.startswith('@') and isinstance(value, str))
    return set(text)


def legal_characters(language):
    source = LEGAL.read_text(encoding='utf-8')
    start = source.index(f"'{language}': [")
    end = source.index("  ],\n", start)
    return set(source[start:end])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--ja-source', required=True)
    parser.add_argument('--sc-source', required=True)
    arguments = parser.parse_args()
    sources = {'ja': arguments.ja_source, 'zh': arguments.sc_source}

    for language, config in LANGUAGES.items():
        characters = arb_characters(LOCALISATIONS / config['arb']) | legal_characters(language) | set(EXTRA)
        characters = {character for character in characters if character.isprintable()}
        with tempfile.NamedTemporaryFile('w', encoding='utf-8', suffix='.txt', delete=False) as handle:
            handle.write(''.join(sorted(characters)))
            text_file = handle.name
        source = sources[language]
        target = OUTPUT / config['font']
        subprocess.run(
            [
                'pyftsubset',
                source,
                f'--text-file={text_file}',
                f'--output-file={target}',
                '--layout-features=*',
                '--glyph-names',
                '--symbol-cmap',
                '--legacy-cmap',
                '--notdef-glyph',
                '--notdef-outline',
                '--recommended-glyphs',
                '--name-IDs=*',
                '--name-legacy',
                '--name-languages=*',
            ],
            check=True,
        )
        print(f'{language}: {len(characters)} characters -> {target.name} ({target.stat().st_size} bytes)')


if __name__ == '__main__':
    main()
