
class html5options {

}
class html5validChildren {

}
class html5validParents {

}
class html5validAttributes {

}
class html5validBrowsers {

}
class html5support {

}

class html5tag {
	name := ""
	options := ""
	validChildren := Array()
	validParents := Array()
	validAttributes := Array()
	validBrowsers := Array()
	text := ""
	__New(tag,parent?,attributes?){
		op := html5options()
		vc := html5validChildren()
		vp := html5validParents()
		va := html5validAttributes()
		sb := html5support()
		this.name := tag
		this.options := op[tag]
		this.validChildren := vc[tag]
		this.validParents := vp[tag]
		this.validAttributes := va[tag]
		this.validBrowsers := sb[tag]

		if(IsSet(attributes)&& attributes is Map){
			for key,val in attributes
				this[key] := val
		}
		if(IsObject(parent)){
			this.setParent(parent)
		}
		if(this.options.allowGlobal){
			;; $this->validAttributes = array_merge($this->validAttributes,$va->global);
		}

	}
	_parent := ""
	_attributes := Array()
	_children := Array()
	getDepth() => Void()
	getIndent() => Void()
	isValidChildTag(tag) => true
	addChild(tag){
		if(IsObject(tag)){
			if(tag.HasOwnProp("name") && this.isValidChildTag(tag.name)){
				tag.setParent(this)
				this._children.push(tag)
			}
		}else if(this.isValidChildTag(tag)){
				this._children.push(html5tag(tag,this))
		}
	}
	setParent(parent) => this._parent := parent
}

class validator {
	children := html5tag.validator.children()
	parents := html5tag.validator.parents()
	attributes := html5tag.validator.attributes()
	browsers := html5tag.validator.browsers()
	class children {

	}
	class parents {

	}
	class attributes {

	}
	class browsers {

	}
}
	



