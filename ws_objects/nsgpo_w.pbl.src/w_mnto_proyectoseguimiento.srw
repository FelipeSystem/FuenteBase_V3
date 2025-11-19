$PBExportHeader$w_mnto_proyectoseguimiento.srw
$PBExportComments$Mantenimiento a la Tabla de sucursales
forward
global type w_mnto_proyectoseguimiento from w_base_mnto
end type
type p_exportar from picture within tp_mnto
end type
type tp_historial from userobject within tab_mnto
end type
type dw_historial from datawindow within tp_historial
end type
type tp_historial from userobject within tab_mnto
dw_historial dw_historial
end type
type dw_filtro from datawindow within w_mnto_proyectoseguimiento
end type
type cb_limpiar from commandbutton within w_mnto_proyectoseguimiento
end type
type cb_filtrar from commandbutton within w_mnto_proyectoseguimiento
end type
type cb_1 from commandbutton within w_mnto_proyectoseguimiento
end type
type dw_exportamsproject from datawindow within w_mnto_proyectoseguimiento
end type
type cb_exportactxmsp from commandbutton within w_mnto_proyectoseguimiento
end type
type pb_expbandeja from picturebutton within w_mnto_proyectoseguimiento
end type
type dw_areas_activas from datawindow within w_mnto_proyectoseguimiento
end type
end forward

global type w_mnto_proyectoseguimiento from w_base_mnto
integer width = 6318
integer height = 2972
long backcolor = 15780518
integer unitsperline = 2
integer linesperpage = 2
integer unitspercolumn = 2
integer columnsperpage = 2
dw_filtro dw_filtro
cb_limpiar cb_limpiar
cb_filtrar cb_filtrar
cb_1 cb_1
dw_exportamsproject dw_exportamsproject
cb_exportactxmsp cb_exportactxmsp
pb_expbandeja pb_expbandeja
dw_areas_activas dw_areas_activas
end type
global w_mnto_proyectoseguimiento w_mnto_proyectoseguimiento

type prototypes
//CLASE DE PROYECTO
//subroutine PKG_USP_INS_CLASEPROYECTO(string pi_a_usucre, date pi_a_feccre, string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref long po_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_CLASEPROYECTO"
//subroutine PKG_USP_UPD_CLASEPROYECTO(string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_CLASEPROYECTO"
//subroutine PKG_USP_DEL_CLASEPROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_CLASEPROYECTO"
//subroutine PKG_USP_SEL_CLASEPROYECTO_ALL(long p_ncodlineaproducto, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_SEL_CLASEPROYECTO_ALL"
//subroutine PKG_USP_SEL_CLASEPROYECTO_BYID(long p_ncodlineaproducto, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_SEL_CLASEPROYECTO_BYID"

end prototypes

type variables
str_argumentos		istr_proyecto
w_edt_proyecto 	iw_detalle
String 		is_sort, is_filtro,ls
Long			il_codigo

end variables

on w_mnto_proyectoseguimiento.create
int iCurrent
call super::create
this.dw_filtro=create dw_filtro
this.cb_limpiar=create cb_limpiar
this.cb_filtrar=create cb_filtrar
this.cb_1=create cb_1
this.dw_exportamsproject=create dw_exportamsproject
this.cb_exportactxmsp=create cb_exportactxmsp
this.pb_expbandeja=create pb_expbandeja
this.dw_areas_activas=create dw_areas_activas
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_filtro
this.Control[iCurrent+2]=this.cb_limpiar
this.Control[iCurrent+3]=this.cb_filtrar
this.Control[iCurrent+4]=this.cb_1
this.Control[iCurrent+5]=this.dw_exportamsproject
this.Control[iCurrent+6]=this.cb_exportactxmsp
this.Control[iCurrent+7]=this.pb_expbandeja
this.Control[iCurrent+8]=this.dw_areas_activas
end on

on w_mnto_proyectoseguimiento.destroy
call super::destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.dw_filtro)
destroy(this.cb_limpiar)
destroy(this.cb_filtrar)
destroy(this.cb_1)
destroy(this.dw_exportamsproject)
destroy(this.cb_exportactxmsp)
destroy(this.pb_expbandeja)
destroy(this.dw_areas_activas)
end on

event open;/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: Evento Open - Inicializar los obejtos y variables de instancia o comunes
Fecha		    					: 18-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
cayauja		20.03.23			SED-FON-127 (RSIS26,RSIS28,RSIS30,RSIS31,RSIS32,RSIS43,RSIS44,RSIS45,RSIS46)
--------------------------------------------------------------------------------------------------------------
*/
This.Settoolbar( 1, false)

f_habilita_opciones('N') 

String ls_opcion
Integer li_pos

This.Title	 = 'Seguimiento de Proyectos'
This.x=0
This.y=0
tab_mnto.tp_mnto.text = 'Seguimiento de Proyectos'

ls_opcion 	= Message.StringParm
is_nombremenu = ls_opcion
f_habilita_acciones_menu(is_nombremenu, is_tipo_acceso)

tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
tab_mnto.tp_mnto.dw_datos.Retrieve()
iS_Order=tab_mnto.tp_mnto.dw_datos.Describe("#1.Name")
tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)

st_error_busqueda.x = st_1.x
st_error_busqueda.y = st_1.y - 84

//Redimensionamiento de ventana - INI
Long ll_Height, ll_Width 
ll_Height = w_principal.WorkSpaceHeight()
ll_Width = w_principal.WorkSpaceWidth()

This.width = ll_Width - 20
This.height = ll_Height - 250

tab_mnto.width = width - 80 
tab_mnto.height = height - 450
tab_mnto.tp_mnto.dw_datos.width = width - 150
//tab_mnto.tp_mnto.dw_filtro.width = width - 120
tab_mnto.tp_mnto.dw_datos.height = height - tab_mnto.tp_mnto.dw_datos.y - 600
tab_mnto.tp_historial.dw_historial.width = width - 150
tab_mnto.tp_historial.dw_historial.height = height - tab_mnto.tp_historial.dw_historial.y - 600
//Redimensionamiento de ventana - FIN

////asigna el código del módulo
//li_pos 		= POS(ls_opcion,'_')
//is_sistema 	= mid(ls_opcion,li_pos + 1 ,2)
//ls_opcion 	= left(ls_opcion,li_pos - 1)
//is_tipo_acceso = "M"
//IF is_tipo_acceso = 'C' THEN
//	m_base_mnto.m_registro.m_nuevo.Enabled		= False
//	m_base_mnto.m_registro.m_activar.Enabled	= false
//	m_base_mnto.m_registro.m_anular.Enabled	= false
//END IF

dw_filtro.insertrow(0)
istr_proyecto.arg_integer[1]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_tipo_inversion')
istr_proyecto.arg_integer[2]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_fase')	
istr_proyecto.arg_integer[3]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_etapa')	
istr_proyecto.arg_integer[4]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'cod_tipo_programa')	
istr_proyecto.arg_integer[5]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'cod_situacion_proyecto')
istr_proyecto.arg_integer[6]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'campo_buscar')  //MCZ 22.03.19

istr_proyecto.arg_string[1]	=	""
istr_proyecto.arg_string[2]	=	""
istr_proyecto.arg_string[3]	=	""
istr_proyecto.arg_string[4]	=	""

dw_exportamsproject.SetTransObject(SQLCA)
tab_mnto.tp_historial.dw_historial.SetTransObject(SQLCA)

tab_mnto.tp_mnto.dw_datos.SetFocus()
tab_mnto.tp_mnto.dw_datos.selectrow( 0, False)
tab_mnto.tp_mnto.dw_datos.selectrow( tab_mnto.tp_mnto.dw_datos.GetRow() , True)

istr_proyecto.arg_integer[6]=1
dw_filtro.setitem(dw_filtro.getrow(),'campo_buscar',1)  //MCZ 22.03.19



end event

event ue_modificar;call super::ue_modificar;/*
Autor		    					: E. Gaspar Vargas
Descripción / Objetivo 	: Evento Modificar - Para realizar la modificación del registro seleccionado llamando a la ventana de edición
Fecha		    					: 19-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		19-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Long 		LL_Fila, ll_codigo
Integer 	li_estado
String 	ls_fila

long ll_valor


IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN
	LL_Fila=tab_mnto.tp_mnto.dw_datos.GetRow()
	ls_fila = Right('000000'+trim(string(ll_fila)),6)
	
	ll_codigo = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_cproyecto')
	li_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_estado')
	
	//ll_valor = f_validar_perfil(ll_codigo) //*SED-FON-127 18.01.2023*
	//	ll_valor = f_validar_area_usuproy(ll_codigo) //*SED-FON-127 26.01.2023*
	//SED-FON-127 14.04.2023
	//--inicio
	IF li_estado =  1 then //*SED-FON-127 18.01.2023*	
		ll_valor = f_obtiene_equipoxusuario(gs_cod_usuario,ll_codigo)   //*SED-FON-127 30.01.2023*
		IF  ll_valor < 1 then
			OpensheetWithParm(w_edt_proyecto,'MS'+ls_fila+string(ll_codigo),W_PRINCIPAL,0,Original!)
		else
			OpensheetWithParm(w_edt_proyecto,'M'+iS_Tipo_Acceso+ls_fila+string(ll_codigo),W_PRINCIPAL,0,Original!)
		end if
	else
		OpensheetWithParm(w_edt_proyecto,'MC'+ls_fila+string(ll_codigo),W_PRINCIPAL,0,Original!)	 //SED-FON-127 14.04.2023
	END IF
END IF
//--fin
end event

event close;call super::close;If IsValid(w_edt_proyecto) then
	w_edt_proyecto.ib_close = true
	close(w_edt_proyecto)
End if
If IsValid(w_mnto_proyecto_ctrl_doc) then
	close(w_mnto_proyecto_ctrl_doc)
End if
end event

event activate;SetCurrentDirectoryA(gs_currentDirectory)
This.Settoolbar( 1, false)
end event

event ue_filtrar;/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: 
Fecha		    					: 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

//IF tab_mnto.tp_mnto.dw_datos.rowcount() > 0 THEN
	istr_filter.dw 	= tab_mnto.tp_mnto.dw_datos
	OpenWithParm(w_filtrar_datos, istr_filter)
	istr_filter = Message.PowerObjectParm
	
	if is_filtro	<> istr_filter.filtrar then				//*****
		if not isnull(istr_filter.filtrar) or len(trim(istr_filter.filtrar)) > 0 then
			//cb_limpiar.event Clicked()			
			dw_filtro.event constructor()
			dw_filtro.object.codigo_snip_pmip[dw_filtro.GetRow()] 	= ""
			dw_filtro.object.proyecto[dw_filtro.GetRow()] 				= ""
			dw_filtro.object.centro_gestor[dw_filtro.GetRow()] 		= ""
			istr_proyecto.arg_integer[1]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_tipo_inversion')
			istr_proyecto.arg_integer[2]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_fase')	
			istr_proyecto.arg_integer[3]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_etapa')	
			istr_proyecto.arg_integer[4]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'cod_tipo_programa')	
			istr_proyecto.arg_integer[5]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'cod_situacion_proyecto')	
			istr_proyecto.arg_string[1]	=	""
			istr_proyecto.arg_string[2]	=	""
			istr_proyecto.arg_string[3]	=	""
			tab_mnto.tp_mnto.dw_datos.SetFilter('')
			tab_mnto.tp_mnto.dw_datos.Filter()
			tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)

			is_filtro	=	istr_filter.filtrar
			tab_mnto.tp_mnto.dw_datos.SetFilter(is_filtro)	//*****		
			tab_mnto.tp_mnto.dw_datos.Filter()		//*****
			tab_mnto.tp_historial.dw_historial.reset()
		end if
	else
		return
	end if
	
	IF Len(istr_filter.filtrar) = 0 or isnull(istr_filter.filtrar) THEN
		IF tab_mnto.tp_mnto.dw_datos.rowcount() > 0 THEN
			tab_mnto.tp_mnto.dw_datos.scrolltorow(1)
			tab_mnto.tp_mnto.dw_datos.SetRow(1)
			tab_mnto.tp_mnto.dw_datos.SelectRow(0,false)
			tab_mnto.tp_mnto.dw_datos.SelectRow(1,true)
		ELSE
			MessageBox(gs_nom_sistema, "No se encontró información para el filtro indicado.", Exclamation!)
		END IF
	ELSE
		IF tab_mnto.tp_mnto.dw_datos.rowcount() = 0 THEN
			MessageBox(gs_nom_sistema, "No se encontró información para el filtro indicado.", Exclamation!)
		END IF
	END IF
//END IF
end event

type st_error_busqueda from w_base_mnto`st_error_busqueda within w_mnto_proyectoseguimiento
end type

type dw_reporte from w_base_mnto`dw_reporte within w_mnto_proyectoseguimiento
integer x = 4608
integer y = 224
integer width = 1134
integer height = 128
string dataobject = "dw_rpt_proyecto"
end type

type pb_find from w_base_mnto`pb_find within w_mnto_proyectoseguimiento
boolean visible = false
integer x = 3035
integer y = 2720
end type

type em_texto from w_base_mnto`em_texto within w_mnto_proyectoseguimiento
boolean visible = false
integer x = 1902
integer y = 2720
integer width = 1102
string mask = "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
end type

type st_1 from w_base_mnto`st_1 within w_mnto_proyectoseguimiento
boolean visible = false
integer x = 1463
integer y = 2732
end type

type tab_mnto from w_base_mnto`tab_mnto within w_mnto_proyectoseguimiento
integer x = 14
integer y = 356
integer width = 5632
integer height = 2368
integer weight = 700
long backcolor = 15780518
tp_historial tp_historial
end type

on tab_mnto.create
this.tp_historial=create tp_historial
call super::create
this.Control[]={this.tp_mnto,&
this.tp_historial}
end on

on tab_mnto.destroy
call super::destroy
destroy(this.tp_historial)
end on

event tab_mnto::selectionchanged;call super::selectionchanged;IF newindex = 2 THEN
	tab_mnto.tp_historial.dw_historial.Retrieve(il_codigo)
END IF
end event

type tp_mnto from w_base_mnto`tp_mnto within tab_mnto
integer y = 116
integer width = 5595
integer height = 2236
long backcolor = 15780518
string text = "Proyectos"
string picturename = "Form!"
long picturemaskcolor = 1073741824
string powertiptext = "Proyectos"
p_exportar p_exportar
end type

on tp_mnto.create
this.p_exportar=create p_exportar
int iCurrent
call super::create
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.p_exportar
end on

on tp_mnto.destroy
call super::destroy
destroy(this.p_exportar)
end on

type dw_datos from w_base_mnto`dw_datos within tp_mnto
integer x = 18
integer y = 8
integer width = 5550
integer height = 2208
string title = "Bandeja de Seguimiento de Proyectos"
string dataobject = "dw_mto_proyectoseguimiento"
boolean hsplitscroll = true
end type

event dw_datos::doubleclicked;call super::doubleclicked;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento Doble Clicked - Consultar el registro
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
//--SED-FON127
//LONG LN_VALOR
//ln_valor = 0	
//ln_valor   = f_obtiene_equipoxusuario(gs_cod_usuario) //MANTENIMIENTO	

IF dwo.Type = "column" THEN
	w_mnto_proyectoseguimiento.TriggerEvent('ue_modificar')
End If
end event

event dw_datos::clicked;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento Clicked - Ordena de forma ASC y DESC las columnas de la bandeja
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/


String ls_name, ls_colname
String ls_orden
String ls_parametro, ls_filename, ls_archivo
Long ll_codigo, ll_tipodoccom, ll_swb1, ll_indicador
str_argumentos lstr_arg_proy_seguimiento

string ls_url, ls_mensaje,ls_Command,ls_Dir,ls_Args,ls_direccion_web //SED-FON-15

IF Not KeyDown(32) THEN
	//2017-10-25 : HAR - INI
	IF dwo.Type = "column" AND row <> 0 AND NOT IsNull(row) THEN
		il_rowsel_bandejap = row
	END IF
	//2017-10-25 : HAR - FIN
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
		//2017-10-25 : HAR - INI
		/*IF il_rowsel_bandejap <> 0 AND il_rowsel_bandejap <= Rowcount() THEN
			This.setrow(il_rowsel_bandejap)
			This.scrolltorow(il_rowsel_bandejap)
			This.SelectRow(0,False)
			This.SelectRow(il_rowsel_bandejap,True)
		END IF*/
		IF Rowcount() > 0 THEN
			This.setrow(1)
			This.scrolltorow(1)
			This.SelectRow(0,False)
			This.SelectRow(1,True)
		END IF		
		IF ISVALID(em_texto) THEN
			em_texto.Text = ""
			em_texto.Setfocus()
		END IF
		//2017-10-25 : HAR - FIN
		This.SetRedraw(True)
	END IF
END IF

ls_parametro = f_parametro(6)
//This.AcceptText()
This.ScrollToRow(row)
CHOOSE CASE dwo.name
	CASE 'p_archivo'
//		ll_codigo	= This.object.n_cproyecto[Row]
//		
//		ls_parametro = f_parametro(22)
//		IF ISNULL(ls_parametro) OR LEN(ls_parametro) = 0 OR NOT ISNUMBER(ls_parametro) THEN
//			ll_tipodoccom = 0
//		ELSE
//			ll_tipodoccom = long(ls_parametro)
//		END IF		
//		
//		SELECT COUNT(N_CPROYECTO) 
//		INTO :ll_swb1 
//		FROM GPO_DCTRLDOCS 
//		WHERE N_CPROYECTO = :ll_codigo
//		AND N_CTIPODOCCO = :ll_tipodoccom 
//		AND N_ESTADO = 1
//		USING SQLCA;
//		
//		IF ISNULL(ll_swb1) OR ll_swb1 = 0 THEN
//			Messagebox(tab_mnto.tp_mnto.dw_datos.title, "No existen documentos adjuntos para este proyecto.", Exclamation!)
//			RETURN
//		END IF
//		
//		IF isvalid(w_mnto_proyecto_ctrl_doc) THEN
//			w_mnto_proyecto_ctrl_doc.BringToTop = TRUE
//			//Messagebox(tab_mnto.tp_mnto.dw_datos.title , "La ventana que está tratando de abrir ya se encuentra abierta", Exclamation!)
//			RETURN
//		END IF
//
//		IF (NOT isnull(ll_codigo) OR ll_codigo > 0) AND ll_swb1 > 0 THEN
//			lstr_arg_proy_seguimiento.arg_string[1] =	'VCPS1'
//			lstr_arg_proy_seguimiento.arg_string[2] =	String(ll_codigo)
//			lstr_arg_proy_seguimiento.arg_string[3] =	This.Object.c_abreviatur[Row]			
//			lstr_arg_proy_seguimiento.arg_string[4] =	String(This.Object.n_codclasepr[Row])
//			lstr_arg_proy_seguimiento.arg_long[1] = ll_tipodoccom
//			OpensheetWithParm(w_mnto_proyecto_ctrl_doc,lstr_arg_proy_seguimiento,W_PRINCIPAL,0,Original!)
//		END IF
	ll_indicador = this.object.indicador_ct[row]
	IF ll_indicador > 0 THEN
		ls_filename = this.object.file_ct[row]
		ls_archivo = ls_parametro + ls_filename
		f_abrir_file_adjunto(ls_archivo)
	ELSE
		Messagebox(tab_mnto.tp_mnto.dw_datos.title, "No existen documentos adjuntos para este proyecto.", Exclamation!)
	END IF

	CASE 'p_archivo2'
//		ll_codigo	= This.object.n_cproyecto[Row]
//		
//		ls_parametro = f_parametro(23)
//		IF ISNULL(ls_parametro) OR LEN(ls_parametro) = 0 OR NOT ISNUMBER(ls_parametro) THEN
//			ll_tipodoccom = 0
//		ELSE
//			ll_tipodoccom = long(ls_parametro)
//		END IF		
//		
//		SELECT COUNT(N_CPROYECTO) 
//		INTO :ll_swb1 
//		FROM GPO_DCTRLDOCS 
//		WHERE N_CPROYECTO = :ll_codigo
//		AND N_CTIPODOCCO = :ll_tipodoccom 
//		AND N_ESTADO = 1 
//		USING SQLCA;
//		
//		IF ISNULL(ll_swb1) OR ll_swb1 = 0 THEN
//			Messagebox(tab_mnto.tp_mnto.dw_datos.title , "No existen documentos adjuntos de tipo Resumen Ejecutivo para este proyecto.", Exclamation!)
//			RETURN
//		END IF
//		
//		IF isvalid(w_mnto_proyecto_ctrl_doc) THEN
//			w_mnto_proyecto_ctrl_doc.BringToTop = TRUE
//			//Messagebox(tab_mnto.tp_mnto.dw_datos.title , "La ventana que está tratando de abrir ya se encuentra abierta", Exclamation!)
//			RETURN
//		END IF
//		
//		IF (NOT isnull(ll_codigo) OR ll_codigo > 0) AND ll_swb1 > 0 THEN
//			lstr_arg_proy_seguimiento.arg_string[1] =	'VCPS2' 
//			lstr_arg_proy_seguimiento.arg_string[2] =	String(ll_codigo)
//			lstr_arg_proy_seguimiento.arg_string[3] =	This.Object.c_abreviatur[Row]			
//			lstr_arg_proy_seguimiento.arg_string[4] =	String(This.Object.n_codclasepr[Row])
//			lstr_arg_proy_seguimiento.arg_long[1] = ll_tipodoccom
//			OpensheetWithParm(w_mnto_proyecto_ctrl_doc,lstr_arg_proy_seguimiento,W_PRINCIPAL,0,Original!)
//		END IF
	ll_indicador = this.object.indicador_re[row]
	IF ll_indicador > 0 THEN
		ls_filename = this.object.file_re[row]
		ls_archivo = ls_parametro + ls_filename
		f_abrir_file_adjunto(ls_archivo)
	ELSE
		Messagebox(tab_mnto.tp_mnto.dw_datos.title, "No existen documentos adjuntos para este proyecto.", Exclamation!)
	END IF

	CASE 'p_sendemail'
		IF isvalid(w_edt_envio_email) THEN
			w_edt_envio_email.BringToTop = TRUE
			//Messagebox(tab_mnto.tp_mnto.dw_datos.title, "La ventana que está tratando de abrir ya se encuentra abierta.", Exclamation!)
			RETURN
		END IF
		
		ll_codigo	= This.object.n_cproyecto[Row]
		IF NOT isnull(ll_codigo) OR ll_codigo > 0 THEN
			lstr_arg_proy_seguimiento.arg_string[1] =	'VCPS3'
			lstr_arg_proy_seguimiento.arg_string[2] =	String(ll_codigo)
			lstr_arg_proy_seguimiento.arg_string[3] =	This.Object.c_abreviatur[Row]
			lstr_arg_proy_seguimiento.arg_string[4] =	String(This.Object.n_codclasepr[Row])
			OpensheetWithParm(w_edt_envio_email,lstr_arg_proy_seguimiento,W_PRINCIPAL,0,Original!)
		END IF	
	//-----------------------------------------------------------------------------------------------	
	// --- --- SED-FON-127 16.02.2023 --RSIS 30
	case 'p_mapa'
		
		SELECT C_VALOR 
		INTO :ls_direccion_web
		FROM GPO_PARAMETROS
		WHERE N_CPARAMETRO = 152
		AND N_ESTADO=1;

		SetPointer( HourGlass! )
		ls_Command = "open"
		ls_Dir = ""
		ls_Args = ""
		// ls_URL = ls_direccion_web + string(is_sumcon.l_nis) +'&token='
		ls_url = ls_direccion_web + '&token='
		
		DECLARE sp_url PROCEDURE FOR sgio.GET_URL_WITH_TOKEN@link_aguauser(:ls_URL);
		execute sp_url;
		fetch sp_url into :ls_mensaje;
		close sp_url;

			IF SQLCA.SQLCode <> 0 and SQLCA.SQLCode <> 100 THEN
				messagebox('Atención', 'No se puede obtener el link del GIS')
			ELSE
				ls_mensaje = ls_mensaje + "&query=ETAPAS%2CSGPO_COD_INTERNO%2C" + string(this.object.n_cproyecto[Row])
				RETURN ShellExecuteA(0,ls_Command, ls_mensaje, ls_Args, ls_Dir, 5 )
			END IF
			
			MessageBox("Mensaje","Codigo de Proyecto Inválido",Information!)
	//-----------------------------------------------------------------------------------------------	


END CHOOSE

IF ISNULL(row) OR row <= 0 THEN RETURN
ll_codigo	= This.object.n_cproyecto[Row]
il_codigo	= ll_codigo
//dw_exportamsproject.SetTransObject(SQLCA)
//dw_exportamsproject.Retrieve(ll_codigo)
//tab_mnto.tp_historial.dw_historial.Retrieve(ll_codigo)



end event

event dw_datos::retrieverow;call super::retrieverow;//Long	ll_nulo
//setnull(ll_nulo)
//if isnull(this.object.n_cestadopry[Row]) or this.object.n_cestadopry[Row] = 0 then this.object.n_cestadopry[Row] = ll_nulo
end event

type p_exportar from picture within tp_mnto
boolean visible = false
integer x = 37
integer y = 2656
integer width = 160
integer height = 112
boolean bringtotop = true
string picturename = "..\imagenes\excel.jpg"
boolean border = true
boolean focusrectangle = false
end type

event clicked;parent.triggerevent( 'ue_exportar')
end event

type tp_historial from userobject within tab_mnto
integer x = 18
integer y = 116
integer width = 5595
integer height = 2236
long backcolor = 15780518
string text = "Historial"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
string picturename = "DatePicker!"
long picturemaskcolor = 536870912
string powertiptext = "Historico de Cambios"
dw_historial dw_historial
end type

on tp_historial.create
this.dw_historial=create dw_historial
this.Control[]={this.dw_historial}
end on

on tp_historial.destroy
destroy(this.dw_historial)
end on

type dw_historial from datawindow within tp_historial
integer x = 18
integer y = 8
integer width = 5550
integer height = 2208
integer taborder = 20
string title = "none"
string dataobject = "dw_mto_proyectoseg_hist"
boolean hscrollbar = true
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event clicked;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento Clicked - Ordena de forma ASC y DESC las columnas de la bandeja
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String ls_name, ls_colname
String ls_orden
String ls_parametro
Long ll_codigo, ll_tipodoccom, ll_swb1
str_argumentos lstr_arg_proy_seguimiento

IF Not KeyDown(32) THEN
	//2017-10-25 : HAR - INI
	IF dwo.Type = "column" AND row <> 0 AND NOT IsNull(row) THEN
		il_rowsel_bandejap = row
	END IF
	//2017-10-25 : HAR - FIN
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
		//2017-10-25 : HAR - INI
		/*IF il_rowsel_bandejap <> 0 AND il_rowsel_bandejap <= Rowcount() THEN
			This.setrow(il_rowsel_bandejap)
			This.scrolltorow(il_rowsel_bandejap)
			This.SelectRow(0,False)
			This.SelectRow(il_rowsel_bandejap,True)
		END IF*/
		IF Rowcount() > 0 THEN
			This.setrow(1)
			This.scrolltorow(1)
			This.SelectRow(0,False)
			This.SelectRow(1,True)
		END IF		
		IF ISVALID(em_texto) THEN
			em_texto.Text = ""
			em_texto.Setfocus()
		END IF
		//2017-10-25 : HAR - FIN
		This.SetRedraw(True)
	END IF
END IF
end event

event rowfocuschanged;//Ilumina la fila actual
SelectRow(0,False)
SelectRow(GetRow(),True)
SetRedraw(True)
end event

type dw_filtro from datawindow within w_mnto_proyectoseguimiento
event type integer ue_dddw ( string ps_columna,  datawindowchild pdwc_object )
event ue_carga_filtro ( string ps_columna )
integer y = 28
integer width = 4014
integer height = 312
integer taborder = 30
boolean bringtotop = true
string title = "none"
string dataobject = "dw_ext_proyectoseguimiento_filtro"
boolean maxbox = true
boolean border = false
end type

event type integer ue_dddw(string ps_columna, datawindowchild pdwc_object);/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: 
Fecha		    					: 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String		ls_codigo, ls_codigo2
Long		li_return, ll_codclasepr, ll_codfasepr, ll_codetapa, ll_fila

datawindowchild ldwc_csituacion

THIS.ACcepttext( )
pdwc_object.SetTransObject(SQLCA)
Choose Case lower(ps_columna)
	Case 'codigo_tipo_inversion'
		li_return  = pdwc_object.Retrieve()
//		pdwc_object.InsertRow(0)
//		pdwc_object.SetItem(pdwc_object.RowCount(), 'N_CODCLASEPR', 0)
//		pdwc_object.SetItem(pdwc_object.RowCount(), 'C_ABRCLASEPR', '<TODOS...>')
		This.object.codigo_tipo_inversion[1] = 0
	Case 'codigo_fase'
		ls_codigo		= String(this.GetItemNumber(this.getrow(),'codigo_tipo_inversion') )
		if ls_codigo 	= '0' then
		    ls_codigo = ''
		end if
		pdwc_object.retrieve(ls_codigo)
		This.object.codigo_fase[1] = 0
	Case 'codigo_etapa'
		ls_codigo		= String(this.GetItemNumber(this.getrow(),'codigo_tipo_inversion') )
		ls_codigo2	= String(this.GetItemNumber(this.getrow(),'codigo_fase') )
		if ls_codigo = '0' then
			ls_codigo = ''
		end if
		if ls_codigo2 = '0' then
			ls_codigo2 = ''
		end if
		pdwc_object.retrieve(ls_codigo, ls_codigo2)
		This.object.codigo_etapa[1] = 0
	Case 'cod_tipo_programa'
		li_return  = pdwc_object.Retrieve()
		pdwc_object.InsertRow(0)
		pdwc_object.SetItem(pdwc_object.RowCount(), 'N_CODTIPPROG', 0)
		pdwc_object.SetItem(pdwc_object.RowCount(), 'C_DESTIPPROG', '<TODOS...>')
		This.object.cod_tipo_programa[1] = 0
	Case 'cod_situacion_proyecto'
		ll_codclasepr = dw_filtro.Object.codigo_tipo_inversion[this.getrow()]
		ll_codfasepr = dw_filtro.Object.codigo_fase[this.getrow()]
		ll_codetapa = dw_filtro.Object.codigo_etapa[this.getrow()]
		li_return  = pdwc_object.retrieve(ll_codclasepr, ll_codfasepr, ll_codetapa)
		ll_fila = pdwc_object.insertrow(1)
		pdwc_object.setitem(ll_fila,'n_csituacion',0)
		pdwc_object.setitem(ll_fila,'c_dsituacion','<TODOS...>')
		pdwc_object.setitem(ll_fila,'c_abreviatur','')
		dw_filtro.setitem(1,'cod_situacion_proyecto',0)
	Case 'codigo_distrito'
		li_return  = pdwc_object.Retrieve()
		pdwc_object.InsertRow(0)
		pdwc_object.SetItem(pdwc_object.RowCount(), 'NCODDISTRITO', 0)
		pdwc_object.SetItem(pdwc_object.RowCount(), 'VDESDISTRITO', '<TODOS...>')
		This.object.codigo_distrito[1] = 0
	End Choose
Return 1

end event

event ue_carga_filtro(string ps_columna);/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: 
Fecha		    					: 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String		ls_filtro, ls_cadena, ls_areas
this.accepttext( )
// Número
if lower(ps_columna) = 'codigo_tipo_inversion' then
	istr_proyecto.arg_integer[1]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_tipo_inversion')
end if
if lower(ps_columna) = 'codigo_fase' then
	istr_proyecto.arg_integer[2]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_fase')
end if	
if lower(ps_columna) = 'codigo_etapa' then	
	istr_proyecto.arg_integer[3]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_etapa')
end if	
if lower(ps_columna) = 'cod_tipo_programa' then	
	istr_proyecto.arg_integer[4]	=	this.getitemnumber( dw_filtro.getrow( ) , 'cod_tipo_programa')
end if	
if lower(ps_columna) = 'cod_situacion_proyecto' then	
	istr_proyecto.arg_integer[5]	=	this.getitemnumber( dw_filtro.getrow( ) , 'cod_situacion_proyecto')
end if	
		
// Texto
if lower(ps_columna) = 'proyecto' then	
	istr_proyecto.arg_string[1]	=	UPPER(TRIM(this.getitemString( dw_filtro.getrow( ) , 'proyecto')))	
End if
if lower(ps_columna) = 'centro_gestor' then	
	istr_proyecto.arg_string[2]	=	UPPER(TRIM(this.getitemString( dw_filtro.getrow( ) , 'centro_gestor')))	
End if
if lower(ps_columna) = 'codigo_snip_pmip' then	
	istr_proyecto.arg_string[3]	=	UPPER(TRIM(this.getitemString( dw_filtro.getrow( ) , 'codigo_snip_pmip')))	
End if
//SED-055 Inicio 
IF lower(ps_columna) = 'habilita_urbana' then  
istr_proyecto.arg_string[4]	=	UPPER(TRIM(this.getitemString( dw_filtro.getrow( ) , 'habilita_urbana')))	
End IF
//SED-055 Fin

// Armar Filtro
if istr_proyecto.arg_integer[1] > 0 then
	ls_filtro	=	ls_filtro + "n_codclasepr = " + string(istr_proyecto.arg_integer[1]	) + " and "
end if
if istr_proyecto.arg_integer[2] > 0 then
	ls_filtro	=	ls_filtro + "n_codfasepr = " + string(istr_proyecto.arg_integer[2]	) + " and "
end if
if istr_proyecto.arg_integer[3] > 0 then
	ls_filtro	=	ls_filtro + "n_codprocpr = " + string(istr_proyecto.arg_integer[3]) + " and "	
end if
if istr_proyecto.arg_integer[4] > 0 then
	ls_filtro	=	ls_filtro + "n_codtipprog = " + string(istr_proyecto.arg_integer[4]	) + " and "
end if
if istr_proyecto.arg_integer[5] > 0 then
	ls_filtro	=	ls_filtro + "n_csituacion = " + string(istr_proyecto.arg_integer[5]) + " and "	
end if

//if LEN(trim(istr_proyecto.arg_String[1])) > 0 then
//	ls_filtro	=	ls_filtro + "(UPPER(c_abreviatur) like'%" + istr_proyecto.arg_String[1] + "%') and "
//else
//	ls_filtro	=	ls_filtro + "(UPPER(c_abreviatur) like'" + istr_proyecto.arg_String[1] + "%') and "
//end if

if LEN(trim(istr_proyecto.arg_String[1])) > 0 then
	ls_cadena = "%" + istr_proyecto.arg_String[1] + "%"
//	ls_cadena = istr_proyecto.arg_String[1]
	if istr_proyecto.arg_integer[6] = 1 then
		ls_filtro	=	ls_filtro + "(UPPER(c_abreviatur) like'%" + istr_proyecto.arg_String[1] + "%') and "
	elseif istr_proyecto.arg_integer[6] = 2 then
		ls_filtro  = ls_filtro + "(UPPER(habilitacion) like'%" +  istr_proyecto.arg_String[1] + "%') and "
	elseif istr_proyecto.arg_integer[6] = 3 then
		SELECT listagg(SUBSTR(TO_CHAR(area.areas),1,3), ',  ') WITHIN GROUP (ORDER BY area.areas) INTO :ls_areas
	   FROM (SELECT
		TO_CHAR(NCODAREA)||'-'||UPPER(VDESCRIPCION)||' '||UPPER(VABREVIATURA) AREAS
		FROM AREA
		WHERE NINDICADOR = 0 AND NESTADO = 0 AND NCODAREA>101 AND NCODAREA<500 AND
		TO_CHAR(NCODAREA)||'-'||UPPER(VDESCRIPCION)||' '||UPPER(VABREVIATURA) like :ls_cadena) area;
		
		IF IsNull(ls_areas) THEN
			ls_filtro  = ls_filtro + "n_codequipo in (99999) and "
		ELSE
			ls_filtro  = ls_filtro + "n_codequipo in (" +  ls_areas + ") and "
	END IF
	end if
end if

if LEN(trim(istr_proyecto.arg_String[2])) > 0 then
	ls_filtro	=	ls_filtro + "(UPPER(centro_gestor) like'%" + istr_proyecto.arg_String[2] + "%') and "
else
	ls_filtro	=	ls_filtro + "(UPPER(centro_gestor) like'" + istr_proyecto.arg_String[2] + "%') and "	
end if 
if LEN(trim(istr_proyecto.arg_String[3])) > 0 then
//	ls_filtro	=	ls_filtro + "(UPPER(c_cproyecto2) like'%" + istr_proyecto.arg_String[3] + "%')"
	ls_filtro	=	ls_filtro + "(UPPER(c_cproyecto2) + UPPER(c_cordeninve) + STRING(n_cproyecto) like '%" + istr_proyecto.arg_String[3] + "%') and "
else
	ls_filtro	=	ls_filtro + "(UPPER(c_cproyecto2) like'" + istr_proyecto.arg_String[3] + "%') and "
end if

//SED-055 Inicio
IF LEN(trim(istr_proyecto.arg_String[4])) > 0 THEN
  ls_filtro  = ls_filtro + "(UPPER(habilitacion) like'%" +  istr_proyecto.arg_String[4] + "%') "
ELSE
   ls_filtro  = ls_filtro + "(UPPER(c_cproyecto2) like'" +  istr_proyecto.arg_String[4] + "%') "
END IF
//SED-055 Fin
if lower(Right(trim(ls_filtro), 3)) = 'and' then
	ls_filtro = MID( TRIM(ls_filtro),1, len(trim(ls_filtro)) - 3 )
end if

//tab_mnto.tp_mnto.dw_datos.setFilter("")
//tab_mnto.tp_mnto.dw_datos.filter( )
tab_mnto.tp_mnto.dw_datos.setFilter(ls_filtro)
tab_mnto.tp_mnto.dw_datos.filter( )


end event

event itemchanged;/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: 
Fecha		    					: 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Long ll_fila, ll_codclasepr, ll_codfasepr
String ls_dato

DataWindowChild	ldwc_obj
str_filter	lstr_limpiar_estruct

// Limpiar filtros considerados en el Botón Filtros
if UpperBound(istr_filter.campo) > 0 then
	tab_mnto.tp_mnto.dw_datos.SetFilter('')
	tab_mnto.tp_mnto.dw_datos.Filter()
	// Limpiamos la variable de Instancia para que no se envie ningún filtro a la ventana de filtro
	istr_filter = lstr_limpiar_estruct
	is_filtro	= ""
end if

This.accepttext( )
Choose Case GetcolumnName()
	Case 'codigo_tipo_inversion'
		This.Object.codigo_snip_pmip[row] = ""
//		If data = string(0) then	// 0: Todos  //MCZ 19.09.18 Comentado
//			This.Object.codigo_snip_pmip.Protect = 1  //MCZ 19.09.18 Comentado
//		else			//MCZ 19.09.18 Comentado
//			This.Object.codigo_snip_pmip.Protect = 0  //MCZ 19.09.18 Comentado
			this.setcolumn('codigo_snip_pmip')
//		End if  //MCZ 19.09.18 Comentado
		This.GetChild('codigo_fase', ldwc_obj)
		this.event ue_dddw('codigo_fase', ldwc_obj)
		This.GetChild('codigo_etapa', ldwc_obj)
		this.event ue_dddw('codigo_etapa',ldwc_obj)
		dw_filtro.Object.codigo_fase[1] 	= 0
		dw_filtro.Object.codigo_etapa[1] 	= 0
		istr_proyecto.arg_integer[2] = 0
		istr_proyecto.arg_integer[3] = 0
		istr_proyecto.arg_string[3]	= ""
		this.event ue_carga_filtro('codigo_tipo_inversion')
	Case 'codigo_fase'
		This.GetChild('codigo_etapa', ldwc_obj)
		this.event ue_dddw('codigo_etapa', ldwc_obj)
		dw_filtro.Object.codigo_etapa[1] 	= 0
		istr_proyecto.arg_integer[3] = 0
		this.event ue_carga_filtro('codigo_fase')
	Case 'codigo_etapa'
		dw_filtro.GetChild("cod_situacion_proyecto", ldwc_obj)
		this.event ue_dddw('cod_situacion_proyecto', ldwc_obj)
//		ldwc_csituacion.settransobject(SQLCA)
//		ldwc_csituacion.reset()
//		ll_codclasepr = dw_filtro.Object.codigo_tipo_inversion[1]
//		ll_codfasepr = dw_filtro.Object.codigo_fase[1]
//		ldwc_csituacion.retrieve(ll_codclasepr, ll_codfasepr, long(data))
//		ll_fila = ldwc_csituacion.insertrow(1)
//		ldwc_csituacion.setitem(ll_fila,'n_csituacion',0)
//		ldwc_csituacion.setitem(ll_fila,'c_dsituacion','SELECCIONAR...')
//		ldwc_csituacion.setitem(ll_fila,'c_abreviatur','')
		dw_filtro.setitem(1,'cod_situacion_proyecto',0)
		this.event ue_carga_filtro('cod_situacion_proyecto')

		istr_proyecto.arg_integer[3] = 0
		this.event ue_carga_filtro('codigo_etapa')
	Case 'cod_tipo_programa'
		istr_proyecto.arg_integer[4] = 0
		this.event ue_carga_filtro('cod_tipo_programa')
	Case 'cod_situacion_proyecto'
		istr_proyecto.arg_integer[5] = 0
		this.event ue_carga_filtro('cod_situacion_proyecto')
	Case 'campo_buscar'
		istr_proyecto.arg_integer[6] = long(data)
		this.setitem(1,'proyecto','')
		this.setcolumn('proyecto')
		this.setfocus()
//		this.event ue_carga_filtro('campo_buscar')
End Choose


end event

event editchanged;/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: 
Fecha		    					: 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		03-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

str_filter	lstr_limpiar_estruct

// Limpiar filtros considerados en el Botón Filtros
if UpperBound(istr_filter.campo) > 0 then
	tab_mnto.tp_mnto.dw_datos.SetFilter('')
	tab_mnto.tp_mnto.dw_datos.Filter()
	// Limpiamos la variable de Instancia para que no se envie ningún filtro a la ventana de filtro
	istr_filter = lstr_limpiar_estruct
	is_filtro	= ""
end if

this.accepttext( )

Choose Case GetcolumnName()
	Case 'proyecto'
		istr_proyecto.arg_string[1]	= ""
		this.event ue_carga_filtro('proyecto')
	Case 'centro_gestor'
		istr_proyecto.arg_string[2]	= ""
		this.event ue_carga_filtro('centro_gestor')
	Case 'codigo_snip_pmip'
		istr_proyecto.arg_string[1]	= ""
		istr_proyecto.arg_string[3]	= ""
		this.event ue_carga_filtro('codigo_snip_pmip')
//SED-055 Inicio
Case 'habilita_urbana'
	    istr_proyecto.arg_string[4]	= "" 
		this.event ue_carga_filtro('habilita_urbana')
//SED-055 Inicio
End Choose
end event

event constructor;/*
Descripción	: Recorre los campos del dw y carga los datachild
Argumentos	: adw_requestor: dw referencia que se desea cargar los datachild
Retorno		: 
					: cantidad de DropDownDataWindow cargados
					: -1 Error
--------------------------------------------------------------------------------------------------------------
Modificaciones
Id.	Persona	Fecha				Descripción
EGV			03-01-2018
--------------------------------------------------------------------------------------------------------------
*/

Long					ll_rc
Long 					ll_cnt
Long					ll_columncount, ll_fila
Long					ll_dddwcount
String 				ls_colname
String				ls_dddwdatacolumn
DataWindowChild	ldwc_obj

This.SetTransObject(SQLCA)

//datawindowchild ldwc_csituacion
//
////@JAGT 18/01/2018
//dw_filtro.GetChild("cod_situacion_proyecto", ldwc_csituacion)
//ldwc_csituacion.settransobject(SQLCA)
//ll_fila = ldwc_csituacion.insertrow(1)
//ldwc_csituacion.setitem(ll_fila,'n_csituacion',0)
//ldwc_csituacion.setitem(ll_fila,'c_dsituacion','SELECCIONAR...')
//ldwc_csituacion.setitem(ll_fila,'c_abreviatur','')

// Check required references.
If IsNull(This) or Not IsValid(This) Then Return -1

// Get the number of columns on the datawindow.
ll_columncount = Long (This.Describe("DataWindow.Column.Count")) 

// Loop around all columns.
FOR ll_cnt=1 TO ll_columncount
	
	// Get the current column name.
	ls_colname = This.Describe ( "#" + String ( ll_cnt ) + ".Name" )
	// Determine if the current column is a DropDownDataWindow.
	ls_dddwdatacolumn = This.Describe ( ls_colname + ".DDDW.DataColumn" )
	IF ls_dddwdatacolumn = "" OR ls_dddwdatacolumn = "?" or ls_dddwdatacolumn = "!" THEN
		// Not a DropDownDataWindow.
		CONTINUE
	ELSE
		// Get the Child reference.
		ll_rc = This.GetChild (ls_colname, ldwc_obj) 
		If ll_rc > 0 Then
			ll_rc = This.event ue_dddw (ls_colname, ldwc_obj)
			if ll_rc < 0 then return -1
			
			// Increment the DropDownDataWindow count.
			ll_dddwcount++			
		End If
	END IF 
NEXT 
 
Return ll_dddwcount

end event

type cb_limpiar from commandbutton within w_mnto_proyectoseguimiento
integer x = 4027
integer y = 60
integer width = 329
integer height = 124
integer taborder = 30
boolean bringtotop = true
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "LIMPIAR"
end type

event clicked;/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: 
Fecha		    					: 03-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		03-01-2018		Versión inicial
cguerra       13/09/2018		SED-055
--------------------------------------------------------------------------------------------------------------
*/

str_filter	lstr_limpiar_estruct

dw_filtro.event constructor()
dw_filtro.object.codigo_snip_pmip[dw_filtro.GetRow()] 	= ""
dw_filtro.object.proyecto[dw_filtro.GetRow()] 				= ""
dw_filtro.object.centro_gestor[dw_filtro.GetRow()] 		= ""
//SED-055 Inicio
dw_filtro.object.habilita_urbana[dw_filtro.GetRow()] 		= ""
//SED-055 Fin
istr_proyecto.arg_integer[1]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_tipo_inversion')
istr_proyecto.arg_integer[2]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_fase')	
istr_proyecto.arg_integer[3]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'codigo_etapa')	
istr_proyecto.arg_integer[4]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'cod_tipo_programa')	
istr_proyecto.arg_integer[5]	=	dw_filtro.GetItemNumber( dw_filtro.getrow( ) , 'cod_situacion_proyecto')	
istr_proyecto.arg_string[1]	=	""
istr_proyecto.arg_string[2]	=	""
istr_proyecto.arg_string[3]	=	""
//SED-055 Inicio
istr_proyecto.arg_string[4]	=	""
//SED-055 Fin
tab_mnto.tp_mnto.dw_datos.SetFilter('')
tab_mnto.tp_mnto.dw_datos.Filter()
tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)

// Limpiamos la variable de Instancia para que no se envie ningún filtro a la ventana de filtro
istr_filter = lstr_limpiar_estruct



end event

type cb_filtrar from commandbutton within w_mnto_proyectoseguimiento
integer x = 4800
integer y = 64
integer width = 594
integer height = 108
integer taborder = 30
boolean bringtotop = true
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "FILTROS ESPECIALES"
end type

event clicked;Parent.Triggerevent('ue_filtrar')
end event

type cb_1 from commandbutton within w_mnto_proyectoseguimiento
integer x = 4384
integer y = 64
integer width = 402
integer height = 108
integer taborder = 40
boolean bringtotop = true
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "RECUPERAR"
end type

event clicked;tab_mnto.tp_mnto.dw_datos.Retrieve()
tab_mnto.tp_historial.dw_historial.reset()
end event

type dw_exportamsproject from datawindow within w_mnto_proyectoseguimiento
boolean visible = false
integer x = 5083
integer y = 768
integer width = 1083
integer height = 172
integer taborder = 40
boolean bringtotop = true
string title = "none"
string dataobject = "dw_mnto_detactividad_exmsp"
boolean border = false
boolean livescroll = true
end type

type cb_exportactxmsp from commandbutton within w_mnto_proyectoseguimiento
integer x = 4037
integer y = 200
integer width = 1129
integer height = 108
integer taborder = 40
boolean bringtotop = true
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "EXPORTAR ACTIVIDADES PARA MS PROJECT"
end type

event clicked;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento clicked - Exportar DW
Fecha		    : 10-01-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		10-01-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Integer li_ret, li_rc, li_regsel
String ls_filename , ls_named , ls_path
Long ll_cod_proyecto

IF tab_mnto.tp_mnto.dw_datos.rowcount() = 0 THEN
	MessageBox(tab_mnto.tp_mnto.dw_datos.title,'No existen proyectos para realizar ésta acción.', exclamation!)
	RETURN
END IF

li_regsel = tab_mnto.tp_mnto.dw_datos.getselectedrow(0)
IF li_regsel = 0 OR ISNULL(li_regsel) THEN
	MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe seleccionar un proyecto para realizar ésta acción.', exclamation!)
	tab_mnto.tp_mnto.dw_datos.setfocus()
	RETURN
END IF

ll_cod_proyecto = tab_mnto.tp_mnto.dw_datos.getitemnumber(li_regsel,"n_cproyecto")
dw_exportamsproject.retrieve(ll_cod_proyecto)
IF dw_exportamsproject.rowcount() > 0 THEN
	li_rc = GetFileSaveName( "Exportar a Excel", ls_path, ls_named, "XLSX",  "Excel,*.xlsx" , "C:\", 32767)
	ls_filename = ls_path
	
	IF FileExists(ls_filename) THEN
		li_ret = MessageBox(gs_nom_sistema, "El nombre de archivo indicado ya existe, se sugiere cambiar de nombre o de carpeta de destino. ~nSi desea sobreescribirlo debe asegurarse de no tener el archivo abrierto.   ¿Desea sobreescribir el archivo indicado?",Question!, YesNo!)
		IF li_ret = 2 THEN
			RETURN
		END IF
	END IF
	li_ret =  0
	
	IF li_rc = 1 THEN
		li_ret = uf_save_dw_as_excel(dw_exportamsproject, ls_filename)
		IF li_ret = 1 THEN
			MessageBox(tab_mnto.tp_mnto.dw_datos.title, "Se exportó la información correctamente a excel.", Information!)
		ELSE
			MessageBox(tab_mnto.tp_mnto.dw_datos.title, "Existió un error al exportar la información a excel.", StopSign!)
		END IF
	END IF
ELSE
	MessageBox(tab_mnto.tp_mnto.dw_datos.title, "No existen actividades a exportar.", Exclamation!)
END IF
end event

type pb_expbandeja from picturebutton within w_mnto_proyectoseguimiento
integer x = 5184
integer y = 200
integer width = 146
integer height = 108
integer taborder = 50
boolean bringtotop = true
integer textsize = -10
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string picturename = "imagenes\excel.jpg"
alignment htextalign = left!
string powertiptext = "Exportar Lista de Proyectos a Excel"
end type

event clicked;w_mnto_proyectoseguimiento.triggerevent( 'ue_exportar')
end event

type dw_areas_activas from datawindow within w_mnto_proyectoseguimiento
boolean visible = false
integer x = 5454
integer y = 56
integer width = 238
integer height = 132
integer taborder = 40
boolean bringtotop = true
string title = "none"
string dataobject = "dw_dddw_areas_activas"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

