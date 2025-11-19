$PBExportHeader$w_bqd_proyecto.srw
$PBExportComments$Busqueda por Codigo o Descripción...
forward
global type w_bqd_proyecto from window
end type
type rb_nombre from radiobutton within w_bqd_proyecto
end type
type pb_salir from picturebutton within w_bqd_proyecto
end type
type pb_aceptar from picturebutton within w_bqd_proyecto
end type
type pb_buscar from picturebutton within w_bqd_proyecto
end type
type dw_busqueda from datawindow within w_bqd_proyecto
end type
type rb_descripcion from radiobutton within w_bqd_proyecto
end type
type rb_codigo from radiobutton within w_bqd_proyecto
end type
type sle_buscar from singlelineedit within w_bqd_proyecto
end type
type gb_2 from groupbox within w_bqd_proyecto
end type
type gb_1 from groupbox within w_bqd_proyecto
end type
end forward

global type w_bqd_proyecto from window
integer x = 800
integer y = 436
integer width = 3342
integer height = 1500
boolean titlebar = true
windowtype windowtype = response!
long backcolor = 15780518
event ue_open pbm_custom01
rb_nombre rb_nombre
pb_salir pb_salir
pb_aceptar pb_aceptar
pb_buscar pb_buscar
dw_busqueda dw_busqueda
rb_descripcion rb_descripcion
rb_codigo rb_codigo
sle_buscar sle_buscar
gb_2 gb_2
gb_1 gb_1
end type
global w_bqd_proyecto w_bqd_proyecto

type variables
str_argumentos  istr_arg
string fl_activacion_busqueda='0' , is_bus_old = ''
Long il_inicio =0
String is_campo, is_order, is_sort
Integer il_getrow

end variables

on w_bqd_proyecto.create
this.rb_nombre=create rb_nombre
this.pb_salir=create pb_salir
this.pb_aceptar=create pb_aceptar
this.pb_buscar=create pb_buscar
this.dw_busqueda=create dw_busqueda
this.rb_descripcion=create rb_descripcion
this.rb_codigo=create rb_codigo
this.sle_buscar=create sle_buscar
this.gb_2=create gb_2
this.gb_1=create gb_1
this.Control[]={this.rb_nombre,&
this.pb_salir,&
this.pb_aceptar,&
this.pb_buscar,&
this.dw_busqueda,&
this.rb_descripcion,&
this.rb_codigo,&
this.sle_buscar,&
this.gb_2,&
this.gb_1}
end on

on w_bqd_proyecto.destroy
destroy(this.rb_nombre)
destroy(this.pb_salir)
destroy(this.pb_aceptar)
destroy(this.pb_buscar)
destroy(this.dw_busqueda)
destroy(this.rb_descripcion)
destroy(this.rb_codigo)
destroy(this.sle_buscar)
destroy(this.gb_2)
destroy(this.gb_1)
end on

event open;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Open - Recibir los parámetros de la ventana edicion para recuperar
los listar los datos de las actividades por proyecto
Fecha		    : 19-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		19-09-2017		Versión inicial
cayauja		20.03.23			SED-FON-127 (RSIS27)
--------------------------------------------------------------------------------------------------------------
*/

istr_arg = Message.PowerObjectParm

//dw_busqueda.dataobject	 = istr_arg.arg_string[2]
//dw_busqueda.settransobject ( sqlca )
//
il_inicio = 1
This.Title = istr_arg.arg_string[1]

istr_arg.arg_string[1]	= "C"

sle_buscar.SetFocus()
fl_activacion_busqueda = '1'
pb_buscar.Default = True

pb_buscar.TriggerEvent(Clicked!)
end event

event close;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Cerrar - Cerrar la ventana y devolver el control a la ventana que lo referenció
Fecha		    : 19-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		19-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
CloseWithReturn( This, istr_arg )
end event

type rb_nombre from radiobutton within w_bqd_proyecto
integer x = 617
integer y = 64
integer width = 343
integer height = 72
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 8388608
long backcolor = 15780518
string text = "Nombre"
end type

type pb_salir from picturebutton within w_bqd_proyecto
integer x = 1719
integer y = 1264
integer width = 421
integer height = 128
integer taborder = 40
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string picturename = ".\Imagenes\salir.jpg"
alignment htextalign = left!
end type

event clicked;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Cerrar - Cerrar la ventana y devolver el control a la ventana que lo referenció
Fecha		    : 19-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		19-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

istr_arg.arg_string[1]	= "C"

Parent.TriggerEvent( Close! )
end event

type pb_aceptar from picturebutton within w_bqd_proyecto
integer x = 1275
integer y = 1264
integer width = 421
integer height = 128
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string picturename = ".\Imagenes\aceptar.jpg"
alignment htextalign = left!
end type

event clicked;Long ll_fin, ll_ini
long ll_getrow, ll_pos,ll_cproyecto
// string ls_coltype, ls_buscar

ll_getrow	=   dw_busqueda.GetRow()

IF ll_getrow < 1 THEN Return

//ls_coltype = dw_busqueda.Describe( f.arg_string[3] + ".ColType")
//ll_pos = Pos( ls_coltype, '(', 1)
//ls_coltype = Lower( Left( ls_coltype, ll_pos - 1))

ll_cproyecto = dw_busqueda.object.n_cproyecto[dw_busqueda.GetRow()] 

istr_arg.arg_string[1] =  String(ll_cproyecto)

//Choose Case ls_coltype
//	Case 'char'
//		istr_arg.arg_string[1] = dw_busqueda.GetItemString ( ll_getrow, istr_arg.arg_string[3] )
//	Case 'decimal'
//		istr_arg.arg_string[1] = String( dw_busqueda.GetItemNumber ( ll_getrow, istr_arg.arg_string[3] ))
//End Choose

//istr_arg.arg_string[2] = dw_busqueda.object.c_cproyecto2[dw_busqueda.getrow()]
istr_arg.arg_string[2] = dw_busqueda.object.nombre_corto[dw_busqueda.getrow()]
istr_arg.arg_string[3] = String(dw_busqueda.object.n_codclasepr[dw_busqueda.getrow()])
//istr_arg.arg_integer[1] = dw_busqueda.object.n_cestadopry[dw_busqueda.getrow()]
istr_arg.arg_integer[1] = dw_busqueda.object.n_csituacion[dw_busqueda.getrow()]
//istr_arg.arg_string[4] =  dw_busqueda.describe( "evaluate ( 'LookupDisplay ( n_codclasepr )', " &
//																+ string ( dw_busqueda.GetRow() ) &
//																+ " )")
istr_arg.arg_string[4] = dw_busqueda.object.tipo_inversion[dw_busqueda.getrow()]

istr_arg.arg_long[1] = dw_busqueda.object.n_codfasepr[dw_busqueda.getrow()] //@JAGT 06/02/2018
istr_arg.arg_long[2] = dw_busqueda.object.n_codprocpr[dw_busqueda.getrow()] //@JAGT 06/02/2018

Parent.TriggerEvent( Close! )

end event

type pb_buscar from picturebutton within w_bqd_proyecto
integer x = 1605
integer y = 36
integer width = 421
integer height = 128
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string picturename = ".\Imagenes\buscar.jpg"
alignment htextalign = left!
end type

event clicked;string ls_filter, ls_buscar, ls_valor
integer li_len
long ll_rowcount

ls_buscar = Trim ( sle_buscar.Text )
li_len   	 = Len( ls_buscar )

dw_busqueda.SetReDraw ( false )

IF dw_busqueda.rowcount() = 0 AND UpperBound(istr_arg.arg_long) > 0 THEN
	dw_busqueda.retrieve()
	li_len = 1
END IF

If li_len = 0 then
	dw_busqueda.SetFilter( "" )
	dw_busqueda.Filter()
	dw_busqueda.SetReDraw ( true )
	Return
End If

dw_busqueda.SetFilter( "" )
dw_busqueda.Filter()

ll_rowcount = dw_busqueda.RowCount()

IF rb_codigo.Checked THEN
	//Validar Caracteres Especiales
	ls_valor = f_val_caracter_cod(ls_buscar)
	If len(trim(ls_valor))>0 or isnull(ls_valor) then
		sle_buscar.Text = ls_valor
		ls_buscar = ls_valor
	ElseIf ls_valor = '' then
		sle_buscar.setfocus( )
		Return
	End If

//	If Left( istr_arg.arg_string[3], 1) = 'n' Then
		ls_filter = " n_cproyecto = " + ls_buscar + " "

//	Else
//		ls_filter = " Mid ( " +' n_cproyecto' + " ," + " 1 " + ", " + string ( li_len )  + " ) = '" + ls_buscar + "' " 
//	End If
//
ELSE
	//Validar Caracteres Especiales
	//SED-055 Inicio
	if rb_descripcion.Checked THEN 
	//SED-055 Fin
	ls_valor = f_val_caracter_mnto(ls_buscar)
	If len(trim(ls_valor))>0 or isnull(ls_valor) then
		sle_buscar.Text = ls_valor
		ls_buscar = ls_valor
	ElseIf ls_valor = '' then
		sle_buscar.setfocus( )
		Return
	End If
	ls_filter = " upper(c_dproyecto) like '%" + ls_buscar + "%'"

//SED-055 Inicio
		//Filtro por nombre
	ELSEIF rb_nombre.Checked THEN
		ls_valor = f_val_caracter_mnto(ls_buscar)
		IF len(trim(ls_valor))>0 OR IsNull(ls_valor) THEN
			sle_buscar.Text = ls_valor
			ls_buscar = ls_valor
		ELSEIF ls_valor = '' THEN
			sle_buscar.SetFocus( )
			RETURN
		END IF
			ls_filter = " upper(nombre_corto) like '%" + ls_buscar + "%'"
		END IF
//SED-055 Fin 
END IF

IF li_len = 0 THEN
		dw_busqueda.SetFilter( "" )
		dw_busqueda.Filter()
	ELSE
		If isnull(ls_filter) then ls_filter = ''
		dw_busqueda.SetFilter( ls_filter )
		dw_busqueda.Filter()
END IF

dw_busqueda.SetReDraw ( true )

IF ll_rowcount = dw_busqueda.FilteredCount( ) THEN
		MessageBox ( Parent.Title, "No se encontraron registros." )
		sle_buscar.setfocus()
		pb_buscar.Default = True
		Return
END IF

dw_busqueda.ScrollToRow ( 1 )
pb_aceptar.SetFocus()
end event

type dw_busqueda from datawindow within w_bqd_proyecto
event ue_rowfocuschanged pbm_custom07
integer x = 87
integer y = 320
integer width = 3154
integer height = 900
integer taborder = 20
string title = "Actividad x Proyecto"
string dataobject = "dw_bqd_proyecto"
boolean hscrollbar = true
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event ue_rowfocuschanged;//IF il_getrow <= 0 OR ISNULL(il_getrow) THEN RETURN
//
//This.accepttext( )
//
//IF fl_activacion_busqueda = '0'  THEN
//	IF rb_codigo.Checked THEN
//		sle_buscar.Text = string(This.getitemnumber( il_getrow, 1 ))
//	ELSEIF rb_descripcion.CHecked THEN
//		sle_buscar.Text = This.GetitemString( il_getrow, 2 )
//	END IF
//ELSE
//	fl_activacion_busqueda = '0' 
//END IF
//
//This.SelectRow( 0, False )
//This.SelectRow( il_getrow, True )
end event

event clicked;String ls_name, ls_colname
String ls_orden

IF dwo.Type = "column" THEN
	IF ISNULL(row) OR row < 0 THEN RETURN
	This.SelectRow(0, FALSE)
	This.SelectRow(row, TRUE)
	This.SetRow(row)
	il_getrow = row
END IF

IF Not KeyDown(32) THEN
	IF dwo.Type = "text" THEN
		ls_colname = is_order + "_t.Color = '8388608'"         //Color navy anterior
		This.Modify(ls_colname)
		dwo.Color = RGB(173, 68, 25)								    //Color naranja nuevo
		ls_name = dwo.Name
		ls_name = Left(ls_name, Len(ls_name) - 2)
		is_campo = ls_name
		IF ls_name = is_order THEN
			IF is_sort = " A" THEN is_sort = " D" ELSE is_sort = " A"
		ELSE
			ls_orden = trim(This.Object.DataWindow.Table.Sort)
			IF ls_orden = '?' THEN
				is_sort = " A"
			ELSE
				is_sort = f_entregar_orden(ls_orden, ls_name)
				IF is_sort = '' THEN
					is_sort = " A"
				ELSE
					IF is_sort = " A" THEN is_sort = " D" ELSE is_sort = " A"
				END IF
			END IF
		END IF
		is_order = ls_name

		IF This.Describe(ls_name + ".dddw.name") = '?' THEN
			This.SetSort(ls_name + is_sort)
		ELSE
			This.SetSort("lookupdisplay(" + ls_name + ") " + is_sort)
		END IF
	
		This.SetRedraw(False)
		This.Sort()

		IF Rowcount() > 0 THEN
			This.setrow(1)
			This.scrolltorow(1)
			This.SelectRow(0,False)
			This.SelectRow(1,True)
		END IF
		This.SetRedraw(True)
	END IF
END IF
end event

event doubleclicked;IF dwo.Type = "column" THEN
	is_bus_old = Trim ( sle_buscar.Text )
	pb_aceptar.triggerevent('clicked')
END IF
end event

event constructor;THIS.SetTransObject(SQLCA)

THIS.Retrieve()




end event

event rowfocuschanged;//IF il_getrow <= 0 OR ISNULL(il_getrow) THEN RETURN
//SED-FON-127
IF currentrow = 0 then return

IF il_inicio = 0 THEN RETURN

This.accepttext( )

IF fl_activacion_busqueda = '0'  THEN
	IF rb_codigo.Checked THEN
		sle_buscar.Text = string(This.getitemnumber( currentrow, 1 ))
	ELSEIF rb_descripcion.CHecked THEN
		sle_buscar.Text = This.GetitemString( currentrow, 2 )
//SED-055 Inicio
ELSEIF rb_nombre.CHecked then 
sle_buscar.Text = This.GetitemString( currentrow, 3 )
//SED-055 Fin

END IF
ELSE
	fl_activacion_busqueda = '0' 
END IF

This.SelectRow( 0, False )
This.SelectRow( currentrow, True )
end event

type rb_descripcion from radiobutton within w_bqd_proyecto
integer x = 1070
integer y = 60
integer width = 421
integer height = 76
integer textsize = -8
integer weight = 700
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 8388608
long backcolor = 15780518
string text = "Descripción"
end type

type rb_codigo from radiobutton within w_bqd_proyecto
integer x = 146
integer y = 60
integer width = 421
integer height = 76
integer textsize = -8
integer weight = 700
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 8388608
long backcolor = 15780518
string text = "Código"
boolean checked = true
end type

type sle_buscar from singlelineedit within w_bqd_proyecto
integer x = 87
integer y = 220
integer width = 3159
integer height = 92
integer taborder = 10
integer textsize = -8
integer weight = 700
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long backcolor = 16777215
textcase textcase = upper!
integer limit = 100
borderstyle borderstyle = stylelowered!
end type

type gb_2 from groupbox within w_bqd_proyecto
integer x = 37
integer y = 164
integer width = 3255
integer height = 1088
integer textsize = -8
integer weight = 700
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 33554432
long backcolor = 15780518
string text = "Escriba las primeras letras de la palabra que está buscando"
borderstyle borderstyle = styleraised!
end type

type gb_1 from groupbox within w_bqd_proyecto
integer x = 32
integer width = 1554
integer height = 164
integer textsize = -8
integer weight = 700
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 128
long backcolor = 15780518
string text = "Buscar por"
borderstyle borderstyle = styleraised!
end type

