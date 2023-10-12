#!/usr/bin/python3

import setuptools

setuptools.setup(
    name='tmake',
    version="0.1alpha",
    description='ASIC build system',
    author='EP-ESE-ME, CERN',
    packages=['tmake'],
    include_package_data=True,
    install_requires=['coloredlogs'],
    entry_points={
        'console_scripts': ['tmake = tmake.tmake:main']
    }
)
