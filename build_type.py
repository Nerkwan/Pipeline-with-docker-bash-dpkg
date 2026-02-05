import os
import subprocess
from datetime import datetime

build_type = os.getenv("BUILD_TYPE")
revision = subprocess.check_output(["git", "rev-parse", "--short", "HEAD"]).decode().strip()

run_id = datetime.now().strftime("%Y%m%d_%H%M%S")
report_path = f"history/build_report_{run_id}.txt"

def run(cmd):
    subprocess.check_call(cmd, shell=True)

if build_type == "release":
    run("script/release.sh")
elif build_type == "debug":
    run("script/debug.sh")
elif build_type == "coverage":
    run("script/coverage.sh")
else:
    raise Exception("Unknown build type")

coverage_value = "-"
if build_type == "coverage":
    coverage_value = subprocess.check_output(["python3", "script/coverage_check.py"]).decode().strip()

with open(report_path, "w") as f:
    f.write(f"Run ID: {run_id}\n")
    f.write(f"Revision: {revision}\n")
    f.write(f"Build type: {build_type}\n")
    f.write(f"Coverage: {coverage_value}\n")

print(f">>> Build report saved to {report_path}")