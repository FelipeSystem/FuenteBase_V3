$PBExportHeader$w_mnto_proyecto.srw
$PBExportComments$Mantenimiento a la Tabla de sucursales
forward
global type w_mnto_proyecto from w_base_mnto
end type
type dw_filtro from datawindow within w_mnto_proyecto
end type
type dw_1 from datawindow within w_mnto_proyecto
end type
type dw_2 from datawindow within w_mnto_proyecto
end type
type cb_1 from commandbutton within w_mnto_proyecto
end type
end forward

global type w_mnto_proyecto from w_base_mnto
integer width = 5070
integer height = 2356
long backcolor = 15780518
integer unitsperline = 2
integer unitspercolumn = 2
boolean clientedge = false
boolean center = true
dw_filtro dw_filtro
dw_1 dw_1
dw_2 dw_2
cb_1 cb_1
end type
global w_mnto_proyecto w_mnto_proyecto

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
	 w_preview 		iw_preview
		  String 		is_sort
		  Long il_totdocnew, il_totdocold
end variables

forward prototypes
public function integer wf_integridad_referencial (string ps_tabla, string ps_columna, long pl_codigo, string ps_evento)
end prototypes

public function integer wf_integridad_referencial (string ps_tabla, string ps_columna, long pl_codigo, string ps_evento);String ls_valor_retorno = space(5)
String ls_msg = space(250)
String	ls_evento
Long	ll_count
			
if ps_evento = 'I' then 	// I = Inactivar
	ls_evento = 'INACTIVAR'
	
	SELECT nvl(COUNT(N_CODDETPMO),0) into :ll_count	//COUNT(D.N_CODVERSION)
	FROM GPO_DETPMO 
	WHERE N_CPROYECTO = :pl_codigo AND N_ESTADO = 1;
	//--D.N_TIPOPMO||D.N_ANIOPMO||D.N_CODVERSION <> 220181 AND
	IF ll_count > 0 THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede ' + ls_evento +', se encuentra referenciado en el proceso de Seguimiento Programación.', exclamation!)
		Return -1
	end if
	return 0
else							// B = Borrar
	ls_evento = 'BORRAR'
	SQLCA.PKG_USP_VAL_INTEGRIDAD_REFERENCIAL(ps_tabla, ps_columna, pl_codigo, ls_valor_retorno, ls_msg)
	if trim(ls_valor_retorno)  	= "" then	ls_valor_retorno 	=	string(SQLCA.sqlcode)
	if trim(ls_msg)   			= "" then	ls_msg 				=	SQLCA.sqlerrtext
	
	IF trim(ls_valor_retorno) =  '2' THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede ' + ls_evento +', se encuentra referenciado por: ~r' + trim(ls_msg), exclamation!)
		Return -1
	elseif sqlca.sqlcode = -1 then
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Inconvenientes al validar la INTEGRIDAD REFERENCIAL ' + " : ~r'" + trim(ls_msg), Stopsign!)
		return -1
	else
		return 0
	END IF	
end if


end function

on w_mnto_proyecto.create
int iCurrent
call super::create
this.dw_filtro=create dw_filtro
this.dw_1=create dw_1
this.dw_2=create dw_2
this.cb_1=create cb_1
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_filtro
this.Control[iCurrent+2]=this.dw_1
this.Control[iCurrent+3]=this.dw_2
this.Control[iCurrent+4]=this.cb_1
end on

on w_mnto_proyecto.destroy
call super::destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.dw_filtro)
destroy(this.dw_1)
destroy(this.dw_2)
destroy(this.cb_1)
end on

event open;/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: Evento Open - Inicializar los obejtos y variables de instancia o comunes
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
f_habilita_opciones('N') 

String 	ls_opcion
Integer 	li_pos

This.Title		='Mantenimiento de Proyectos'
This.x=0
This.y=0
tab_mnto.tp_mnto.text	='Proyectos'

ls_opcion = Message.StringParm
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

This.width = ll_Width - 270
This.height = ll_Height - 250

tab_mnto.width = width - 50 
tab_mnto.height = height - 400
tab_mnto.tp_mnto.dw_datos.width = width - 150
//tab_mnto.tp_mnto.dw_filtro.width = width - 120
tab_mnto.tp_mnto.dw_datos.height = height - tab_mnto.tp_mnto.dw_datos.y - 580
//Redimensionamiento de ventana - FIN

//ls_opcion 	= Message.StringParm
////asigna el código del módulo
//li_pos 		= POS(ls_opcion,'_')
//is_sistema 	= mid(ls_opcion,li_pos + 1 ,2)
//ls_opcion 	= left(ls_opcion,li_pos - 1)
//
//is_tipo_acceso = "M"
//IF is_tipo_acceso = 'C' THEN
//	m_base_mnto.m_registro.m_nuevo.Enabled		= False
//	m_base_mnto.m_registro.m_activar.Enabled	= false
//	m_base_mnto.m_registro.m_anular.Enabled	= false
//END IF

dw_filtro.insertrow(0)
dw_filtro.event ue_dddw('open') 
dw_filtro.event ue_carga_filtro('open')

istr_proyecto.arg_integer[1]	=	dw_filtro.getitemnumber( dw_filtro.getrow( ) , 'codigo_tipo_inversion')
istr_proyecto.arg_integer[2]	=	dw_filtro.getitemnumber( dw_filtro.getrow( ) , 'codigo_fase')	
istr_proyecto.arg_integer[3]	=	dw_filtro.getitemnumber( dw_filtro.getrow( ) , 'codigo_etapa')	
istr_proyecto.arg_integer[4]	=	dw_filtro.getitemnumber( dw_filtro.getrow( ) , 'codigo_equipo')

tab_mnto.tp_mnto.dw_datos.SetFocus()

dw_1.settransobject(SQLCA)
dw_2.settransobject(SQLCA)
il_totdocnew = dw_1.retrieve()
il_totdocold = dw_2.retrieve()
integer ln_valor 

end event

event ue_preliminar;call super::ue_preliminar;/*
Autor		    : E. Gaspar Vargas
Descripción / Objetivo : Evento Preliminar - Para realizar la visualización del reporte del catalogo actual en la ventana de vista de reportes
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN
	iuo_previo.is_dataobject='dw_rpt_proyecto'
	
	OpenSheetWithParm(iw_preview,iuo_previo,W_PRINCIPAL,0,Original!)

END IF
end event

event ue_modificar;call super::ue_modificar;/*
Autor		    					: E. Gaspar Vargas
Descripción / Objetivo 	: Evento Modificar - Para realizar la modificación del registro seleccionado llamando a la ventana de edición
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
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
	
	//	ll_valor = f_validar_perfil(ll_codigo) //*SED-FON-127 18.01.2023*
	//	ll_valor = f_validar_area_usuproy(ll_codigo) //*SED-FON-127 26.01.2023*
	
	//SED-FON-127 14.04.2023
	//--inicio
	IF  li_estado =  1 then //*SED-FON-127 18.01.2023*
		ll_valor = f_obtiene_equipoxusuario(gs_cod_usuario,ll_codigo)   //*SED-FON-127 30.01.2023*
		IF ll_valor < 1 THEN
			OpensheetWithParm(w_edt_proyecto,'MS'+ls_fila+string(ll_codigo),W_PRINCIPAL,0,Original!)   //SED-FON-127 14.04.2023
		ELSE
			OpensheetWithParm(w_edt_proyecto,'M'+iS_Tipo_Acceso+ls_fila+string(ll_codigo),W_PRINCIPAL,0,Original!)
		END IF
	ELSE //SED_FON127 
			OpensheetWithParm(w_edt_proyecto,'MC'+ls_fila+string(ll_codigo),W_PRINCIPAL,0,Original!)
	END IF 		
	//--fin
	w_edt_proyecto.is_nombremenu = is_nombremenu


END IF


end event

event ue_borrar;call super::ue_borrar;/*
Autor		    					: Edson Gaspar Vargas.
Descripción / Objetivo 	: Evento Borrar - Para realizar la eliminación lógica del registro seleccionado
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Long		LL_Fila
String 	ls_pi_a_usumod
String 	ls_pi_a_nomprg
Integer	li_pi_n_estado
Long 		ll_pi_n_cproyecto
String 	ls_po_valor_retorno  = Space(5)
String 	ls_po_msg_retorno = Space(250)
String		ls_tabla = 'GPO_PROYECTO'
String		ls_columna = 'n_cproyecto'

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN
				LL_Fila	= tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_pi_n_cproyecto	= tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_cproyecto')
	li_pi_n_estado 		= tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_estado')
	ls_pi_a_nomprg 	= Upper(This.ClassName())
	ls_pi_a_usumod 	= gs_cod_usuario
	
	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Desea borrar el registro?',Question!,YesNo!) = 1 THEN

		IF  Isvalid(w_edt_proyecto) THEN
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe cerrar la ventana de edición~npara borrar el registro.', Exclamation!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
	
		// Validar Integridad referencial
		if wf_integridad_referencial(ls_tabla, ls_columna , ll_pi_n_cproyecto, 'B') = -1 then
			Return
		end if
		
		li_pi_n_estado = 2
		SQLCA.PKG_USP_DEL_PROYECTO(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ls_po_valor_retorno, ls_po_msg_retorno) 
		
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno)   = "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF sqlca.sqlcode = -1 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede borrar por error en el proceso~rUSP_DEL_PROYECTO '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se Borró el registro correctamente.', Information!)
		
	END IF
END IF
end event

event ue_adicionar;call super::ue_adicionar;/*
Autor		    : Edson Gaspar V.
Descripción / Objetivo : Evento Adicionar - Llamar a ventana de edición de nuevos registros para la entidad Fase del Proyecto
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Long ll_Fila
String ls_codigo

ll_Fila=tab_mnto.tp_mnto.dw_datos.GetRow()

OpensheetWithParm(w_edt_proyecto,'A'+is_tipo_acceso+ls_codigo,W_PRINCIPAL,0,Original!)
w_edt_proyecto.is_nombremenu = is_nombremenu
end event

event ue_activar;call super::ue_activar;/*
Autor		    					: Edson Gaspar V.
Descripción / Objetivo 	: Evento Activar - Para realizar la activación lógica del registro seleccionado
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Long 		LL_Fila
Integer 	li_pi_n_estado
string 	ls_pi_a_usumod
string 	ls_pi_a_nomprg
long 		ll_pi_n_cproyecto
string 	ls_po_valor_retorno = Space(5)
string 	ls_po_msg_retorno = Space(250)

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN
	LL_Fila=tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_pi_n_cproyecto	=tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_cproyecto')
	li_pi_n_estado 		= tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_estado')
	ls_pi_a_nomprg 	= this.classname( )
	ls_pi_a_usumod 	= gs_cod_usuario
	
	IF li_pi_n_estado = 1 then
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro figura con estado "ACTIVO"', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Desea Activar el dato seleccionado?',Question!,YesNo!) = 1 THEN
		IF  Isvalid(w_edt_proyecto) THEN 
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede Activar, deberá primero cerrar la ventana de Actualización!', Exclamation!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
	
		li_pi_n_estado = 1
		SQLCA.PKG_USP_DEL_PROYECTO(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ls_po_valor_retorno, ls_po_msg_retorno) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF sqlca.sqlcode =-1 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede Activar por error en el proceso~rUSP_DEL_PROYECTO '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se Activó el registro correctamente.', Information!)
		
	END IF
END IF
end event

event ue_anular;call super::ue_anular;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento Anular - Para realizar la anulación lógica del registro seleccionado
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Long 		LL_Fila
String 	ls_pi_a_usumod
String 	ls_pi_a_nomprg
Integer 	li_pi_n_estado
Long 		ll_pi_n_cproyecto
String 	ls_po_valor_retorno  = Space(5)
String 	ls_po_msg_retorno = Space(250)
String		ls_tabla = 'GPO_PROYECTO'
String		ls_columna = 'n_cproyecto'

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN
				LL_Fila	= tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_pi_n_cproyecto	= tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_cproyecto')
	li_pi_n_estado 		= tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila,'n_estado')
	ls_pi_a_nomprg 	= Upper(This.ClassName())
	ls_pi_a_usumod 	= gs_cod_usuario
	
	IF li_pi_n_estado = 0 then
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro figura con estado "INACTIVO".', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF
	
	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Desea Inactivar el registro?',Question!,YesNo!) = 1 THEN

		IF  Isvalid(w_edt_proyecto) THEN 
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe cerrar la ventana de edición~npara Inactivar el registro.', Exclamation!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF

		// Validar Integridad referencial
		if wf_integridad_referencial(ls_tabla, ls_columna, ll_pi_n_cproyecto, 'I') = -1 then
			Return
		end if
		
		li_pi_n_estado = 0
		SQLCA.PKG_USP_DEL_PROYECTO(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ls_po_valor_retorno, ls_po_msg_retorno) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF sqlca.sqlcode = -1 or integer(ls_po_valor_retorno) < 0  THEN
			ROLLBACK USING SQLCA;
		     MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede Inactivar por error en el proceso~rUSP_DEL_PROYECTO '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se Inactivó el registro correctamente.', Information!)

	END IF
END IF
end event

event close;call super::close;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento Close - Validar objeto (iw_preview = reporte) instanciado para poder cerrarlo
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

If IsValid(iw_preview) then
	close(iw_preview)
End if
If IsValid(w_edt_proyecto) then
	w_edt_proyecto.ib_close = true
	close(w_edt_proyecto)
End if

end event

event ue_recuperar;call super::ue_recuperar;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento ue_recuperar - Ordenamiento de los registros según el campo indicado
Fecha		    					: 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
dw_filtro.event ue_carga_filtro('open')
tab_mnto.tp_mnto.dw_datos.SetFilter('')
tab_mnto.tp_mnto.dw_datos.Filter()
tab_mnto.tp_mnto.dw_datos.SetSort("n_cproyecto ASC")
tab_mnto.tp_mnto.dw_datos.Sort()
end event

event resize;//environment le_env
//Long		ll_screenHeight, ll_screenWidth
//
//GetEnvironment(le_env)
//ll_screenWidth		= PixelsToUnits(le_env.ScreenWidth,YPixelsToUnits!)
//ll_screenHeight		= PixelsToUnits(le_env.ScreenHeight,YPixelsToUnits!)
//
//this.height	 = ll_screenHeight - 800
//this.width	 = ll_screenWidth - 60
//tab_mnto.height = this.height - 500
//tab_mnto.tp_mnto.dw_datos.height = tab_mnto.height - 180

end event

type st_error_busqueda from w_base_mnto`st_error_busqueda within w_mnto_proyecto
end type

type dw_reporte from w_base_mnto`dw_reporte within w_mnto_proyecto
integer x = 2743
integer y = 0
integer width = 1134
integer height = 128
string dataobject = "dw_rpt_proyecto"
end type

type pb_find from w_base_mnto`pb_find within w_mnto_proyecto
boolean visible = false
integer x = 1755
integer y = 2016
end type

type em_texto from w_base_mnto`em_texto within w_mnto_proyecto
boolean visible = false
integer x = 622
integer y = 2016
integer width = 1102
string mask = "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
end type

type st_1 from w_base_mnto`st_1 within w_mnto_proyecto
boolean visible = false
integer x = 183
integer y = 2016
end type

type tab_mnto from w_base_mnto`tab_mnto within w_mnto_proyecto
integer y = 352
integer width = 4937
integer height = 1792
long backcolor = 15780518
end type

on tab_mnto.create
call super::create
this.Control[]={this.tp_mnto}
end on

on tab_mnto.destroy
call super::destroy
end on

type tp_mnto from w_base_mnto`tp_mnto within tab_mnto
integer y = 116
integer width = 4901
integer height = 1660
long backcolor = 15780518
string picturename = "Form!"
long picturemaskcolor = 1073741824
string powertiptext = "Sucursales"
end type

type dw_datos from w_base_mnto`dw_datos within tp_mnto
integer x = 18
integer y = 16
integer width = 4864
integer height = 1600
string title = "Bandeja de Proyectos"
string dataobject = "dw_mto_proyecto"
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
IF dwo.Type = "column" THEN
	w_mnto_proyecto.TriggerEvent('ue_modificar')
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

IF Not KeyDown(32) THEN
	IF dwo.Type = "text" THEN
		ls_colname = is_order + "_t.Color = '8388608'"         //Color navy anterior
		This.Modify(ls_colname)
		dwo.Color = RGB(173, 68, 25)								    //Color naranja nuevo
		ls_name = dwo.Name
		ls_name = Left(ls_name, Len(ls_name) - 2)
		IF ls_name = is_order THEN
			IF is_sort = " A" THEN is_sort = " D" ELSE is_sort = " A"
		ELSE
			ls_orden = trim(This.Object.DataWindow.Table.Sort)
					if ls_orden = '?' then
							is_sort = " A"
					else
						is_sort = f_entregar_orden(ls_orden, ls_name)
							if is_sort = '' then
									is_sort = " A"
							 else
								IF is_sort = " A" THEN is_sort = " D" ELSE is_sort = " A"
							 end if
				  	end if
		END IF
		is_order = ls_name

		If This.Describe(ls_name + ".dddw.name") = '?' Then
			This.SetSort(ls_name + is_sort)
		Else
			This.SetSort("lookupdisplay(" + ls_name + ") " + is_sort)
		End If
	
	  This.SetRedraw(False)
	  This.Sort()
	  This.SetRedraw(True)
	END IF
END IF
end event

type dw_filtro from datawindow within w_mnto_proyecto
event type integer ue_dddw ( string ps_columna )
event ue_carga_filtro ( string ps_columna )
integer x = 37
integer y = 32
integer width = 4608
integer height = 288
integer taborder = 30
boolean bringtotop = true
string title = "none"
string dataobject = "dw_ext_proyecto_filtro"
boolean border = false
boolean livescroll = true
end type

event type integer ue_dddw(string ps_columna);DataWindowChild	ldwc_objeto
String		ls_codigo, ls_codigo2

THIS.ACcepttext( )
Choose case lower(ps_columna)
	Case 'open'	
		dw_filtro.getchild( 'codigo_tipo_inversion', ldwc_objeto)
		ldwc_objeto.settransobject( sqlca)
		ldwc_objeto.retrieve( )
//		ldwc_objeto.insertrow(0)
//		ldwc_objeto.setitem( ldwc_objeto.rowcount( ) , 'N_CODCLASEPR', 0)
//		ldwc_objeto.setitem( ldwc_objeto.rowcount( ) , 'C_ABRCLASEPR', '<TODOS...>')
		
		dw_filtro.getchild( 'codigo_fase', ldwc_objeto)
		ldwc_objeto.settransobject( sqlca)
		ldwc_objeto.retrieve('')
		
		dw_filtro.getchild( 'codigo_etapa', ldwc_objeto)
		ldwc_objeto.settransobject( sqlca)
		ldwc_objeto.retrieve('','')
		
		dw_filtro.getchild( 'codigo_equipo', ldwc_objeto)
		ldwc_objeto.settransobject( sqlca)
		ldwc_objeto.retrieve()
		
	Case 'codigo_tipo_inversion'
		ls_codigo		= string(this.getitemnumber(this.getrow(),'codigo_tipo_inversion') )
		if ls_codigo = '0' then
			ls_codigo = '%'
			dw_filtro.Object.codigo_fase[1] 	= 0
			dw_filtro.getchild( 'codigo_fase', ldwc_objeto)
			ldwc_objeto.settransobject( sqlca)
			ldwc_objeto.retrieve('')
		else
			dw_filtro.getchild( 'codigo_fase', ldwc_objeto)
			ldwc_objeto.settransobject( sqlca)
			ldwc_objeto.retrieve(ls_codigo)
		end if
		
	Case 'codigo_fase'
		ls_codigo		= string(this.getitemnumber(this.getrow(),'codigo_tipo_inversion') )
		ls_codigo2	= string(this.getitemnumber(this.getrow(),'codigo_fase') )
		dw_filtro.getchild( 'codigo_etapa', ldwc_objeto)
		ldwc_objeto.settransobject( sqlca)
		if ls_codigo = '0' then
			ls_codigo = ''
		end if
		if ls_codigo2 = '0' then
			ls_codigo2 = ''
			ldwc_objeto.reset( )
		end if
		ldwc_objeto.retrieve(ls_codigo, ls_codigo2)
End Choose

Return 1

end event

event ue_carga_filtro(string ps_columna);String		ls_filtro		
this.accepttext( )
// Según el tipo de argumento asignamos a las variables de instancia sus valores respectivos, para su reutilización
// Almacenamos los datos seleccionados dentro de la estructura "istr_proyecto"
if lower(ps_columna) = 'open' then
	dw_filtro.Object.codigo_tipo_inversion[1] 	= 0
	dw_filtro.Object.codigo_fase[1] 				= 0
	dw_filtro.Object.codigo_etapa[1] 				= 0
	dw_filtro.Object.codigo_equipo[1] 			= 0
	dw_filtro.Object.proyecto[1] 					= ""
	return
elseif lower(ps_columna) = 'codigo_tipo_inversion' then
	istr_proyecto.arg_integer[1]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_tipo_inversion')
elseif lower(ps_columna) = 'codigo_fase' then
	istr_proyecto.arg_integer[2]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_fase')	
elseif lower(ps_columna) = 'codigo_etapa' then	
//	istr_proyecto.arg_integer[3]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_etapa')	
	istr_proyecto.arg_integer[3]	=	this.object.codigo_etapa[dw_filtro.getrow( )]	
elseif lower(ps_columna) = 'codigo_equipo' then	
	istr_proyecto.arg_integer[4]	=	this.object.codigo_equipo[dw_filtro.getrow( )]	
elseif lower(ps_columna) = 'nombre_corto' then	
	istr_proyecto.arg_string[1]	=	UPPER(TRIM(this.getitemString( dw_filtro.getrow( ) , 'proyecto')))	
End if
// Armamos el filtro según los datos seleccionados 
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
	ls_filtro	=	ls_filtro + "n_codequipo = " + string(istr_proyecto.arg_integer[4]) + " and "	
end if
if upperbound(istr_proyecto.arg_String[]) > 0 then
	if len(trim( istr_proyecto.arg_String[1])) > 0 then
		ls_filtro	=	ls_filtro + "UPPER(nombre_corto) like'%" + istr_proyecto.arg_String[1] + "%'"
	else
		ls_filtro	=	ls_filtro + "UPPER(nombre_corto) like'" + istr_proyecto.arg_String[1] + "%'"
	end if
end if

if lower(Right(trim(ls_filtro), 3)) = 'and' then
	ls_filtro = MID( TRIM(ls_filtro),1, len(trim(ls_filtro)) - 3 )
end if

tab_mnto.tp_mnto.dw_datos.setFilter("")
tab_mnto.tp_mnto.dw_datos.filter( )
tab_mnto.tp_mnto.dw_datos.setFilter(ls_filtro)
tab_mnto.tp_mnto.dw_datos.filter( )


end event

event itemchanged;this.accepttext( )
Choose Case GetcolumnName()
	Case 'codigo_tipo_inversion'
		this.event ue_dddw('codigo_tipo_inversion')
		dw_filtro.Object.codigo_fase[1] 	= 0
		dw_filtro.Object.codigo_etapa[1] 	= 0
		istr_proyecto.arg_integer[2] = 0
		istr_proyecto.arg_integer[3] = 0
		this.event ue_dddw('codigo_fase')
		
		this.event ue_carga_filtro('codigo_tipo_inversion')
	Case 'codigo_fase'
		this.event ue_dddw('codigo_fase')
		dw_filtro.Object.codigo_etapa[1] 	= 0
		istr_proyecto.arg_integer[3] = 0
		this.event ue_carga_filtro('codigo_fase')
	Case 'codigo_etapa'
		this.event ue_carga_filtro('codigo_etapa')
	Case 'codigo_equipo'
		this.event ue_carga_filtro('codigo_equipo')
End Choose


end event

event editchanged;this.accepttext( )
Choose Case GetcolumnName()
	Case 'proyecto'
		istr_proyecto.arg_string[1] = ""
		this.event ue_carga_filtro('nombre_corto')
End Choose
end event

type dw_1 from datawindow within w_mnto_proyecto
boolean visible = false
integer x = 4654
integer y = 28
integer width = 137
integer height = 92
integer taborder = 40
boolean bringtotop = true
string title = "none"
string dataobject = "xd_tempo1"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type dw_2 from datawindow within w_mnto_proyecto
boolean visible = false
integer x = 4896
integer y = 24
integer width = 128
integer height = 100
integer taborder = 40
boolean bringtotop = true
string title = "none"
string dataobject = "xd_tempo2"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type cb_1 from commandbutton within w_mnto_proyecto
boolean visible = false
integer x = 4645
integer y = 184
integer width = 402
integer height = 112
integer taborder = 40
boolean bringtotop = true
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Upd"
end type

event clicked;
Long ll_corr, ll_acc, i, ll_existe, ll_etapa

FOR i = 1 TO il_totdocnew
	ll_corr = dw_1.getitemnumber(i,"n_cproyecto")
	ll_acc = dw_1.getitemnumber(i,"n_citemdetp")
	
	ll_existe = dw_2.find("ncenprocedencia = " + string(ll_corr) + " and nultimovalor = " + string(ll_acc), 1, il_totdocold)
	
	IF ll_existe > 0 THEN
		ll_etapa = dw_2.getitemnumber(ll_existe,"ncodsistema")
		dw_1.setitem(i,"n_codfasepr",1)
		dw_1.setitem(i,"n_codprocpr",ll_etapa)
	END IF
NEXT

dw_1.update()

end event

