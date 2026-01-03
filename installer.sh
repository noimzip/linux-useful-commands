#!/bin/sh
echo "---------------------------------------------------------------------------";
echo "  ___           _        _ _                                      _   ___  ";
echo " |_ _|_ __  ___| |_ __ _| | | ___ _ __          __   _____ _ __  / | / _ \\ ";
echo "  | || '_ \\/ __| __/ _\` | | |/ _ \\ '__|  _____  \\ \\ / / _ \\ '__| | || | | |";
echo "  | || | | \\__ \\ || (_| | | |  __/ |    |_____|  \\ V /  __/ |_   | || |_| |";
echo " |___|_| |_|___/\\__\\__,_|_|_|\\___|_|              \\_/ \\___|_(_)  |_(_)___/ ";
echo "                                                                           ";
echo "---------------------------------------------------------------------------";
echo ""

PS3="
Please select the package manager(s) you are currently using (multiple selections allowed).
Enter 'q' for exit! Please enter “y” when you're done!
> ";
menu="apt snap flatpak zypper(rpm) dnf(rpm) pacman AUR(yay) AUR(paru) nix portage"
item=""
select item in $menu
do
  if [ "${REPLY}" = "q" ]; then
      echo "終了します."
      exit 0
  fi

  if [ -n "${item}" ]; then
    break
  else
    echo "invalid selection."
  fi
done

echo "${REPLY} を選択しました. 値は ${item} です."