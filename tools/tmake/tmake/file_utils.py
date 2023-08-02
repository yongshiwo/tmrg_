import os

from . import exceptions

def absolute_path(path):
    return os.path.abspath(os.path.expandvars(path))

def check_file(path):
    if not os.path.isfile(path):
        raise exceptions.TmakeFileError("File %s does not exist" % path)

def check_files(files):
    for path in files:
        check_file(path)

def check_dir(path):
    if not os.path.isdir(path):
        raise exceptions.TmakeFileError("Directory %s does not exist" % path)

def check_dir_or_file(path):
    if not (os.path.isdir(path) or os.path.isfile(path)):
        raise exceptions.TmakeFileError("Directory or file %s does not exist" % path)

def files_from_folder(path):
    check_dir(path)
    file_list = []
    for root, directories, filenames in os.walk(path):
        for filename in filenames:
            file_list.append(os.path.join(root, filename))
    return file_list
