rem remはコメントアウトを示します。
setlocal enabledelayedexpansion
@echo off

set utf8=65001
set shift_jis=932

rem Shift-JISで保存した場合は、次の文の %utf8% を %shift_jis% に変更してください。
chcp %utf8% > nul

echo 現在の作業ディレクトリ: %CD%
echo.
echo 上記がprog、ren、enが保存されているディレクトリでない場合、正常に動作しません。その場合は、batファイルをそのディレクトリに移動させてやり直してください。（例: C:\username\Joron）
echo.
set /p dummy="Enter を押して続行します..."

:main
cls

echo   _________________         _______  ____
echo   / __/ ___/ ___/ _/__  ____/  _/ _ )/ __/
echo  _\ \/ /__/ /__/ _/ _ \/ __// // _  / _/
echo /___/\___/\___/_/ \___/_/ /___/____/___/

echo Source Code Compressor For IBE. v20261207
echo.

set solutionName=
set /p solutionName="[Message] 圧縮対象のソリューションを入力してください (終了するには exit と入力してください。): " 

rem キャンセル
if "%solutionName%"=="exit" exit /b
if "%solutionName%"=="" (
	set dummy3=
	set /p dummy3="ソリューション名を入力してください。(Enterを押して続行...)"
	goto main
)

rem ソリューションに移動する。
set targetDirectory=%~dp0%solutionName%
cd %targetDirectory%

if not exist %targetDirectory% (
	set dummy3=
	set /p dummy3="指定されたソリューション名が存在しませんでした。(Enterを押して続行...)"
	goto main
)

echo [Message] 選択されたソリューション: %CD%

rem zip保存先がない場合、作成する。
cd %~dp0/..
if not exist "圧縮済み" mkdir "圧縮済み"

rem 圧縮するファイル群の選択
set archivePaths=
for /f %%p in ('dir /a-a /b "%targetDirectory%\*.*"') do (
	set isInvalidFile=0

	rem プロジェクトファイル以外のファイルでフラグ
	if "%%p" == "x64" set isInvalidFile=1
	if "%%p" == ".vs" set isInvalidFile=1

	rem プロジェクトファイルならパスをファイル群に追加
	if !isInvalidFile!==0 (
		if exist %targetDirectory%\%%p\*.c (
			echo プロジェクト: %%p
			for /f %%f in ('dir /a-d /b "%targetDirectory%\%%p\*.c"') do (
				echo %%f
				rem ファイル群文字列にカンマ区切りで追加
				set archivePaths=!archivePaths!"%targetDirectory%\%%p\%%f",
			)
			echo.
		)
	)
)

rem 最後のカンマを除去
set archivePaths=%archivePaths:~0,-1%

echo [Message] 圧縮されるファイル群は次の通りです。
echo.
echo %archivePaths%
echo.
echo.
set /p dummy2="Enter を押して圧縮を開始します..."

echo 圧縮しています...

rem PowerShellで圧縮
pushd %~dp0..\圧縮済み

set zipFilePath="%CD%\%solutionName%.zip"
powershell -NoProfile -ExecutionPolicy Unrestricted Compress-Archive -Path %archivePaths% -DestinationPath %zipFilePath% -Force
echo %CD% に保存しました。

rem 最後のダイアログ
set dialog=
set /p dialog="Enter を押して戻ります...(e を入力してEnterするとエクスプローラーが開きます。): "

if "%dialog%" == "e" %SystemRoot%\explorer.exe %CD%
popd

goto main