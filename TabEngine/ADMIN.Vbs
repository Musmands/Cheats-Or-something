Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("Shell.Application")

batFolder = fso.GetParentFolderName(WScript.ScriptFullName)
batPath = fso.BuildPath(batFolder, "Run.bat")

shell.ShellExecute "cmd.exe", "/c """ & batPath & """", batFolder, "runas", 0
    