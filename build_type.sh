#!/bin/env bash
#=$1 -- release, debug, coverage
BUILD_TYPE=${BUILD_TYPE}
# ID сборки и путь записи отчёта
RUN_ID=$(date +"%Y%m%d_%H%M%S")
REPORT_PATH="history/build_report_${RUN_ID}.txt"
#номер ревизии
REVISION=local_${RUN_ID}

run_cmd(){ 
    eval $1
    }

case "$BUILD_TYPE" in
    "release")
        run_cmd "script/release.sh";;
    "debug")
        run_cmd "script/debug.sh";;
    "coverage")
        run_cmd "script/coverage.sh";;
    *)
        echo "Unknown build type"
        exit 1;;
esac

# Проверяем значение покрытия, если тип сборки - coverage
COVERAGE_VALUE="-"
if [ "$BUILD_TYPE" == "coverage" ]; then
    COVERAGE_VALUE=$(python3 script/coverage_check.py)
fi

# запись отчёта в файл
{
    echo "Run ID: $RUN_ID"
    echo "Revision: $REVISION"
    echo "Build type: $BUILD_TYPE"
    echo "Coverage: $COVERAGE_VALUE"
} > "$REPORT_PATH"

echo ">>> Build report saved to $REPORT_PATH"