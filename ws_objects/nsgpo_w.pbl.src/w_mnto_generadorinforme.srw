$PBExportHeader$w_mnto_generadorinforme.srw
$PBExportComments$Mantenimiento a la Tabla de sucursales
forward
global type w_mnto_generadorinforme from window
end type
type cb_buscar from commandbutton within w_mnto_generadorinforme
end type
type cb_generar from commandbutton within w_mnto_generadorinforme
end type
type dw_parametros from datawindow within w_mnto_generadorinforme
end type
type dw_resumen from datawindow within w_mnto_generadorinforme
end type
type cbx_selec_total from checkbox within w_mnto_generadorinforme
end type
end forward

global type w_mnto_generadorinforme from window
integer width = 5326
integer height = 2208
boolean titlebar = true
string title = "Generar Informe Ejecutivo"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
long backcolor = 15780518
string icon = "AppIcon!"
boolean center = true
event ue_buscar ( integer ai_muestra_msj )
cb_buscar cb_buscar
cb_generar cb_generar
dw_parametros dw_parametros
dw_resumen dw_resumen
cbx_selec_total cbx_selec_total
end type
global w_mnto_generadorinforme w_mnto_generadorinforme

type variables
Long il_n_cproyecto
String is_desproy
Integer li_check_flg = 0


end variables

event ue_buscar(integer ai_muestra_msj);/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Clicked
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
cayauja		 	20.03.2023		SED-FON-127 (RSIS21,RSIS22,RSIS29)
--------------------------------------------------------------------------------------------------------------
*/
Integer li_row
String ls_sql

dw_parametros.accepttext( )

IF il_n_cproyecto <= 0 THEN
	messagebox(dw_parametros.title, 'Debe seleccionar un proyecto.',Exclamation!)
	Return
END IF

dw_resumen.reset( )
cbx_selec_total.checked = false
dw_resumen.dataobject = "dw_edt_generadorinforme"
dw_resumen.settransobject(sqlca)

ls_sql = dw_resumen.getsqlselect( )
ls_sql = ls_sql + " AND N_CPROYECTO = " + String(il_n_cproyecto)
dw_resumen.setsqlselect(ls_sql)
dw_resumen.retrieve()

//dw_resumen.setsort("N_CITEMDETP ASC")
//dw_resumen.sort( )

if dw_resumen.rowcount( ) >0 then
	for li_row = 1 to dw_resumen.rowcount( )
	//	if dw_resumen.object.n_incuiresej[li_row] = 1 then //SED-FON-127 09.02.2023
		//	dw_resumen.object.n_check[li_row] = 1//SED-FON-127 09.02.2023
		//end if//SED-FON-127 09.02.2023
			dw_resumen.object.n_check[li_row] = 0 //SED-FON-127 09.02.2023
	next
else
	if ai_muestra_msj = 1 then
		messagebox(dw_parametros.title, 'No se encontraron registros.',information!)
	end if
end if
end event

on w_mnto_generadorinforme.create
this.cb_buscar=create cb_buscar
this.cb_generar=create cb_generar
this.dw_parametros=create dw_parametros
this.dw_resumen=create dw_resumen
this.cbx_selec_total=create cbx_selec_total
this.Control[]={this.cb_buscar,&
this.cb_generar,&
this.dw_parametros,&
this.dw_resumen,&
this.cbx_selec_total}
end on

on w_mnto_generadorinforme.destroy
destroy(this.cb_buscar)
destroy(this.cb_generar)
destroy(this.dw_parametros)
destroy(this.dw_resumen)
destroy(this.cbx_selec_total)
end on

event open;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Open
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Integer li_row
DatawindowChild ldw_tiporesumen
//SED-FON-127 08.02.2023
dw_parametros.GetChild('tipo_doc',ldw_tiporesumen)
ldw_tiporesumen.SetTransObject(sqlca)
ldw_tiporesumen.retrieve()
ldw_tiporesumen.Insertrow(1)
ldw_tiporesumen.Setitem( 1, 'c_valor',-1)
ldw_tiporesumen.Setitem( 1, 'descripcion','TODOS')
dw_parametros.Setitem(1,'tipo_doc','-1')
//SED-FON-127 08.02.2023


li_row = dw_parametros.insertrow(0)
dw_parametros.scrolltorow(li_row)

dw_parametros.object.d_fecha[1] = Date(Today())

this.x = 0
this.y = 0


end event

event key;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Key
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
IF KeyDown(27) THEN
	Close(This)
END IF
end event

event resize;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Resize
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

dw_parametros.width = this.width - 100
dw_resumen.width = dw_parametros.width
dw_resumen.height = (this.height - dw_parametros.height) - 200
end event

event close;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Close
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

if isvalid(w_edt_generadorinforme) then
	close(w_edt_generadorinforme)
end if
end event

type cb_buscar from commandbutton within w_mnto_generadorinforme
integer x = 3109
integer y = 48
integer width = 530
integer height = 112
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "&Buscar"
end type

event clicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Clicked
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Integer li_row
String ls_sql

dw_parametros.accepttext( )
parent.event ue_buscar(1)

//
//IF il_n_cproyecto <= 0 THEN
//	messagebox(dw_parametros.title, 'Debe seleccionar un proyecto.',Exclamation!)
//	Return
//END IF
//
//dw_resumen.reset( )
//dw_resumen.dataobject = "dw_edt_generadorinforme"
//dw_resumen.settransobject(sqlca)
//
//ls_sql = dw_resumen.getsqlselect( )
//ls_sql = ls_sql + " AND N_CPROYECTO = " + String(il_n_cproyecto)
//dw_resumen.setsqlselect(ls_sql)
//dw_resumen.retrieve()
//
//dw_resumen.setsort("N_CITEMDETP ASC")
//dw_resumen.sort( )
//
//if dw_resumen.rowcount( ) >0 then
//	for li_row = 1 to dw_resumen.rowcount( )
//		if dw_resumen.object.n_incuiresej[li_row] = 1 then
//			dw_resumen.object.n_check[li_row] = 1
//		end if
//	next
//else
//	messagebox(dw_parametros.title, 'No se encontraron registros.',information!)
//end if
end event

type cb_generar from commandbutton within w_mnto_generadorinforme
integer x = 3109
integer y = 168
integer width = 530
integer height = 112
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "&Generar Informe"
end type

event clicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Clicked
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String ls_dato, ls_fecha, ls_codplantilla, ls_n_ctipofile, ls_tipo_doc, ls_n_ctipodocco, ls_cabecera="", ls_cabecera_ant="", ls_situacion
Long ll_count, ll_total
str_argumentos lstr_argumentos
Datastore lds_bqd_plantilladoc

setpointer(hourglass!)

dw_resumen.accepttext( )
dw_parametros.accepttext( )

ls_fecha = String(dw_parametros.object.d_fecha[dw_parametros.getRow()])
if not isDate(ls_fecha) then
	messagebox(dw_parametros.title, 'La fecha ingresada es incorrecta',Exclamation!)
	dw_parametros.setcolumn("d_fecha")
	dw_parametros.setfocus( )
	return
end if

SELECT nvl(C_VALOR,'')
   INTO :ls_codplantilla
  FROM GPO_PARAMETROS
WHERE C_DPARAMETRO = 'PLANTILLA_INFOEJE'
    AND N_ESTADO = 1 
	 USING SQLCA;

if trim(ls_codplantilla) = "" or isnull(ls_codplantilla) then
	messagebox("Aviso","No se ha recuperado la plantilla del resumen ejecutivo")
	return
end if

lds_bqd_plantilladoc = create datastore
lds_bqd_plantilladoc.dataobject = "dw_bqd_plantilladoc"
lds_bqd_plantilladoc.settransobject(sqlca)
lds_bqd_plantilladoc.retrieve( )
lds_bqd_plantilladoc.setfilter("n_cplantilla = " + ls_codplantilla)
lds_bqd_plantilladoc.filter()

if lds_bqd_plantilladoc.rowcount( ) <= 0 then
	destroy lds_bqd_plantilladoc
	messagebox("Aviso","No se ha recuperado los datos de la plantilla del resumen ejecutivo")
	return
end if

ls_n_ctipofile = String(lds_bqd_plantilladoc.object.n_ctipofile[1])
ls_tipo_doc = String(lds_bqd_plantilladoc.object.tipo_doc[1])
ls_n_ctipodocco = String(lds_bqd_plantilladoc.object.n_ctipodocco[1])

destroy lds_bqd_plantilladoc

//for ll_count = 1 to dw_resumen.rowcount( )
//	
//	if Integer(dw_resumen.object.n_check[ll_count]) = 1 then
//		ls_dato = ls_dato + dw_resumen.object.c_dsegavance[ll_count]
//		ls_dato = ls_dato + char(10)+char(10)
//	end if
//	
//next

ll_total = dw_resumen.rowcount( )
ls_dato=""
for ll_count = 1 to ll_total
	
	if Integer(dw_resumen.object.n_check[ll_count]) = 1 then
		ls_cabecera = dw_resumen.object.tipo[ll_count]
		ls_situacion = dw_resumen.object.c_dsegavance[ll_count]
		IF ls_cabecera <> ls_cabecera_ant THEN
			ls_dato = ls_dato + ls_cabecera + char(10) +  ls_situacion + char(10)+char(10)
//			ls_dato = ls_dato + char(10)+char(10)
		ELSE
			ls_dato = ls_dato + ls_situacion + char(10) + char(10)
			//ls_dato = ls_dato + ls_cabecera + char(10) + ls_situacion + char(10) + char(10)
		END IF
	end if
		ls_cabecera_ant = ls_cabecera
next

lstr_argumentos.arg_string[1] = String(dw_parametros.object.n_cproyecto[1])
lstr_argumentos.arg_string[2] = ls_codplantilla
lstr_argumentos.arg_string[3] = ls_dato
lstr_argumentos.arg_string[4] = ls_n_ctipofile
lstr_argumentos.arg_string[5] = ls_tipo_doc
lstr_argumentos.arg_string[6] = ls_n_ctipodocco
lstr_argumentos.arg_string[7] = ls_fecha
lstr_argumentos.arg_dw[1]	    = dw_resumen

OpenSheetwithparm(w_edt_generadorinforme,lstr_argumentos,w_mnto_generadorinforme,0,layered!)

setpointer(arrow!)
end event

type dw_parametros from datawindow within w_mnto_generadorinforme
integer x = 27
integer width = 5234
integer height = 600
integer taborder = 10
string title = "Generador de Informe"
string dataobject = "dw_ext_generadorinforme"
borderstyle borderstyle = stylelowered!
end type

event constructor;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Constructor
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

dw_parametros.settransobject(sqlca)
end event

event buttonclicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Buttonclicked - Invoca a ventan de busqueda de actividad por proyecto
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_count
str_argumentos  lstr_arg
Datawindowchild ldwc_n_codclasepr, ldwc_n_codfasepr, ldwc_n_codprocpr
Datastore lds_proyecto

this.accepttext( )
dw_resumen.accepttext( )

if row <=0 then return
choose case dwo.name
	case 'b_busqueda'

		lstr_arg.arg_string[1] = "Buscar Proyectos"
		lstr_arg.arg_string[2] = "dw_bqd_proyecto"
		
		SELECT COUNT(1)
		   INTO :ll_count
		  FROM GPO_PROYECTO
		WHERE N_ESTADO = 1 USING SQLCA;
		
		IF ll_count = 0 THEN
			messagebox(dw_parametros.title, 'No Existen Proyectos Activos.',Exclamation!)
			Return
		END IF
	
		openwithparm ( w_bqd_proyecto, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		  
		il_n_cproyecto = long(lstr_arg.arg_string[1])
		is_desproy      = lstr_arg.arg_string[2]
		
		dw_parametros.object.n_cproyecto[1] = il_n_cproyecto
		dw_parametros.object.des_proyecto[1] = lstr_arg.arg_string[2]
		
		dw_parametros.getchild("n_codclasepr", ldwc_n_codclasepr)
		dw_parametros.getchild("n_codfasepr", ldwc_n_codfasepr) 
		dw_parametros.getchild("n_codprocpr", ldwc_n_codprocpr) 
		
		ldwc_n_codclasepr.settransobject(sqlca)
		ldwc_n_codfasepr.settransobject(sqlca)
		ldwc_n_codprocpr.settransobject(sqlca)
		
		ldwc_n_codclasepr.retrieve()
		ldwc_n_codfasepr.retrieve()
		ldwc_n_codprocpr.retrieve()
		
		lds_proyecto = create datastore
		lds_proyecto.dataobject = "dw_edt_proyecto_codigo"
		lds_proyecto.settransobject(sqlca)
		lds_proyecto.retrieve(il_n_cproyecto)
		
		if lds_proyecto.rowcount( ) <=0 then
			messagebox(dw_parametros.title, 'No se recuperaron los datos del proyecto.',Exclamation!)
			return
		end if
		
		dw_parametros.object.n_codclasepr[dw_parametros.getRow()] = lds_proyecto.object.n_codclasepr[1]
		dw_parametros.object.n_codfasepr[dw_parametros.getRow()] = lds_proyecto.object.n_codfasepr[1]
		dw_parametros.object.n_codprocpr[dw_parametros.getRow()] = lds_proyecto.object.n_codprocpr[1]
		dw_parametros.object.n_estado[dw_parametros.getRow()] = lds_proyecto.object.n_estado[1]
		
		//SED-FON-127
		dw_parametros.object.tipo_doc[dw_parametros.getRow()] = '-1' 
		
		dw_resumen.reset( )
		
		cb_buscar.event clicked( )
		
end choose

end event

event itemchanged;//*SED-FON-127 08.02.2023*
string ls_sql
string ls_tipo_doc
	
	ls_sql = ''
Choose Case GetcolumnName()
//*inicio SED-FON-127 08.02.2023*		
	Case 'tipo_doc'
		this.accepttext()
		ls_tipo_doc =this.getitemstring(dw_parametros.getrow(),'tipo_doc')
		
		if ls_tipo_doc = '-1' then ls_tipo_doc = '%'
		
		dw_resumen.reset()
		cbx_selec_total.checked = false
		dw_resumen.dataobject = "dw_edt_generadorinforme"
		dw_resumen.settransobject(sqlca)
		
		
		ls_sql = dw_resumen.getsqlselect( )
		ls_sql = ls_sql + " AND N_CPROYECTO = " + String(il_n_cproyecto)
		ls_sql = ls_sql + " AND N_TIPRESUMEN like '" + String(ls_tipo_doc) + "'"
		dw_resumen.setsqlselect(ls_sql)
		dw_resumen.retrieve()
		
		setpointer(hourglass!)
		setpointer(Arrow!)
End Choose
end event

type dw_resumen from datawindow within w_mnto_generadorinforme
integer x = 9
integer y = 620
integer width = 5253
integer height = 1456
integer taborder = 20
boolean bringtotop = true
string title = "none"
string dataobject = "dw_edt_generadorinforme"
boolean hscrollbar = true
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event constructor;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Constructor
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

dw_resumen.settransobject(sqlca)
end event

event rowfocuschanged;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Rowfocuschanged
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

if currentrow <= 0 then return

this.SelectRow(0,False)
this.SelectRow(currentrow,True)
this.SetRedraw(True)

end event

event clicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Click
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

if row <= 0 then return

this.SelectRow(0,False)
this.SelectRow(row,True)
this.SetRedraw(True)

end event

event doubleclicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Doubleclicked
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Integer li_row

if dwo.type = "text" then
	
	if dwo.name = "n_check_t" then
		
		if li_check_flg = 0 then
			li_check_flg = 1
		else
			li_check_flg = 0
		end if
		
		for li_row = 1 to this.rowcount( )
			this.object.n_check[li_row] = li_check_flg
		next
	end if
	
end if
end event

type cbx_selec_total from checkbox within w_mnto_generadorinforme
integer x = 4786
integer y = 768
integer width = 82
integer height = 80
boolean bringtotop = true
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 134217731
boolean lefttext = true
end type

event clicked;// SED-FON-127

long ll_count ,i

ll_count = dw_resumen.rowcount( ) 
IF  ll_count = 0 THEN RETURN 

IF cbx_selec_total.checked = true then
	SetPointer(HourGlass!)
	for i = 1 to ll_count
		dw_resumen.setitem(i,'n_check',1)
	next
	SetPointer(Arrow!)
ELSE
	SetPointer(HourGlass!)
		for i = 1 to ll_count
		dw_resumen.setitem(i,'n_check',0)
	next	
	SetPointer(Arrow!)
END IF

dw_resumen.accepttext()
end event

