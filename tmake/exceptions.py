"""Exception classes for errors caught during runtime of tmake"""

class TmakeRuntimeError(Exception):
    """Base class that can be used to catch all tmake-generated exceptions."""
    pass

class TmakeInternalError(TmakeRuntimeError):
    """Exception that is raised for internal errors that should not occur during runtime.
    Can be used for sanity / consistency checks of internal data structures.
    """
    pass

class TmakeIncludeError(TmakeRuntimeError):
    """Exception used to signal non-existing targets to include."""
    pass

class TmakeFileError(TmakeRuntimeError):
    """Exception used to signal non-existing files or directories."""
    pass

class TmakeManifestError(TmakeRuntimeError):
    """Exception raised when logical/semantic errors exist in the manifest."""
    pass

class TmakeUserRuntimeError(TmakeRuntimeError):
    """Exception that can be raised from user manifest code for error handling."""
    pass
