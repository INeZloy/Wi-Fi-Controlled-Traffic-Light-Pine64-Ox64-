#!/bin/sh
echo "Content-type: text/plain"
echo ""

pkill -f "gpiochip0 16=1"

# Отключаем другие цвета
sudo gpioset gpiochip0 23=0
sudo gpioset gpiochip0 26=0

# Включаем красный
sudo gpioset gpiochip0 20=1
echo "RED on"
