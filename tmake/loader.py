import os
import os.path
import logging

def reset_context():
    global loaded
    loaded = []

def load(path):
    """Load a manifest file.

    Loads a file called "manifest" from the provided path. Relative paths will
    be treated as relative to the current manifest path, and will be converted
    into absolute paths.
    """
    global loaded

    manifest_path = os.path.abspath(os.path.join(path, "manifest"))

    # skip manifests that were already loaded
    if manifest_path in loaded:
        return
    loaded.append(manifest_path)

    if not os.path.exists(manifest_path):
        logging.error("Could not open file: %s", manifest_path)
        return

    oldpath = os.getcwd()
    os.chdir(path)

    with open(manifest_path) as f:
        manifest = f.read()

    symbols = {'__file__': manifest_path}
    exec(compile(manifest, manifest_path, "exec"), symbols)

    os.chdir(oldpath)
