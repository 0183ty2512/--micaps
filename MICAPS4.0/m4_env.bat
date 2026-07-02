::检查path中有没有(有就跳到run，没有就接着执行)
echo %Path%|findstr /i "external\bin"&&(goto run)
::先添加，防止没有时修改出错
echo set Path environment for micaps...
set b=%cd%
wmic ENVIRONMENT create name="Path",VariableValue="%b%\external\bin;%Path%"
::再修改，防止已有时添加出错
wmic ENVIRONMENT where "name='Path' and username='<system>'" set VariableValue="%b%\external\bin;%Path%"
::再即时应用
set "Path=%b%\external\bin;%Path%"
:run
cd bin\
start micaps.exe