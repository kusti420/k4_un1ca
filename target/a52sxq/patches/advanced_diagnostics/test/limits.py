"""Time limit for every java and javac a test starts: a harness that loops fails instead of running on."""
import subprocess

SECONDS = 120


def run(*args, **kwargs):
    kwargs.setdefault('timeout', SECONDS)
    return subprocess.run(*args, **kwargs)


def check_output(*args, **kwargs):
    kwargs.setdefault('timeout', SECONDS)
    return subprocess.check_output(*args, **kwargs)
