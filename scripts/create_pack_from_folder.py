#!/usr/bin/env python3

"""resolve symlinks and pack an implementation folder"""

import logging
import argparse
import sys
import os
import subprocess
import time

# pylint: disable=too-many-locals
# pylint: disable=logging-not-lazy
# pylint: disable=too-many-statements
# pylint: disable=bare-except
# pylint: disable=consider-using-f-string
# pylint: disable=unspecified-encoding

try:
    # unfortunately, on the mic cluster we do not have coloredlogs
    import coloredlogs

    coloredlogs.install(fmt="[%(levelname)7s] %(message)s")
except ImportError:
    logging.basicConfig(format="[%(levelname)7s] %(message)s", level=logging.INFO)


def exec_cmd(cmd, cwd=None, env=None):
    """executes cmd"""
    cmd_short = cmd
    if len(cmd_short) > 100:
        cmd_short = cmd_short[:100] + "... (%d)" % (len(cmd) - 100)
    logging.info("Running '%s'", cmd_short)
    process = subprocess.run(
        cmd,
        shell=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        universal_newlines=True,
        cwd=cwd,
        env=env,
        check=False,
    )
    if process.returncode:
        for line in process.stdout.split("\n"):
            logging.error(line)
        logging.error("Exit code: '%d'", process.returncode)
        sys.exit(process.returncode)
    else:
        for line in process.stdout.split("\n"):
            logging.debug(line)


def main():
    """main function"""
    parser = argparse.ArgumentParser(
        description="Pack the digital implementation artifacts."
    )
    parser.add_argument(
        "-v",
        "--verbose",
        dest="verbose",
        action="count",
        default=0,
        help="Increases verbosity for tmake and flow steps.",
    )
    parser.add_argument("directory", help="Directory (Object) to pack", nargs="*")
    args = parser.parse_args()

    if args.verbose:
        try:
            coloredlogs.set_level(logging.DEBUG)
        except:
            logging.getLogger().setLevel(logging.DEBUG)

    if len(args.directory) != 1:
        logging.error("You have to specify a directory!")
        sys.exit(1)

    directory = args.directory[0]

    if not os.path.exists(directory):
        logging.error("Directory '%s' does not exist!", directory)
        sys.exit(1)

    log_fname = os.path.join(directory, "pack.log")
    logging.info("Creating log file '%s'", log_fname)
    with open(log_fname, "w") as log:
        pack_size = 0
        sym_links_size = 0
        file_list = []
        for root, _, filenames in os.walk(directory):
            for filename in filenames:
                full_path = os.path.join(root, filename)
                if os.path.isfile(full_path):
                    file_size = os.path.getsize(full_path)
                    file_size_kb = float(file_size) / 1024
                    pack_size += file_size
                    last_modified = time.ctime(os.path.getmtime(full_path))
                    created = time.ctime(os.path.getctime(full_path))
                    if os.path.islink(full_path):
                        sym_links_size += file_size
                        symlink_dest = os.readlink(full_path)
                        logging.info(
                            "Found symbolic link '%s' -> '%s' (%.1f kB)",
                            full_path,
                            symlink_dest,
                            file_size_kb,
                        )
                        log.write(
                            "%-120s %-30s %-30s %10d\n"
                            % (full_path, last_modified, created, file_size)
                        )
                        log.write("# symlink destination %s\n" % symlink_dest)
                        with open(full_path, "rb") as fin:
                            file_content = fin.read()
                        os.unlink(full_path)
                        with open(full_path, "wb") as fout:
                            fout.write(file_content)
                    else:
                        logging.info(
                            "Found file '%s' (%.1f kB)", full_path, file_size_kb
                        )
                        log.write(
                            "%-120s %-30s %-30s %10d\n"
                            % (full_path, last_modified, created, file_size)
                        )
                    file_list.append(full_path)
    log.close()
    logging.info("")
    logging.info("Files found: %d", len(file_list))
    logging.info("Pack size: %.2f MB", float(pack_size) / (1024**2))
    logging.info(
        "Size of symlinked files: %.2f MB", float(sym_links_size) / (1024**2)
    )
    try:
        soscmd_cmd = "soscmd pack -C " + directory + " " + " ".join(file_list)
        exec_cmd(soscmd_cmd)
    except:
        logging.error("Pack command failed. Please run:")
        logging.error(
            '  soscmd pack -C %s `find %s -type f -printf "%%p "`'
            % (directory, directory)
        )


if __name__ == "__main__":
    main()
