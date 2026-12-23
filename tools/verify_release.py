"""Run with Python 3 from a source release, with Godot and its Windows template installed."""
import configparser
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

root = Path(__file__).resolve().parents[1]
engine = os.environ.get("GODOT", "godot")

def check(cwd, *args):
    print("Checking", *args, flush=True)
    result = subprocess.run(args, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(result.stdout.decode(errors="replace"), flush=True)
    if result.returncode or b"SCRIPT ERROR:" in result.stdout or b"ERROR:" in result.stdout:
        raise SystemExit("Release check failed")

with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    if len(sys.argv) > 1:
        with zipfile.ZipFile(sys.argv[1]) as archive:
            archive.extractall(work)
        src = work / "HopeForAFuture"
    else:
        src = root
    if os.name == "nt":
        check(src, "powershell", "-ExecutionPolicy", "Bypass", "-File", "tools/test.ps1", "-Godot", engine)
    else:
        check(src, "bash", "tools/test.sh")
    dest = work / "windows"
    dest.mkdir()
    check(src, engine, "--headless", "--export-release", "Windows Desktop", str(dest / "Hope.exe"))
    config = configparser.ConfigParser(interpolation=None, strict=False)
    config.read(src / "export_presets.cfg")
    filters = config["preset.0"]["include_filter"].strip('"').split(",")
    paths = {p.relative_to(src).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
             for mask in filters if mask.endswith(".json") for p in src.glob(mask)}
    if not paths or set(paths) != {p.relative_to(src).as_posix() for p in (src / "content").rglob("*.json")}:
        raise SystemExit("Incomplete content filter")
    probe = work / "verify_content.gd"
    probe.write_text("""extends SceneTree
func _initialize():
 var expected:Dictionary=%s
 for key in expected:
  if FileAccess.get_sha256("res://"+key)!=expected[key]:
   print("Missing or altered ",key)
   quit(1)
   return
 print("Verified JSON files ",expected.size())
 quit(0)
""" % json.dumps(paths), encoding="utf8")
    bundle = work / "Windows.zip"
    with zipfile.ZipFile(bundle,"w") as z:
        for name in ("Hope.exe","Hope.pck"):
            z.write(dest / name, name)
    unpack = work / "standalone"
    with zipfile.ZipFile(bundle) as z:
        z.extractall(unpack)
    for script in (probe, src / "tests/ink_check.gd", src / "tests/cards.gd"):
        check(unpack, engine, "--headless", "--resolution", "1920x1080", "--main-pack", "Hope.pck", "--script", str(script))
    print("Verified pack",hashlib.sha256((unpack / "Hope.pck").read_bytes()).hexdigest())
    if len(sys.argv) > 2:
        import shutil
        for name in ("Hope.exe","Hope.pck"):
            shutil.copyfile(unpack / name, Path(sys.argv[2]) / name)
