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
#выбор типа сборки в зависимости от переданного параметра при запуске ./build.sh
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
echo "123"
# проверка значения покрытия, если тип сборки - coverage
COVERAGE_VALUE="-"
if [ "$BUILD_TYPE" == "coverage" ]; then
    COVERAGE_VALUE=$(python3 script/coverage_compare.py)
fi

# запись отчёта в файл в history/
{
    echo "Run ID: $RUN_ID"
    echo "Revision: $REVISION"
    echo "Build type: $BUILD_TYPE"
    echo "Coverage: $COVERAGE_VALUE"
} > "$REPORT_PATH"

echo ">>> Build report saved to $REPORT_PATH"