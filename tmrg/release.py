#!/usr/bin/env python3
import logging
import os

from toolset import tmrg_version  # pylint: disable=import-error


def replace_str_in_file(fname, from_str, to_str):
    f = open(fname, "r")
    logging.info("%s %s->%s", fname, from_str, to_str)
    body = ""
    for l in f.readlines():
        nl = l.replace(from_str, to_str)
        body += nl
    f.close()

    f = open(fname, "w")
    f.write(body)
    f.close()


def main():
    version = tmrg_version()
    logging.basicConfig(format="[%(levelname)-7s] %(message)s", level=logging.INFO)
    logging.info("Version : %s", version)
    fname = "tmrg.tgz"  # %version

    logging.info("Replace")
    # replace_str_in_file("../tags/%s/doc/source/conf.py"%tag,"[trunk]","[%s]"%tag)
    replace_str_in_file("./tmrg/toolset.py", 'tmrg_version.str=""', f'tmrg_version.str="{version}"')

    logging.info("make html")
    os.system("cd doc ; make html")
    logging.info("make pdf")
    os.system("cd doc ; make latexpdf")
    logging.info("copy html")
    os.system("mv doc/build/html doc/")
    os.system("mkdir doc/pdf")
    os.system("mv doc/build/latex/tmrg.pdf doc/pdf")
    logging.info("tar")
    cmd = """cd .. ; tar --exclude='activity.py' --exclude='fastLefParser.py' --exclude='top.py' --exclude='*.pyc' --exclude='*~' \
          --exclude='reportPrints.py' --exclude='sdf.py' --exclude='spliter.py' --exclude="rc" \
          --exclude="examples/doc"  --exclude="examples/*.py" --exclude="examples/*.cnf" \
          -cvzf  %s tmrg/doc/html tmrg/doc/pdf tmrg/tmrg tmrg/bin tmrg/examples  tmrg/README.md tmrg/LICENSE.md && mv %s tmrg""" % (
        fname,
        fname,
    )
    os.system(cmd)
    logging.info("File %s", fname)
    logging.info("File size :%.1f kB", float(os.path.getsize(fname)) / 1024)
    return


if __name__ == "__main__":
    main()
