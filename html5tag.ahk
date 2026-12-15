#include 'html5tags.ahk' 
#include 'html5options.ahk' 
#include 'html5events.ahk' 
#include 'html5support.ahk' 
#include 'html5validChildren.ahk' 
#include 'html5validParents.ahk' 
#include 'html5validAttributes.ahk' 
class html5tag {
	tagName         := "" ;
	options         := "" ;
	validChildren   := "" ;
	validParents    := "" ;
	validAttributes := "" ;
	validBrowsers   := "" ;
	text := '' ;
	_parent := "" ;
	_attributes := array() ;
	_children := array() ;
	getDepth(){
		if(!is_object(this._parent)){
			return 0 ;
		}
		return StrLen(this._parent.getIndent()) + 1 ;
	}
	getIndent(){
		string := '' ;
		count := this.getDepth() ;
		Loop, count
		{
			string .= "`t" ;
		}
		return string ;
	}
	isValidChildTag(tag){
		if(this.validChildren == html5validChildren::ANY){
			return true ;
		}
		if(this.validChildren == html5validChildren::NONE){
			return false ;
		}
		return in_array(this.validChildren, tag) ;
	}
	addChild(tag){
		if(is_object(tag)){
			if(this.isValidChildTag(tag.tagName)){
				tag.setParent(this);
				return this._children[] := tag ;
			}else{ 
				throw new Exception("{tag.tagName} is not a valid child for {this.tagName}.") ;
			}
		}else{
			if(this.isValidChildTag(tag)){
				return this._children[] := new html5tag(tag,this) ;
			}else{ 
				throw new Exception("{tag.tagName} is not a valid child for {this.tagName}.") ;
			}
		}
	}
	setParent(parent){
		this._parent := parent ;
	}
	__construct(tag,parent=null,attributes=null){
		op := new html5options();
		vc := new html5validChildren();
		vp := new html5validParents();
		va := new html5validAttributes();
		sb := new html5support();
		this.tagName         := tag ;
		this.options         := (object) op.tag ;
		this.validChildren   := vc.tag ;
		this.validParents    := vp.tag ;
		this.validAttributes := va.tag ;
		this.validBrowsers   := sb.tag ;
		if(!is_null(attributes)){
			foreach(attributes as key=>val){
				this.key := val ;
			}
		}
		if(!is_null(parent)){
			this.setParent(parent) ;
		}
		if(this.options.allowGlobal == true){
			this.validAttributes := array_merge(this.validAttributes,va.global);
		}
		
		if(this.options.allowEvents == true){
			ev := new html5events();
			this.validAttributes := array_merge(this.validAttributes,ev.all);
		}
	}
	__set(key,val){
		key := strtolower(key);
		if(in_array(key, this.validAttributes)){
			this._attributes[key] := val ;
		}
	}
	__get(key){
		key := strtolower(key);
		if(isset(this._attributes[key])){
			return this._attributes[key];
		}
	}
	__tostring(){
		tag := '';
		attribs := '' ;
		innerhtml := '';
		indent := this.getIndent();
		
		foreach(this._attributes as key=>val){
			attribs .= " {key}='{val}'" ;
		}
		if(this.options.isEmptyTag==true){
			tag := "<{this.tagName}{attribs}/>";
		}else{
			foreach(this._children as child){
				innerhtml .= "child";
			}
			if(!empty(this.text)){
				innertext := "\t\t{this.text}";
			}else{
				innertext := "";
			}
			tag := "{indent}<{this.tagName}{attribs}>\n{indent}{innertext}{innerhtml}\n{indent}\t</{this.tagName}>\n" ;
		}
		return  tag;
	}
}
/*
doc := new html5tag('html');
head := doc.addChild('head');
head.addChild('title').text := 'Page Title';
script := head.addChild('script');
script.text := 'alert("hi");';

head.addChild('style').text := 'body{background-color:lightblue;';
body := doc.addChild('body');
body.addChild('header').addChild('span').text := 'some text';

a := new html5tag('a',null,array('href'=>'http://www.google.com','text'=>'Google','target'=>'_blank'));
//a.href := '#';
//a.text := 'Link Text';
//a.foo := 'bar';
//a.target := 'OurWindow';
p := new html5tag('p') ;
p.class := 'someclass' ;
p.addChild(a) ;
body.addChild(p) ;
a.href := 'http://labs.google.com' ;
a.text .= ' Labs' ;
//body.addChild('pre').text := print_r(a,true);
//echo "script" ;
echo '<pre>'.print_r(script,true).'</pre>';
*/
?>