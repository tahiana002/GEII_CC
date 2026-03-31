@echo off
chcp 65001 >/dev/null
title Push vers GitHub - GEII_CC
color 0B

echo.
echo  ================================================
echo     PUSH vers GitHub - GEII_CC
echo  ================================================
echo.

cd /d "%~dp0"

echo  [1/5] Verification de Git...
git --version >/dev/null 2>&1
if errorlevel 1 (
    echo  ERREUR : Git n est pas installe !
    echo  Telechargez Git sur : https://git-scm.com
    pause
    exit /b 1
)
echo  OK : Git trouve !

echo.
echo  [2/5] Initialisation du depot...
git init
git branch -M main 2>/dev/null

echo.
echo  [3/5] Configuration de l identite...
git config user.name "Tahiana"
git config user.email "andrianarivotahianajeremia@gmail.com"

echo.
echo  [4/5] Connexion au depot GitHub...
git remote remove origin 2>/dev/null
git remote add origin https://github.com/tahiana002/GEII_CC.git

echo.
echo  [5/5] Ajout et envoi des fichiers...
git add .
git commit -m "Ajout fichiers IUT Lille - BUT GEII (jeu quiz + documents)" 2>/dev/null
git push -u origin main

if errorlevel 1 (
    echo.
    echo  ERREUR lors du push.
    echo  Une fenetre de connexion GitHub va peut-etre s ouvrir.
    echo  Connecte-toi avec le compte : tahiana002
    echo.
    echo  Si on te demande un mot de passe, utilise un Personal Access Token.
    echo  Guide : https://github.com/settings/tokens
) else (
    echo.
    echo  Push reussi !
    echo  Verifie sur : https://github.com/tahiana002/GEII_CC
)

echo.
pause
