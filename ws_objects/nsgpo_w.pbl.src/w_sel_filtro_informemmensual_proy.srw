$PBExportHeader$w_sel_filtro_informemmensual_proy.srw
$PBExportComments$Selección de los datos para la generación del informe mensual del Proyecto
forward
global type w_sel_filtro_informemmensual_proy from w_base_main
end type
type dw_aniomes from datawindow within w_sel_filtro_informemmensual_proy
end type
type gb_periodo from groupbox within w_sel_filtro_informemmensual_proy
end type
type dw_proyecto from datawindow within w_sel_filtro_informemmensual_proy
end type
type pb_cancelar from picturebutton within w_sel_filtro_informemmensual_proy
end type
type pb_ok from picturebutton within w_sel_filtro_informemmensual_proy
end type
type gb_proyecto from groupbox within w_sel_filtro_informemmensual_proy
end type
end forward

global type w_sel_filtro_informemmensual_proy from w_base_main
integer width = 2098
integer height = 448
string title = "Parámetros para Generar Informe Mensual"
boolean controlmenu = false
windowtype windowtype = response!
long backcolor = 15780518
dw_aniomes dw_aniomes
gb_periodo gb_periodo
dw_proyecto dw_proyecto
pb_cancelar pb_cancelar
pb_ok pb_ok
gb_proyecto gb_proyecto
end type
global w_sel_filtro_informemmensual_proy w_sel_filtro_informemmensual_proy

type variables
Long il_anio
String is_mes
end variables

forward prototypes
public function integer wf_validar_campos ()
end prototypes

public function integer wf_validar_campos ();/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Funcion validar campos obligatorios
Fecha		    : 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_n_anio
String ls_n_mes

//Año
ll_n_anio = dw_aniomes.getitemnumber(1, 'n_anio')

//Validar Campo Obligatorio
IF ll_n_anio=0 OR IsNull(ll_n_anio) THEN
	MessageBox(dw_aniomes.title,'Debe ingresar el Año.', Exclamation!)
	dw_aniomes.SetColumn('n_anio')
	dw_aniomes.SetFocus()
	Return 0
ELSEIF len(String(ll_n_anio)) <> 4 THEN
	MessageBox(dw_aniomes.title,'Debe ingresar 4 digitos.', Exclamation!)
	dw_aniomes.SetColumn('n_anio')
	dw_aniomes.SetFocus()
	Return 0	
END IF

//mes
ls_n_mes = dw_aniomes.getitemstring(1, 'n_mes')

//Validar Campo Obligatorio
IF len(ls_n_mes)=0 OR IsNull(ls_n_mes) THEN
	MessageBox(dw_aniomes.title,'Debe seleccionar el mes.', Exclamation!)
	dw_aniomes.SetColumn('n_mes')
	dw_aniomes.SetFocus()
	Return 0
END IF
end function

on w_sel_filtro_informemmensual_proy.create
int iCurrent
call super::create
this.dw_aniomes=create dw_aniomes
this.gb_periodo=create gb_periodo
this.dw_proyecto=create dw_proyecto
this.pb_cancelar=create pb_cancelar
this.pb_ok=create pb_ok
this.gb_proyecto=create gb_proyecto
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_aniomes
this.Control[iCurrent+2]=this.gb_periodo
this.Control[iCurrent+3]=this.dw_proyecto
this.Control[iCurrent+4]=this.pb_cancelar
this.Control[iCurrent+5]=this.pb_ok
this.Control[iCurrent+6]=this.gb_proyecto
end on

on w_sel_filtro_informemmensual_proy.destroy
call super::destroy
destroy(this.dw_aniomes)
destroy(this.gb_periodo)
destroy(this.dw_proyecto)
destroy(this.pb_cancelar)
destroy(this.pb_ok)
destroy(this.gb_proyecto)
end on

event open;call super::open;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Open - Inicializar los objetos y variables de instancia
Fecha		    : 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_anio, ll_n_anion
String ls_mes, ls_n_mesn, ls_descripmes

str_argumentos  lstr_arg

dw_aniomes.SetTransObject(SQLCA)
dw_aniomes.InsertRow(0)

//lstr_arg 	= Message.PowerObjectParm
//
//il_anio           = lstr_arg.arg_long[1]
//is_mes          = lstr_arg.arg_string[1]
//ll_n_anion      = lstr_arg.arg_long[2]
//ls_n_mesn     = lstr_arg.arg_string[2]
//ls_descripmes = lstr_arg.arg_string[3]
//
//IF il_anio = 0 THEN il_anio = Long(string(year(date(f_fechasis('N'))), '0000'))
//IF isnull(is_mes) OR is_mes = '' THEN is_mes = string(month(date(f_fechasis('N'))), '00')
//
//dw_aniomes.object.n_anio[1] = il_anio
//dw_aniomes.object.n_mes[1] = is_mes
end event

type dw_aniomes from datawindow within w_sel_filtro_informemmensual_proy
integer x = 146
integer y = 124
integer width = 1399
integer height = 104
integer taborder = 20
string title = "none"
string dataobject = "dw_ext_aniomes"
boolean border = false
boolean livescroll = true
end type

type gb_periodo from groupbox within w_sel_filtro_informemmensual_proy
integer x = 50
integer y = 44
integer width = 1522
integer height = 240
integer taborder = 10
integer textsize = -8
integer weight = 700
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 128
long backcolor = 15780518
string text = "Período"
end type

type dw_proyecto from datawindow within w_sel_filtro_informemmensual_proy
boolean visible = false
integer x = 2107
integer y = 264
integer width = 937
integer height = 208
integer taborder = 20
string title = "Proyecto"
string dataobject = "dw_ext_proyectos"
boolean border = false
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event buttonclicked;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Buttonclicked - Realiza acciones al pulsar el botón
Fecha		    : 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot	03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_count

str_argumentos  lstr_arg

Choose case dwo.name
	case 'b_busqueda'

		lstr_arg.arg_string[1] = "Buscar Proyectos"
		lstr_arg.arg_string[2] = "dw_bqd_proyecto"

	    SELECT COUNT(1)
		   INTO :ll_count
		 FROM GPO_PROYECTO
	   WHERE N_ESTADO = 1 USING SQLCA;
		
		IF ll_count = 0 THEN
			messagebox(dw_proyecto.title, 'No Existen Proyectos Activos.',Exclamation!)
			Return
		END IF
 
		openwithparm ( w_bqd_proyecto, lstr_arg )
		lstr_arg = Message.PowerObjectParm

		IF lstr_arg.arg_string[1] = "C" THEN RETURN

		dw_proyecto.object.n_cproyecto[1]  = long(lstr_arg.arg_string[1])
		dw_proyecto.object.des_proyecto[1] = lstr_arg.arg_string[2]
end choose



end event

type pb_cancelar from picturebutton within w_sel_filtro_informemmensual_proy
integer x = 1623
integer y = 188
integer width = 411
integer height = 128
integer taborder = 20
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

type pb_ok from picturebutton within w_sel_filtro_informemmensual_proy
integer x = 1623
integer y = 28
integer width = 411
integer height = 128
integer taborder = 10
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

If wf_validar_campos() <> 1 Then Return // Validar campos obligatorios

dw_aniomes.AcceptText()

lstr_arg.arg_long[1]     = dw_aniomes.object.n_anio[1]
lstr_arg.arg_string[1]	  = dw_aniomes.object.n_mes[1]
IF dw_aniomes.object.n_mes[1] = '12' THEN 
	lstr_arg.arg_long[2]     = dw_aniomes.object.n_anio[1] + 1
	lstr_arg.arg_string[2]	  = '01'
ELSE
	lstr_arg.arg_long[2]     = dw_aniomes.object.n_anio[1]
	lstr_arg.arg_string[2]	  = String(long(dw_aniomes.object.n_mes[1]) + 1)
END IF
lstr_arg.arg_string[3]	  = dw_aniomes.describe("Evaluate('LookUpDisplay(n_mes)', 1)")

CloseWithReturn(w_sel_filtro_informemmensual_proy, lstr_arg)
end event

type gb_proyecto from groupbox within w_sel_filtro_informemmensual_proy
boolean visible = false
integer x = 2057
integer y = 204
integer width = 1033
integer height = 292
integer taborder = 20
integer textsize = -8
integer weight = 700
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 128
long backcolor = 15780518
string text = "Proyecto"
end type

