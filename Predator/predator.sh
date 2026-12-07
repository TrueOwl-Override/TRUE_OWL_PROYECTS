#!/usr/bin/env bash

#---------#
# Colours #
#---------#

whiteColour="\e[38;2;255;255;255m"
redColour="\e[38;2;255;0;0m"
greenColour="\e[38;2;70;255;70m"
pinkColour="\e[38;2;255;0;130m"
purpleColour="\e[38;2;130;0;255m"
blueColour="\e[38;2;0;150;255m"
lighterblueColour="\e[38;2;0;200;255m"
orangeColour="\e[38;2;250;130;0m"
yellowColour="\e[38;2;255;255;0m"
endColour="\e[0m"

#--------#
# CTRL_C #
#--------#

ctrl_c(){ 
  echo -e "\n${redColour}╭─────────╮${endColour}"
  echo -e "${redColour}│ EXITING │${endColour}" 
  echo -e "${redColour}╰─────────╯${endColour}\n\n"
  tput cnorm
  exit 1
}
trap ctrl_c SIGINT

#------------------#
# Global Variables #
#------------------#

target="scanme.nmap.org"
module="all"
verbose=false

#-----------------#
# All Time Banner #
#-----------------#

allTimeBanner(){
  echo -e "\n${yellowColour}╭────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│     PREDATOR_I     │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}╰────────────────────╯${endColour}"
  sleep 0.05
  echo -e "${whiteColour}╔════════════════════╗"
  sleep 0.05
  echo -e "║  ⠀⠀⠀⠀⢀⣀⣤⣤⣤⣤⣄⡀⠀⠀⠀   ║"
  sleep 0.05
  echo -e "║  ⠀⢀⣤⣾⣿⣾⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀  ║"
  sleep 0.05
  echo -e "║  ⢠⣾⣿⢛⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀  ║"
  sleep 0.05
  echo -e "║  ⣾⣯⣷⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧  ║"
  sleep 0.05
  echo -e "║  ⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿  ║"
  sleep 0.05
  echo -e "║  ⣿⡿⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠻⢿⡵  ║"
  sleep 0.05
  echo -e "║  ⢸⡇⠀⠀⠉⠛⠛⣿⣿⠛⠛⠉⠀⠀⣿⡇  ║"
  sleep 0.05
  echo -e "║  ⢸⣿⣀⠀⢀⣠⣴⡇⠹⣦⣄⡀⠀⣠⣿⡇  ║"
  sleep 0.05
  echo -e "║  ⠈⠻⠿⠿⣟⣿⣿⣦⣤⣼⣿⣿⠿⠿⠟⠀  ║"
  sleep 0.05
  echo -e "║  ⠀⠀⠀⠀⠸⡿⣿⣿⢿⡿⢿⠇⠀⠀⠀⠀  ║"
  sleep 0.05
  echo -e "║  ⠀⠀⠀⠀⠀⠀⠈⠁⠈⠁⠀⠀⠀⠀⠀⠀  ║"
  sleep 0.05
  echo -e "╚════════════════════╝${endColour}"
}

#------------------------#
# Message and Help Panel #
#------------------------#

helpPanel(){
  echo -e "${yellowColour}┌──────────────┐${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│  Help Panel  │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}├──────────────┴─────────────────────────────────────────┐${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${blueColour}[ -h or --help ]${endColour} ${whiteColour}Helps you get the help panel${endColour} ${yellowColour}         │${endColour}"
  echo -e "${yellowColour}│${endColour} ${lighterblueColour}[ -t or --target ]${endColour} ${whiteColour}Helps you select a target${endColour} ${yellowColour}          │${endColour}"
  echo -e "${yellowColour}│${endColour} ${blueColour}[ -m or --module ]${endColour} ${whiteColour}Helps you select a module${endColour} ${yellowColour}          │${endColour}"
  echo -e "${yellowColour}│${endColour} ${blueColour}[ -v or --verbose ]${endColour} ${whiteColour}Helps you change verbose to true${endColour} ${yellowColour}  │${endColour}"
  echo -e "${yellowColour}│${endColour} ${lighterblueColour}[ -lsm or --list-modules ]${endColour} ${whiteColour}Helps you list all modules${endColour} ${yellowColour} │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}└────────────────────────────────────────────────────────┘${endColour}"
  sleep 0.05

  echo -e "${yellowColour}┌─────────┐${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│  USAGE  │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}├─────────┴─────────────────────────────────────────────────┐${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│ ${whiteColour}USAGE: ./predator.sh --target www.google.com --module all${endColour} ${yellowColour}│${endColour}"
  sleep 0.05
  echo -e "${yellowColour}└───────────────────────────────────────────────────────────┘\n${endColour}"
  exit 0
}

#------------------#
# List All Modules #
#------------------#

listAllModules(){
  allTimeBanner
  echo -e "${yellowColour}┌───────────────┐${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│  ALL MODULES  │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}├───────────────┤${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${blueColour}>${endColour} ports ${yellowColour}      │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${lighterblueColour}>${endColour} ip ${yellowColour}         │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${blueColour}>${endColour} web_status ${yellowColour} │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${lighterblueColour}>${endColour} fuzz ${yellowColour}       │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${blueColour}>${endColour} all ${yellowColour}        │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}└───────────────┘\n${endColour}"
  exit 0

}

#-----------------------#
# Web TARGET Validation #
#-----------------------#

webTargetValidation(){
  target="$1"
  if ping -c1 -W1 $target &>/dev/null; then
    :
  else
    allTimeBanner
    echo -e "${redColour}╭────────────────────────────────╮${endColour}"
    sleep 0.05
    echo -e "${redColour}│ Specified Target Doesn't Exist │${endColour}"
    sleep 0.05
    echo -e "${redColour}╰────────────────────────────────╯${endColour}\n"
    exit 1
  fi
}

#-------------------#
# Regex TARGET Validation #
#-------------------#

regexTargetValidation(){
  target="${1:-scanme.nmap.org}"
  targetRegex='^.*\.[A-Za-z]+\..*$'
  if [[ "$target" =~ $targetRegex ]]; then
    webTargetValidation "$target"
  else
    allTimeBanner
    echo -e "${redColour}╭──────────────────────╮${endColour}"
    sleep 0.05
    echo -e "${redColour}│ Invalid Target REGEX │${endColour}"
    sleep 0.05
    echo -e "${redColour}╰──────────────────────╯${endColour}"
    sleep 0.05
    echo -e "${yellowColour}┌──────────────────┐${endColour}"
    sleep 0.05
    echo -e "${yellowColour}│${endColour}  ${whiteColour}Target Example${endColour}  ${yellowColour}│${endColour}"
    sleep 0.05
    echo -e "${yellowColour}├──────────────────┤${endColour}"
    sleep 0.05
    echo -e "${yellowColour}│${endColour} ${whiteColour}www.google.com${endColour} ${yellowColour}  │${endColour}"
    sleep 0.05
    echo -e "${yellowColour}└──────────────────┘\n${endColour}"
    exit 1
  fi
}

#---------------------------#
# If there are no arguments #
#---------------------------#

[[ $# -lt 1 ]] && allTimeBanner && { 
  echo -e "${redColour}╭─────────────────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${redColour}│ This Script Requires Arguments  │${endColour}"
  sleep 0.05
  echo -e "${redColour}╰─────────────────────────────────╯${endColour}"
  sleep 0.05;
}  && helpPanel

#------------------------------------#
# WHILE Arguments Are More Than None #
#------------------------------------#

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help) allTimeBanner && helpPanel;shift;;
    -lsm|--list-modules) listAllModules; shift;;
    -t|--target) regexTargetValidation "$2"; shift;;
    -m|--module)
        case "$2" in
          ports|ip|web_status|fuzz|all) module="$2";;
          *) 
              allTimeBanner
              echo -e "${redColour}╭────────────────╮${endColour}"
              sleep 0.05
              echo -e "${redColour}│ Invalid Module │${endColour}"
              sleep 0.05
              echo -e "${redColour}╰────────────────╯${endColour}\n"
              exit 1
            ;;
        esac
        shift
      ;;
    -v|--verbose) verbose=true; shift;;
    *)
        allTimeBanner
        echo -e "${redColour}╭───────────────────────────────────────╮${endColour}"
        sleep 0.05
        echo -e "${redColour}│ You Got One Or More Invalid Arguments │${endColour}"
        sleep 0.05
        echo -e "${redColour}╰───────────────────────────────────────╯${endColour}\n"
        exit 1
      ;;
  esac
  shift
done

#-----------------------------#
# Target Verification Message #
#-----------------------------#

verificatedMessage(){
  if [[ $# -eq 0 ]]; then
    allTimeBanner
    echo -e "${pinkColour}┌┐${endColour}"
    sleep 0.05
    echo -e "${pinkColour}││${endColour} ${yellowColour}Target:${endColour} ${whiteColour}$target${endColour}" 
    sleep 0.05
    echo -e "${pinkColour}││${endColour} ${yellowColour}Module:${endColour} ${whiteColour}$module${endColour}" 
    sleep 0.05
    echo -e "${pinkColour}││${endColour} ${yellowColour}Verbose:${endColour} ${whiteColour}$verbose${endColour}" 
    sleep 0.05
    echo -e "${pinkColour}└┘${endColour}"
  fi
}

#-------------------#
# Destroyer Message #
#-------------------#

destroyerMessage(){
  echo -e "${greenColour}╭──────────────╮${endColour}"
  sleep 0.05
  echo -e "${greenColour}│ Initializing │${endColour}"
  sleep 0.05
  echo -e "${greenColour}╰──────────────╯${endColour}\n"


echo -e "${purpleColour}  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣤⣤⣤⢖⣶⣶⠶⣤⣤⣤⣀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⡟⠻⠛⠉⠛⠛⠙⠝⠋⠙⢿⣍⣯⣿⡷⣶⣤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣨⠿⡽⣥⢏⡏⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⢿⣷⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⢀⠼⠃⠀⢹⣧⠀⢳⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣷⣤⡀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⡠⠫⢶⠀⠀⠀⢻⡧⠰⠉⣷⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠛⢿⣿⣷⡀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⣠⠎⠁⠀⠀⠀⠀⣀⣸⣏⠀⠀⢹⢷⠄⠀⠀⠀⠀⠀⠀⠀⠀⣀⡀⠒⢄⠀⢀⠞⠁⠀⠈⣿⣿⣿⣦⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠎⠀⠀⠈⠀⣠⣾⠟⠛⠛⠉⠑⢮⡁⡿⠀⠀⠀⠀⠀⠀⠀⢀⣼⣿⣿⣿⣾⣷⣧⣄⡀⠀⠀⢹⣿⣿⣿⣷⡀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⢀⠆⢀⠀⢀⡴⠋⠀⣠⡄⢠⡀⠀⠀⠙⡇⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣄⠀⢿⣿⣿⣿⣷⡀⠀"
sleep 0.02
echo -e "⠀⠀⠀⡸⠀⡸⠀⡼⠀⠀⠀⣻⡏⠀⣾⡇⠀⢀⠇⠀⢤⣶⣤⡈⢦⡀⠼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠈⣿⣿⣿⣿⣇⠀"
sleep 0.02
echo -e "⠀⠀⢰⣇⢠⠇⠀⡇⠀⠀⠀⡿⡧⡽⡟⡆⢠⠞⠀⣼⣿⣿⣿⣿⡄⠹⣄⣈⠛⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀⣿⣿⣿⣿⣿⠀"
sleep 0.02
echo -e "⠀⠀⣼⣿⠏⠀⢠⣇⣀⠀⣘⣤⢤⣧⣴⠖⠋⠀⢀⣿⣿⣿⣿⣿⣿⠀⣿⡏⢀⠈⠻⢿⣿⣿⣿⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿"
sleep 0.02
echo -e "⠀ ⢿⣿⠀⠀⠖⣛⣹⠛⠛⠛⠋⠀  ⢀⡢⠀⢸⣿⣿⣿⣿⣿⣿⣷⠘⣇⠀⠁⠠⠤⢅⡀⠉⣉⣛⣋⡉⢀⣿⣿⣿⣿⣿"
sleep 0.02
echo -e "⠀ ⢿⡏ ⠀⠀⠈⠀⠀⠀⠀⠐⠒⠋⠉⠀⠀⠀⠀⢿⡿⠻⣿⣿⣿⠇⡈⣄⠀⠀    ⠀⠀⠈⠑⠾⠿⣿⣿⣿⣿⡟⣿⣿"
sleep 0.02
echo -e "⠀  ⣿⠃  ⠀⠀⠀⠀⠱⡀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠚⠁⠀⡈⠛⡅⠀⡇⢸⣟⠂⠀⠀⠀⠀⠀⠀⠀⠋⠛⢋⣼⣿⣿⣿"
sleep 0.02
echo -e "⠀ ⡼⠃⠀⠀⠀⠀⠀⠔⠁⠀⠀⠀  ⠀⠐⡏⠀⠀⠀⠀⡇⠀⠀⣧⠀⢢⠀⢱⠸⣿⣯⣠⠀⠀⠀ ⠀⠀⣀⣴⣠⣺⣿⣿⣿⠀"
sleep 0.02
echo -e "⢠⠃⢀⣀⠤⠐⢉⣩⣉⠁⠀⠀⠀⠀⡜⢀⣄⣀⠦⡘⠛⢂⠜⠛⢧⠞⠳⢘⡀⢹⣿⣷⠀⠀⢀⡀⣊⡁⠈⠙⣿⣿⣿⣿⣿⠀"
sleep 0.02
echo -e "⣸⠐⢁⣴⢶⣶⣿⣿⣿⣿⣄⠉⢆⠀⣑⡜⠉⣟⣀⣤⣀⣤⠦⠤⢼⣅⣨⢸⢸⣿⣿⣿⣇⣠⣤⣿⣥⣾⣷⣶⣌⠉⠙⢻⠀"
sleep 0.02
echo -e "⠙⠷⣾⠣⣿⣿⡿⢿⣿⢻⣿⣷⡜⠀⡛⢿⣾⡟⠁⠀⠀⠀⠀⠀⠀⠀⠉⠑⠙⣶⠙⣿⣿⣏⣿⠟⣿⣿⣿⣿⣿⣧⠀⢸⡇⠀"
sleep 0.02
echo -e "⠀⠀⠀⢳⣿⣿⡆⠘⣿⢨⣿⣿⡗⢰⠿⠶⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣹⢉⣹⣿⣿⡿⢰⣿⡇⣼⣿⣿⡿⠀⢴⠅⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⢳⡀⠀⠘⣿⠘⣿⣿⣿⠸⡀⣠⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⠖⢊⡝⡿⠃⢸⣿⠀⣿⣿⣿⣷⡆⡇⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠈⣧⠀⢸⣿⠀⣿⣷⢻⣻⣾⡷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠒⠚⠋⠁⠀⣿⡇⢠⣿⣿⣿⡿⠀⣇⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⣸⠀⢨⣿⡇⣽⣿⠟⣷⣿⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⠁⢸⣿⣿⣿⠇⢀⡎⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⡀⢸⠀⠀⣿⡏⣿⡿⠷⠻⣽⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⠀⣾⣿⣿⠟⠀⣿⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⢼⣼⡆⢀⡙⢷⣿⣷⡞⣾⣻⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⡏⠐⣿⡟⠁⠀⣼⡿⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠸⣿⡇⠀⠘⢾⣿⣯⠗⢿⣻⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⠃⠀⣿⣷⣾⣿⡿⠃⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠈⣏⠂⠀⠀⠹⢷⣿⠿⣿⣧⡤⢶⢲⣦⣤⠤⢤⡠⢄⣀⣀⣤⢤⡦⡴⡆⠀⣿⡃⠄⢀⣻⣿⣿⠁⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠸⣖⠀⠀⠀⢀⠉⡀⢈⠀⢻⡉⢹⠁⡷⠀⠸⠀⠘⡀⢻⡄⢸⣇⣿⡅⢀⣿⠋⠀⠸⣿⣿⠇⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⣦⣆⠀⠀⠈⠐⠄⠘⠉⠉⢻⠞⠒⣾⠲⡴⠒⠾⠓⢺⠙⠉⡿⣿⣶⣾⡿⠂⠀⠐⣿⡿⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠈⠙⢆⠀⠀⠀⠀⡀⠀⠀⠘⠀⠀⠈⠀⠇⠀⢘⠀⠚⠀⠀⠇⢻⣿⣿⡧⠀⠀⠀⣿⡇⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣷⡄⠀⠀⠁⠐⠶⠆⠐⠀⠀⠀⠒⣀⣠⣆⣀⠀⢤⣠⣾⡿⠉⠀⠀⣀⣠⡟⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣷⢆⡀⠀⠀⠀⠀⠀⠀⠀⠀⠊⠙⢿⣿⣿⡿⠿⡿⣯⣶⠆⢠⠌⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠻⢷⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡠⠖⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.02
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠓⠛⠒⠒⠖⠛⠛⠛⠛⠛⠛⠛⠛⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀${endColour}\n"
}

#--------------#
# Info Message #
#--------------#

verificatedMessage

  echo -e "${redColour}╭─────────────────────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${redColour}│ WARNING - BIG EXFLITRATION DETECTED │${endColour}"
  sleep 0.05
  echo -e "${redColour}╰─────────────────────────────────────╯${endColour}\n"

  echo -e "${redColour}╭──────────────────────────────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${redColour}│ ARE YOU SURE WHAT YOU ARE DOING IS WORTH IT? │${endColour}"
  sleep 0.05
  echo -e "${redColour}╰──────────────────────────────────────────────╯${endColour}\n"

  tput civis
  echo -e "${yellowColour}╭─────────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│ PRESS ENTER TO CONTINUE │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}╰─────────────────────────╯${endColour}\n" && read LetsDoThisYall
  tput cnorm

destroyerMessage
