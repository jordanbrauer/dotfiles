"""Syntax-only channel checks and a mocked mount listing; no live actions run."""
import os
from pathlib import Path
import subprocess
import tempfile
import tomllib
import unittest


TV = Path(__file__).resolve().parents[1] / "config/.config/television"


def commands(value):
    if isinstance(value, dict):
        for key, item in value.items():
            if key == "command":
                yield from item if isinstance(item, list) else [item]
            else:
                yield from commands(item)


class TelevisionTests(unittest.TestCase):
    def test_channel_shell_syntax(self):
        config = tomllib.loads((TV / "config.toml").read_text())
        self.assertEqual(config["shell"], "bash")
        for path in sorted((TV / "cable").glob("*.toml")):
            channel = tomllib.loads(path.read_text())
            self.assertEqual(channel["metadata"].get("shell", config["shell"]), "bash")
            for command in commands(channel):
                with self.subTest(channel=path.name, command=command):
                    result = subprocess.run(["bash", "-n", "-c", command], capture_output=True, text=True)
                    self.assertEqual(result.returncode, 0, result.stderr)

    def test_mount_paths_with_spaces(self):
        channel = tomllib.loads((TV / "cable/mounts.toml").read_text())
        self.assertNotIn("display", channel["source"])
        headers = [
            "Filesystem 512-blocks Used Available Capacity Mounted on",
            "Filesystem 1024-blocks Used Available Capacity Mounted on",
        ]
        for header in headers:
            with self.subTest(header=header), tempfile.TemporaryDirectory() as tmp:
                df = Path(tmp) / "df"
                df.write_text(
                    "#!/bin/sh\n"
                    '[ "$#" -eq 1 ] && [ "$1" = "-P" ] || exit 1\n'
                    "/bin/cat <<'DF_FIXTURE'\n"
                    f"{header}\n"
                    "/dev/disk1 1000 100 900 10% /\n"
                    "/dev/disk2 2000 1000 1000 50% /Volumes/External Drive\n"
                    "/dev/disk3 2000 1000 1000 50% /Volumes/Two  Spaces\n"
                    "map auto_home 0 0 0 100% /System/Volumes/Data/home\n"
                    "/dev/disk4 1000 1010 -10 101% /Volumes/100% Full\n"
                    "DF_FIXTURE\n"
                )
                df.chmod(0o755)
                env = {**os.environ, "PATH": tmp + os.pathsep + os.environ["PATH"]}
                result = subprocess.run(
                    ["bash", "-c", channel["source"]["command"]],
                    env=env, capture_output=True, text=True, check=True,
                )
                self.assertEqual(result.stdout.splitlines(), [
                    "/", "/Volumes/External Drive", "/Volumes/Two  Spaces",
                    "/System/Volumes/Data/home", "/Volumes/100% Full",
                ])


if __name__ == "__main__":
    unittest.main()
