#Requires AutoHotkey v2.0
class Debug {
    Log := Debug.Log()
    
    static ListMembers(target) {
        ; Determine if target is a Class or an Instance
        isClass := (target is Class)
        proto := isClass ? target.Prototype : target
        clsObj := isClass ? target : ObjGetBase(target)

        out := "=== " proto.__Class " ===`n`n"

        ; 1. Static Methods & Properties (on the Class object)
        if (clsObj is Class) {
            out .= "[Static Members]`n"
            for name in clsObj.OwnProps() {
                if (name = "Prototype")
                    continue
                desc := clsObj.GetOwnPropDesc(name)
                type := desc.HasOwnProp("Call") ? "Method" : "Property"
                out .= "  (" type ") " name "`n"
            }
            out .= "`n"
        }

        ; 2. Instance Methods & Properties (walking the Prototype chain)
        out .= "[Instance Members]`n"
        seen := Map()
        curr := proto
        while (curr && curr != Object.Prototype && curr != Any.Prototype) {
            owner := curr.HasOwnProp("__Class") ? curr.__Class : "Instance"
            for name in curr.OwnProps() {
                if (name = "__Class" || seen.Has(name))
                    continue
                seen[name] := true

                desc := curr.GetOwnPropDesc(name)
                if desc.HasOwnProp("Call")
                    kind := "Method"
                else if (desc.HasOwnProp("Get") || desc.HasOwnProp("Set"))
                    kind := "Property (Getter/Setter)"
                else
                    kind := "Property (Field)"

                out .= "  (" kind ") " name "  [" owner "]`n"
            }
            curr := ObjGetBase(curr)
        }

        return out
    }
    class Log extends List {
        Add(msg){
            this.push(msg)
        }
    }
}
