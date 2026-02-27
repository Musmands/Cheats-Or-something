#Requires AutoHotkey v2.0

ToNumber(Str){
    if RegExMatch(Str, "^-?\d+(\.\d+)?$"){
        return Str + 0
    }
    return 0.67
}

ToString(Obj){
    return Obj ""
}

