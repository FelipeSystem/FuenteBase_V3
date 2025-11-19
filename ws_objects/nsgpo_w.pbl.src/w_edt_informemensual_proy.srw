$PBExportHeader$w_edt_informemensual_proy.srw
$PBExportComments$Registro de Datos Adicionesl del Informe Mensual de Proyecto
forward
global type w_edt_informemensual_proy from w_base_main
end type
type sle_observaciones from singlelineedit within w_edt_informemensual_proy
end type
type st_2 from statictext within w_edt_informemensual_proy
end type
type sle_tiempo from singlelineedit within w_edt_informemensual_proy
end type
type st_1 from statictext within w_edt_informemensual_proy
end type
type pb_cancelar from picturebutton within w_edt_informemensual_proy
end type
type pb_ok from picturebutton within w_edt_informemensual_proy
end type
type gb_1 from groupbox within w_edt_informemensual_proy
end type
end forward

global type w_edt_informemensual_proy from w_base_main
integer x = 0
integer y = 0
integer width = 2331
integer height = 1252
string title = "Completar Informacion del Informe Mensual"
boolean controlmenu = false
windowtype windowtype = response!
long backcolor = 15780518
boolean clientedge = false
sle_observaciones sle_observaciones
st_2 st_2
sle_tiempo sle_tiempo
st_1 st_1
pb_cancelar pb_cancelar
pb_ok pb_ok
gb_1 gb_1
end type
global w_edt_informemensual_proy w_edt_informemensual_proy

type variables
Long il_n_aniopmo, il_n_codversion
end variables

on w_edt_informemensual_proy.create
int iCurrent
call super::create
this.sle_observaciones=create sle_observaciones
this.st_2=create st_2
this.sle_tiempo=create sle_tiempo
this.st_1=create st_1
this.pb_cancelar=create pb_cancelar
this.pb_ok=create pb_ok
this.gb_1=create gb_1
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.sle_observaciones
this.Control[iCurrent+2]=this.st_2
this.Control[iCurrent+3]=this.sle_tiempo
this.Control[iCurrent+4]=this.st_1
this.Control[iCurrent+5]=this.pb_cancelar
this.Control[iCurrent+6]=this.pb_ok
this.Control[iCurrent+7]=this.gb_1
end on

on w_edt_informemensual_proy.destroy
call super::destroy
destroy(this.sle_observaciones)
destroy(this.st_2)
destroy(this.sle_tiempo)
destroy(this.st_1)
destroy(this.pb_cancelar)
destroy(this.pb_ok)
destroy(this.gb_1)
end on

event open;call super::open;//Long ll_n_aniopmo
//String ls_c_periodo, ls_c_resolaprob
//Integer li_n_codversion
//
//DataWindowChild	ldwc_aniopmo, ldwc_version
//Datastore lds_pmo
//
//str_argumentos lstr_arg
//
//dw_datos.SetTransobject(SQLCA)
//dw_datos.InsertRow(0)
//
//lstr_arg = Message.PowerObjectParm
//
//il_n_aniopmo    = lstr_arg.arg_long[1]
//il_n_codversion = lstr_arg.arg_integer[1]
//ll_n_aniopmo    = Long(lstr_arg.arg_string[1])
//li_n_codversion = Integer(lstr_arg.arg_string[2])
//ls_c_periodo     = lstr_arg.arg_string[3]
//ls_c_resolaprob = lstr_arg.arg_string[4]
//
//IF ISNULL(il_n_aniopmo) OR il_n_aniopmo = 0 THEN il_n_aniopmo = 1
//IF ISNULL(il_n_codversion) OR il_n_codversion = 0 THEN il_n_codversion = 1
//
//IF il_n_aniopmo = 0 THEN il_n_aniopmo = year(today())
//
//f_centrar_ventana(w_sel_filtro_pmosunass)
//
//dw_datos.GetChild('n_aniopmo',ldwc_aniopmo)
//ldwc_aniopmo.settransobject(sqlca)
//IF ldwc_aniopmo.Retrieve(1) > 0 THEN
//	dw_datos.setitem(1,'n_aniopmo',il_n_aniopmo)
//END IF
//
//dw_datos.GetChild("n_codversion", ldwc_version)
//ldwc_version.settransobject(SQLCA)
//IF ll_n_aniopmo = 0 THEN ll_n_aniopmo = long(dw_datos.describe("Evaluate('LookUpDisplay(n_aniopmo)', 1)"))
//IF ldwc_version.Retrieve(ll_n_aniopmo, 1) > 0 THEN dw_datos.setitem(1,'n_codversion',il_n_codversion) //Por defecto ultima versión
//
//dw_datos.setitem(1,'c_periodo',ls_c_periodo)
//dw_datos.setitem(1,'c_resolaprob',ls_c_resolaprob)
//
//lds_pmo = create datastore
//lds_pmo.dataobject = "dw_dddw_pmo"
//lds_pmo.settransobject(sqlca)
//ll_n_aniopmo = Long(dw_datos.describe("Evaluate('LookUpDisplay(n_aniopmo)', 1)"))
//li_n_codversion = Long(dw_datos.describe("Evaluate('LookUpDisplay(n_codversion)', 1)"))
//lds_pmo.retrieve(ll_n_aniopmo, li_n_codversion)
//
//dw_datos.object.c_resolaprob[1] = ""
//dw_datos.object.c_periodo[1] = ""
//
//if lds_pmo.rowcount() > 0 then
//	dw_datos.object.c_resolaprob[1] = lds_pmo.object.c_resolaprob[1]
//	dw_datos.object.c_periodo[1] = String(lds_pmo.object.n_aniopmoini[1]) + " - " + String(lds_pmo.object.n_aniopmofin[1])
//end if
//destroy lds_pmo
end event

type sle_observaciones from singlelineedit within w_edt_informemensual_proy
integer x = 594
integer y = 408
integer width = 1659
integer height = 556
integer taborder = 20
integer textsize = -8
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
integer limit = 1000
borderstyle borderstyle = stylelowered!
end type

type st_2 from statictext within w_edt_informemensual_proy
integer x = 110
integer y = 408
integer width = 480
integer height = 172
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 15780518
string text = "Comentario y/o Observaciones :"
alignment alignment = center!
boolean focusrectangle = false
end type

type sle_tiempo from singlelineedit within w_edt_informemensual_proy
integer x = 594
integer y = 64
integer width = 1659
integer height = 316
integer taborder = 20
integer textsize = -8
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
integer limit = 200
borderstyle borderstyle = stylelowered!
end type

type st_1 from statictext within w_edt_informemensual_proy
integer x = 96
integer y = 64
integer width = 485
integer height = 64
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 15780518
string text = "Tiempo Estimado :"
alignment alignment = center!
boolean focusrectangle = false
end type

type pb_cancelar from picturebutton within w_edt_informemensual_proy
integer x = 1289
integer y = 1036
integer width = 411
integer height = 128
integer taborder = 30
integer textsize = -9
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
boolean cancel = true
string picturename = "imagenes\cancelar.jpg"
string powertiptext = "Cerrar y Salir "
end type

event clicked;close(Parent)
end event

type pb_ok from picturebutton within w_edt_informemensual_proy
integer x = 549
integer y = 1032
integer width = 411
integer height = 128
integer taborder = 20
integer textsize = -9
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
boolean default = true
string picturename = "imagenes\aceptar.jpg"
string disabledname = "imagenes\aceptar.jpg"
alignment htextalign = right!
string powertiptext = "Procesar Información"
end type

event clicked;str_argumentos lstr_arg


//if len(sle_tiempo.text) > 200 then
////	messagebox(Parent.title, "Debe seleccionar el año del PMO")
////	dw_datos.setcolumn("n_aniopmo")
////	dw_datos.setfocus( )
//	return
//end if

//if isnull(dw_datos.object.n_codversion[1]) or Integer(dw_datos.object.n_codversion[1]) = 0 then
//	messagebox(Parent.title, "Debe seleccionar la versión del PMO")
//	dw_datos.setcolumn("n_codversion")
//	dw_datos.setfocus()
//	return
//end if

lstr_arg.arg_string[1] = sle_tiempo.text
lstr_arg.arg_string[2] = sle_observaciones.text

CloseWithReturn(w_edt_informemensual_proy, lstr_arg)
end event

type gb_1 from groupbox within w_edt_informemensual_proy
integer x = 41
integer width = 2226
integer height = 996
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 15780518
end type

