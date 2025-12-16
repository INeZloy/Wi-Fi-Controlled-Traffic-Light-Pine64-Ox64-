#!/bin/sh
echo "Content-type: text/plain"
echo ""

# Отключаем другие цвета
sudo gpioset gpiochip0 26=0
sudo gpioset gpiochip0 20=0

# Включаем жёлтый
sudo gpioset gpiochip0 23=1
echo "YELLOW on"
