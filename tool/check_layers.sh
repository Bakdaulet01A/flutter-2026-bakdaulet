#!/usr/bin/env bash

echo "Checking package:http imports..."
grep -rl "package:http" lib/ | grep -v -e "core/api" -e "_repository.dart"

echo "Checking flutter/material imports..."
grep -rl "package:flutter/material" lib/ | grep -e "_model.dart" -e "_repository.dart" -e "core/api"