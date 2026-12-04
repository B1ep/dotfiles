#!/bin/bash
# Custom clock script for uppercase date formatting
date "+%a %d %b   %H:%M" | tr '[:lower:]' '[:upper:]'
