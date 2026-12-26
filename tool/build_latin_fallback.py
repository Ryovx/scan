import argparse
import pathlib
import subprocess
import tempfile

OUTPUT = pathlib.Path(__file__).resolve().parent.parent / 'assets' / 'fonts'
WEIGHTS = ['Regular', 'Medium', 'SemiBold']
RANGES = [(0x0020, 0x007F), (0x00A0, 0x00FF), (0x0100, 0x017F), (0x2010, 0x2019), (0x20AC, 0x20AC)]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--source', required=True, help='directory holding IBMPlexSans-<Weight>.ttf')
    arguments = parser.parse_args()
    source = pathlib.Path(arguments.source)

    characters = ''.join(chr(code) for low, high in RANGES for code in range(low, high + 1))
    with tempfile.NamedTemporaryFile('w', encoding='utf-8', suffix='.txt', delete=False) as handle:
        handle.write(characters)
        text_file = handle.name

    for weight in WEIGHTS:
        target = OUTPUT / f'IBMPlexSansLatin-{weight}.ttf'
        subprocess.run(
            [
                'pyftsubset',
                str(source / f'IBMPlexSans-{weight}.ttf'),
                f'--text-file={text_file}',
                f'--output-file={target}',
                '--layout-features=*',
                '--notdef-glyph',
                '--notdef-outline',
                '--recommended-glyphs',
            ],
            check=True,
        )
        print(f'{weight}: {target.name} ({target.stat().st_size} bytes)')


if __name__ == '__main__':
    main()
