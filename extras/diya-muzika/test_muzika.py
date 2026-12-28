#!/usr/bin/python3
"""Offline tests. No physical drives or desktop services required."""
import json
from pathlib import Path
import runpy
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

app = runpy.run_path(str(Path(__file__).resolve().with_name("diya-muzika")))
g = app["devices"].__globals__


def row(dev="/dev/sdb1", uid="1", fs="ext4", kind="part", **props):
    return dict(path=dev, uuid=uid, fstype=fs, type=kind, size=10**12, **props)


class MusicTest(unittest.TestCase):
    def test_candidates(self):
        for typ, name in (("disk", "sdb"), ("part", "sdb1"), ("part", "nvme0n1p2"),
                          ("part", "mmcblk0p3"), ("part", "vdb1"), ("crypt", "dm-0"),
                          ("lvm", "dm-1"), ("raid1", "md0"), ("rom", "sr0")):
            for fs in sorted(g["FS"]):
                with self.subTest(device=name, fs=fs):
                    self.assertEqual(len(app["parts"]([row("/dev/"+name, fs=fs, kind=typ)])), 1)
        for x in [row(fs=f) for f in ("swap", "crypto_LUKS", "linux_raid_member", "LVM2_member",
                                      "BitLocker", "apfs", "nfs", "cifs", None)] + [
                row(uid=None), row(kind="loop"), row(label="ESP"), row(partlabel="Recovery"),
                row(parttype="C12A7328-F81F-11D2-BA4B-00A0C93EC93B"), row(parttype="0xef"),
                row(mountpoints=["/boot/efi"]), row(mountpoints=["/"]), row(mountpoints=["/home"]),
                row(mountpoints=["/live/boot-dev"]), row(mountpoints=["/dev/shm", "/usr"])]:
            with self.subTest(x=x):
                self.assertFalse(app["parts"]([x]))

    def test_same_uuid(self):
        fake = [row(), row("/dev/sdc1"), row("/dev/sda1", "2"), row("/dev/sda1", "2")]
        with patch.dict(g, command=lambda *args: json.dumps(dict(blockdevices=fake))):
            self.assertEqual(list(app["devices"]()), ["2"])

    def test_session(self):
        fake = {"a": {"mounts": []}, "b": {"mounts": []}, "c": {"mounts": []}}
        events = []

        def mount(uid, automatic):
            events.append((uid, automatic))
            if uid == "b":
                raise RuntimeError("denied")
        attempts = {}
        with patch.dict(g, read=lambda: [{"uuid": "a"}, {"uuid": "b"}, {"uuid": "absent"}],
                        devices=lambda: fake, mount_one=mount, update=lambda: None):
            app["reconcile"](attempts)
            app["reconcile"](attempts)
            self.assertCountEqual(events, [("a", True), ("b", True)])
            fake["a"]["mounts"] = ["/mnt/USB"]
            app["reconcile"](attempts)
            fake["a"]["mounts"] = []
            app["reconcile"](attempts)
            self.assertEqual(len(events), 2)
            del fake["a"]
            app["reconcile"](attempts)
            fake["a"] = {"mounts": []}
            app["reconcile"](attempts)
            self.assertEqual(events[2:], [("a", True)])

    def test_mount_options(self):
        commands = []
        with patch.dict(g, devices=lambda: {"a": {"mounts": [], "dev": "/dev/sdz1"}},
                        command=lambda args, timeout: commands.append(args)):
            app["mount_one"]("b", True)
            app["mount_one"]("a", True)
            app["mount_one"]("a", False)
            self.assertEqual(len(commands), 2)
            self.assertEqual(commands[0], commands[1] + ["--no-user-interaction"])
            self.assertEqual(commands[1][-3:], ["/dev/sdz1", "--options", "ro"])

    def test_paths(self):
        with TemporaryDirectory() as tmp:
            home = Path(tmp).resolve()
            state = home/"state"
            lib = home/"links"
            src = home/"A & B [1]"/"Плоче '24"
            src.mkdir(parents=True)
            (src/"keep").write_text("music")
            with patch.dict(g, HOME=home, STATE=state, LIB=lib, CONF=state/"folders.json",
                            devices=lambda: {}, mountpoints=lambda: {Path("/"): ("/", "ext4", "/dev/root")}):
                lib.mkdir()
                (lib/"user").touch()
                with self.assertRaises(ValueError):
                    app["add"](src)
                (lib/"user").unlink()
                app["add"](src)
                with self.assertRaises(ValueError):
                    app["add"](src)
                name = app["read"]()[0]["name"]
                self.assertEqual((lib/name).resolve(), src)
                (lib/name).unlink()
                (lib/name).symlink_to(home/"someone-else")
                self.assertFalse(app["update"]()[0][1])
                app["forget"](name)
                self.assertTrue((lib/name).is_symlink())
                self.assertEqual((src/"keep").read_text(), "music")
                (state/"folders.json").write_text('{"bad":1}')
                with self.assertRaises(ValueError):
                    app["update"]()


if __name__ == "__main__":
    unittest.main()
