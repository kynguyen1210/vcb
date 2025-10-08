//KyNX 
//13/11/2006

imgout=new Image(9,9);
imgin=new Image(9,9);

/////////////////BEGIN USER EDITABLE///////////////////////////////
	imgout.src="/images/plus1.gif";
	imgin.src="/images/minus1.gif";
///////////////END USER EDITABLE///////////////////////////////////

//this switches expand collapse icons
function filter(imagename,objectsrc){
	if (document.images){
		document.images[imagename].src=eval(objectsrc+".src");
	}
}

//show OR hide funtion depends on if element is shown or hidden
function show(id,imgid,idhdf) { 
	//alert(document.getElementById(idhdf).value);
	if (document.getElementById) { // DOM3 = IE5, NS6
		if (document.getElementById(id).style.display == "none"){
			document.getElementById(id).style.display = 'block';
			document.getElementById(idhdf).value= 'True';
			filter((imgid),'imgin');			
		} else {
			filter((imgid),'imgout');
			document.getElementById(id).style.display = 'none';			
			document.getElementById(idhdf).value= 'False';
		}	
	} else { 
		if (document.layers) {	
			if (document.id.display == "none"){
				document.id.display = 'block';
				filter((imgid),'imgin');
			} else {
				filter((imgid),'imgout');	
				document.id.display = 'none';
			}
		} else {
			if (document.all.id.style.visibility == "none"){
				document.all.id.style.display = 'block';
			} else {
				filter((imgid),'imgout');
				document.all.id.style.display = 'none';
			}
		}
	}
	//alert(document.getElementById(idhdf).value);
	
}