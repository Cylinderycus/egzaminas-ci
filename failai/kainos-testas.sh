#!/bin/bash

FAIL=0

TEST=$(./kaina.sh 0)
if [[ "$TEST" == 0 ]]; then
  echo "✅ Kaina.sh 0 = $TEST"
else
  echo "❌ kaina.sh 0 = $TEST"
fi

TEST=$(./kaina.sh 30)
if [[ "$TEST" == 0 ]]; then
  echo "✅ Kaina.sh 30 = $TEST"
else
  echo "❌ kaina.sh 30 = $TEST"
  FAIL=$((FAIL + 1))
fi

TEST=$(./kaina.sh 31)
if [[ "$TEST" == 2 ]]; then
  echo "✅ Kaina.sh 31 = $TEST"
else
  echo "❌ kaina.sh 31 = $TEST"
  FAIL=$((FAIL + 1))
fi

TEST=$(./kaina.sh 120)
if [[ "$TEST" == 2 ]]; then
  echo "✅ Kaina.sh 120 = $TEST"
else
  echo "❌ kaina.sh 120 = $TEST"
  FAIL=$((FAIL + 1))
fi

TEST=$(./kaina.sh 121)
if [[ "$TEST" == 5 ]]; then
  echo "✅ Kaina.sh 121 = $TEST"
else
  echo "❌ kaina.sh 121 = $TEST"
  FAIL=$((FAIL + 1))
fi

TEST=$(./kaina.sh "")
STDERR=$?
if [[ $STDERR -eq 0 ]]; then
  echo "✅ Empty argument PASS"
else
  echo "❌ Empty argument FAIL"
  FAIL=$((FAIL + 1))
fi

if [[ $FAIL -eq 0 ]]; then
  echo "✅ Tests PASSED"
  exit 0
else
  echo "❌ Tests FAILED"
  exit 1
fi
