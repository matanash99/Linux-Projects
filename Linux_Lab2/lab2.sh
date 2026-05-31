echo Matan
echo OLDPWD
mkdir Lab2
cd Lab2
mkdir TryDir
mkdir EmptyDir
touch foo1
cd TryDir
touch foo1 foo2 foo3
ls
touch foo1
cd
echo $OLDPWD
cd ./TryDir
echo $OLDPWD
echo $Matan
pwd

