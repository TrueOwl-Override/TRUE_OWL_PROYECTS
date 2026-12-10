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

#-------------------#
# Message Variables #
#-------------------#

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
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${lighterblueColour}[ -t or --target ]${endColour} ${whiteColour}Helps you select a target${endColour} ${yellowColour}          │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${blueColour}[ -m or --module ]${endColour} ${whiteColour}Helps you select a module${endColour} ${yellowColour}          │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│${endColour} ${blueColour}[ -v or --verbose ]${endColour} ${whiteColour}Helps you change verbose to true${endColour} ${yellowColour}  │${endColour}"
  sleep 0.05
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
  tput cnorm; exit 0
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
  tput cnorm; exit 0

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
    tput cnorm; exit 1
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
    tput cnorm; exit 1
  fi
}

#---------------------------#
# If there are no arguments #
#---------------------------#

tput civis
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

tput civis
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
              tput cnorm; exit 1
            ;;
        esac
        shift
      ;;
    -v|--verbose) verbose=true;;
    *)
        allTimeBanner
        echo -e "${redColour}╭───────────────────────────────────────╮${endColour}"
        sleep 0.05
        echo -e "${redColour}│ You Got One Or More Invalid Arguments │${endColour}"
        sleep 0.05
        echo -e "${redColour}╰───────────────────────────────────────╯${endColour}\n"
        tput cnorm; exit 1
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
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⡟⠻⠛⠉⠛⠛⠙⠝⠋⠙⢿⣍⣯⣿⡷⣶⣤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣨⠿⡽⣥⢏⡏⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⢿⣷⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⢀⠼⠃⠀⢹⣧⠀⢳⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣷⣤⡀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⡠⠫⢶⠀⠀⠀⢻⡧⠰⠉⣷⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠛⢿⣿⣷⡀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⣠⠎⠁⠀⠀⠀⠀⣀⣸⣏⠀⠀⢹⢷⠄⠀⠀⠀⠀⠀⠀⠀⠀⣀⡀⠒⢄⠀⢀⠞⠁⠀⠈⣿⣿⣿⣦⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠎⠀⠀⠈⠀⣠⣾⠟⠛⠛⠉⠑⢮⡁⡿⠀⠀⠀⠀⠀⠀⠀⢀⣼⣿⣿⣿⣾⣷⣧⣄⡀⠀⠀⢹⣿⣿⣿⣷⡀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⢀⠆⢀⠀⢀⡴⠋⠀⣠⡄⢠⡀⠀⠀⠙⡇⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣄⠀⢿⣿⣿⣿⣷⡀⠀"
sleep 0.03
echo -e "⠀⠀⠀⡸⠀⡸⠀⡼⠀⠀⠀⣻⡏⠀⣾⡇⠀⢀⠇⠀⢤⣶⣤⡈⢦⡀⠼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠈⣿⣿⣿⣿⣇⠀"
sleep 0.03
echo -e "⠀⠀⢰⣇⢠⠇⠀⡇⠀⠀⠀⡿⡧⡽⡟⡆⢠⠞⠀⣼⣿⣿⣿⣿⡄⠹⣄⣈⠛⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀⣿⣿⣿⣿⣿⠀"
sleep 0.03
echo -e "⠀⠀⣼⣿⠏⠀⢠⣇⣀⠀⣘⣤⢤⣧⣴⠖⠋⠀⢀⣿⣿⣿⣿⣿⣿⠀⣿⡏⢀⠈⠻⢿⣿⣿⣿⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿"
sleep 0.03
echo -e "⠀ ⢿⣿⠀⠀⠖⣛⣹⠛⠛⠛⠋⠀  ⢀⡢⠀⢸⣿⣿⣿⣿⣿⣿⣷⠘⣇⠀⠁⠠⠤⢅⡀⠉⣉⣛⣋⡉⢀⣿⣿⣿⣿⣿"
sleep 0.03
echo -e "⠀ ⢿⡏ ⠀⠀⠈⠀⠀⠀⠀⠐⠒⠋⠉⠀⠀⠀⠀⢿⡿⠻⣿⣿⣿⠇⡈⣄⠀⠀    ⠀⠀⠈⠑⠾⠿⣿⣿⣿⣿⡟⣿⣿"
sleep 0.03
echo -e "⠀  ⣿⠃  ⠀⠀⠀⠀⠱⡀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠚⠁⠀⡈⠛⡅⠀⡇⢸⣟⠂⠀⠀⠀⠀⠀⠀⠀⠋⠛⢋⣼⣿⣿⣿"
sleep 0.03
echo -e "⠀ ⡼⠃⠀⠀⠀⠀⠀⠔⠁⠀⠀⠀  ⠀⠐⡏⠀⠀⠀⠀⡇⠀⠀⣧⠀⢢⠀⢱⠸⣿⣯⣠⠀⠀⠀ ⠀⠀⣀⣴⣠⣺⣿⣿⣿⠀"
sleep 0.03
echo -e "⢠⠃⢀⣀⠤⠐⢉⣩⣉⠁⠀⠀⠀⠀⡜⢀⣄⣀⠦⡘⠛⢂⠜⠛⢧⠞⠳⢘⡀⢹⣿⣷⠀⠀⢀⡀⣊⡁⠈⠙⣿⣿⣿⣿⣿⠀"
sleep 0.03
echo -e "⣸⠐⢁⣴⢶⣶⣿⣿⣿⣿⣄⠉⢆⠀⣑⡜⠉⣟⣀⣤⣀⣤⠦⠤⢼⣅⣨⢸⢸⣿⣿⣿⣇⣠⣤⣿⣥⣾⣷⣶⣌⠉⠙⢻⠀"
sleep 0.03
echo -e "⠙⠷⣾⠣⣿⣿⡿⢿⣿⢻⣿⣷⡜⠀⡛⢿⣾⡟⠁⠀⠀⠀⠀⠀⠀⠀⠉⠑⠙⣶⠙⣿⣿⣏⣿⠟⣿⣿⣿⣿⣿⣧⠀⢸⡇⠀"
sleep 0.03
echo -e "⠀⠀⠀⢳⣿⣿⡆⠘⣿⢨⣿⣿⡗⢰⠿⠶⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣹⢉⣹⣿⣿⡿⢰⣿⡇⣼⣿⣿⡿⠀⢴⠅⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⢳⡀⠀⠘⣿⠘⣿⣿⣿⠸⡀⣠⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⠖⢊⡝⡿⠃⢸⣿⠀⣿⣿⣿⣷⡆⡇⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠈⣧⠀⢸⣿⠀⣿⣷⢻⣻⣾⡷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠒⠚⠋⠁⠀⣿⡇⢠⣿⣿⣿⡿⠀⣇⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⣸⠀⢨⣿⡇⣽⣿⠟⣷⣿⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⠁⢸⣿⣿⣿⠇⢀⡎⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⡀⢸⠀⠀⣿⡏⣿⡿⠷⠻⣽⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⠀⣾⣿⣿⠟⠀⣿⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⢼⣼⡆⢀⡙⢷⣿⣷⡞⣾⣻⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⡏⠐⣿⡟⠁⠀⣼⡿⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠸⣿⡇⠀⠘⢾⣿⣯⠗⢿⣻⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⠃⠀⣿⣷⣾⣿⡿⠃⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠈⣏⠂⠀⠀⠹⢷⣿⠿⣿⣧⡤⢶⢲⣦⣤⠤⢤⡠⢄⣀⣀⣤⢤⡦⡴⡆⠀⣿⡃⠄⢀⣻⣿⣿⠁⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠸⣖⠀⠀⠀⢀⠉⡀⢈⠀⢻⡉⢹⠁⡷⠀⠸⠀⠘⡀⢻⡄⢸⣇⣿⡅⢀⣿⠋⠀⠸⣿⣿⠇⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⣦⣆⠀⠀⠈⠐⠄⠘⠉⠉⢻⠞⠒⣾⠲⡴⠒⠾⠓⢺⠙⠉⡿⣿⣶⣾⡿⠂⠀⠐⣿⡿⠀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠈⠙⢆⠀⠀⠀⠀⡀⠀⠀⠘⠀⠀⠈⠀⠇⠀⢘⠀⠚⠀⠀⠇⢻⣿⣿⡧⠀⠀⠀⣿⡇⠀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣷⡄⠀⠀⠁⠐⠶⠆⠐⠀⠀⠀⠒⣀⣠⣆⣀⠀⢤⣠⣾⡿⠉⠀⠀⣀⣠⡟⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣷⢆⡀⠀⠀⠀⠀⠀⠀⠀⠀⠊⠙⢿⣿⣿⡿⠿⡿⣯⣶⠆⢠⠌⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠻⢷⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡠⠖⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
sleep 0.03
echo -e "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠓⠛⠒⠒⠖⠛⠛⠛⠛⠛⠛⠛⠛⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀${endColour}\n"
sleep 0.5
}

#-----------------#
# WARNING MESSAGE #
#-----------------#

warningMessage(){
  echo -e "${redColour}╭─────────────────────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${redColour}│ WARNING - BIG EXFILTRATION DETECTED │${endColour}"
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
}

#--------------#
# Info Message #
#--------------#

verificatedMessage
warningMessage
destroyerMessage

#-----------------#
# Logic Variables #
#-----------------#

servicesPorts="ftp:21,ssh:22,telnet:23,smtp:25,dns:53,http:80,pop3:110,imap:143,https:443,mysql:3306"

#--------------#
# Port Scanner #
#--------------#

portScanner(){
  echo -e "${yellowColour}╭─────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│ Scanner Information │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}╰─────────────────────╯${endColour}\n"

  IFS=',' read -ra servicesArray <<< $servicesPorts

  echo -e "${pinkColour}┌┐${endColour}"
  sleep 0.05
  for services in ${servicesArray[@]}; do
    IFS=':' read -r services ports <<< $services
    if timeout 1 bash -c "echo > /dev/tcp/$target/$ports" &>/dev/null; then
      echo -e "${pinkColour}││${endColour} ${yellowColour}Service:${endColour} ${whiteColour}$services${endColour} ${yellowColour}PORT:${endColour} ${whiteColour}$ports${endColour} ${lighterblueColour}->${endColour} ${greenColour}OPEN${endColour}"
    else
      [[ "$verbose" == "true" ]] && echo -e "${pinkColour}││${endColour} ${yellowColour}Service:${endColour} ${whiteColour}$services${endColour} ${yellowColour}PORT:${endColour} ${whiteColour}$ports${endColour} ${lighterblueColour}->${endColour} ${redColour}CLOSED${endColour}"
    fi
  done; wait
  echo -e "${pinkColour}└┘${endColour}\n"
  sleep 0.5
}

#------------#
# IP Scanner #
#------------#

ipScanner(){
  validIP_Regex='^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$'

  echo -e "${yellowColour}╭─────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│ IP Scan Information │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}╰─────────────────────╯${endColour}\n"

  echo -e "${pinkColour}┌┐${endColour}"
  dig +short "$target" 2>/dev/null | sort | while read -r ip; do
    if [[ "$ip" =~ $validIP_Regex ]]; then
      echo -e "${pinkColour}││${endColour} ${greenColour}IP ADDRESS FOUND${endColour} ${blueColour}-${endColour} ${whiteColour}$ip${endColour}"
    else 
      [[ "$verbose" == "true" ]] && echo -e "${pinkColour}││${endColour} ${redColour}INVALID IP ADDRESS FOUND${endColour} ${blueColour}-${endColour} ${whiteColour}$ip${endColour}"
    fi
  done
  echo -e "${pinkColour}└┘${endColour}\n"
  sleep 1
}

#--------------------#
# Web Status Scanner #
#--------------------#

webStatusScanner(){
  echo -e "${yellowColour}╭──────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│ Web Scan Information │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}╰──────────────────────╯${endColour}\n"

  echo -e "${pinkColour}┌┐${endColour}"
  if [[ "$verbose" == "true" ]]; then
    curl -s -I $target 2>/dev/null | fold -w 80 | while read -r line; do echo -e "${pinkColour}││${endColour} ${whiteColour}$line${endColour}" ; done
  else
    code=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 3 "http://$target")
    echo -e "${pinkColour}││${endColour} ${lighterblueColour}Status Code:${endColour} ${whiteColour}$code${endColour}"
  fi
  echo -e "${pinkColour}└┘${endColour}\n"
  sleep 1
}

#---------#
# Fuzzing #
#---------#

fuzzScanner(){
  echo -e "${yellowColour}╭─────────────────────╮${endColour}"
  sleep 0.05
  echo -e "${yellowColour}│ Fuzzing Information │${endColour}"
  sleep 0.05
  echo -e "${yellowColour}╰─────────────────────╯${endColour}\n"

  echo -e "${pinkColour}┌┐${endColour}"
  while read -r line; do
    code=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 3 "http://$target/$line")
    if [[ $code -eq 200 ]]; then
      echo -e "${pinkColour}││${endColour} ${greenColour}Subdomain Found ($code):${endColour} ${yellowColour}$target${endColour}${lighterblueColour}/${endColour}${whiteColour}$line${endColour}"
    else
      echo -e "${pinkColour}││${endColour} ${redColour}Unexistant Subdomain ($code):${endColour} ${yellowColour}$target${endColour}${blueColour}/${endColour}${whiteColour}$line${endColour}"
    fi
  done < wordlist.txt
  echo -e "${pinkColour}└┘${endColour}\n"

  sleep 1
}

#----------------------#
# Logic Case Scenarios #
#----------------------#

tput civis
case "$module" in
  ports|all) portScanner;;&
  ip|all) ipScanner;;&
  web_status|all) webStatusScanner;;&
  fuzz|all) fuzzScanner;;
esac
tput cnorm
