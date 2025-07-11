from setuptools import setup
from pip._internal.req import parse_requirements

requirements = parse_requirements('requirements.txt', session=False)
install_requires = [str(req.requirement) for req in requirements]

setup(
    name='chronognosis',
    version='0.1.0',
    author='onnonuro',
    packages=['chronognosis'],
    install_requires=install_requires,
    license='Apache 2.0',
)