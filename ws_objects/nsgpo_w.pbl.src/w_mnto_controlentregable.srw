$PBExportHeader$w_mnto_controlentregable.srw
$PBExportComments$Mantenimiento a la Tabla de sucursales
forward
global type w_mnto_controlentregable from w_base_mnto
end type
type dw_filtro from datawindow within tp_mnto
end type
end forward

global type w_mnto_controlentregable from w_base_mnto
integer width = 4453
integer height = 2416
long backcolor = 15780518
boolean clientedge = false
boolean center = true
end type
global w_mnto_controlentregable w_mnto_controlentregable

type variables
w_edt_controlentregable iw_detalle
w_preview iw_preview
Long il_n_cproyecto,il_N_CITEMDETP
String is_sort,is_desproy
end variables

forward prototypes
public function integer wf_integridad_referencial (long pi_n_pridato, long pi_n_segdato, long pi_n_terdato)
public subroutine wf_validacionprevia (integer pi_accion)
end prototypes

public function integer wf_integridad_referencial (long pi_n_pridato, long pi_n_segdato, long pi_n_terdato);String ls_po_valor_retorno = space(5)
String ls_po_msg_retorno = space(250)

SQLCA.PKG_USP_VAL_INTEG_REF('GPO_DEXACTIVIDAD', 'N_CPROYECTO', 'N_CITEMDETP' , 'N_CITEMDETDA', pi_n_pridato, pi_n_segdato, pi_n_terdato, ls_po_valor_retorno, ls_po_msg_retorno)
if trim(ls_po_valor_retorno)  	= "" then	ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
if trim(ls_po_msg_retorno)   	= "" then	ls_po_msg_retorno 				=	SQLCA.sqlerrtext

IF  trim(ls_po_valor_retorno) =  '2' THEN
	MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede Anular/Eliminar físicamente por INTEGRIDAD REFERENCIAL ' &
																		+' en otros procesos :~r' + trim(ls_po_msg_retorno), Stopsign!)
	Return -1
elseif sqlca.sqlcode = -1 then
	MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Inconvenientes al validar la INTEGRIDAD REFERENCIAL ~r' + " : " + trim(ls_po_msg_retorno), Stopsign!)
	return -1
else
	return 0
END IF

end function

public subroutine wf_validacionprevia (integer pi_accion);/*
Autor		    : Eduardo Galicia P.
Descripción / Objetivo : Funcion para validaciones previas antes de abrir ventana edicion
Fecha		    : 24-10-2017
--------------------------------------------------------------------------------------------------------------
Parametros Nuevos:
1: Adicionar
2: Modificar
3: Anular
4: Filtrar
5: Recuperar
6: Exportar
7: Preliminar/Vista Previa
8: Borrar/Eliminar
9: Activar

Parametros Olds:
1: Adicionar
2: Anular
3: Borrar/Eliminar
4: Activar
5: Modificar
6: Recuperar
7: Exportar
8: Filtrar
9: Preliminar/Vista Previa

Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		24-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila
Integer li_ind

//tab_mnto.tp_mnto.dw_filtro.accepttext( )

IF ( pi_accion = 1 OR pi_accion = 2 OR pi_accion = 3 OR pi_accion = 4 OR pi_accion = 5 OR pi_accion = 6 OR pi_accion = 7 OR pi_accion = 8 OR pi_accion = 9) THEN
	IF ISNULL(tab_mnto.tp_mnto.dw_filtro.object.n_cproyecto[1]) THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe seleccionar el proyecto.', exclamation!)
		il_retvalidacion = -1
		RETURN
	END IF
ELSEIF ( pi_accion = 1 OR pi_accion = 2 OR pi_accion = 3 OR pi_accion = 4 OR pi_accion = 5 OR pi_accion = 6 OR pi_accion = 7 OR pi_accion = 8 OR pi_accion = 9) THEN
	IF tab_mnto.tp_mnto.dw_datos.rowcount( ) = 0 THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'No se encontraron registros.',Exclamation!)
		il_retvalidacion = -1
		RETURN
	END IF
ELSEIF  ( pi_accion = 3 OR pi_accion = 8 OR pi_accion = 9 ) AND NOT ISNULL(tab_mnto.tp_mnto.dw_filtro.object.n_cproyecto[1]) THEN
	// Validar seleccion
	FOR ll_fila =1 TO tab_mnto.tp_mnto.dw_datos.rowcount()
		IF tab_mnto.tp_mnto.dw_datos.isselected(ll_fila) THEN li_ind = 1
	NEXT
	IF li_ind = 0 THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe seleccionar un registro.', exclamation!)
		il_retvalidacion = -1
		RETURN
	END IF
END IF
end subroutine

on w_mnto_controlentregable.create
int iCurrent
call super::create
end on

on w_mnto_controlentregable.destroy
call super::destroy
if IsValid(MenuID) then destroy(MenuID)
end on

event open;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Open - Inicializar los objetos y variables de instancia
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
f_habilita_opciones('N')

String 	ls_opcion
Integer 	li_pos

il_tipoventana = 2
iS_Order=tab_mnto.tp_mnto.dw_datos.Describe("#1.Name")
tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)

This.Title='Mantenimiento Entregables por Actividad'
This.x=0
This.y=0
st_error_busqueda.x = st_1.x
st_error_busqueda.y = st_1.y - 84
tab_mnto.tp_mnto.text='Detalle Entregables por Actividad'

ls_opcion = Message.StringParm
is_nombremenu = ls_opcion
f_habilita_acciones_menu(is_nombremenu, is_tipo_acceso)

//Redimensionamiento de ventana - INI
Long ll_Height, ll_Width 
ll_Height = w_principal.WorkSpaceHeight()
ll_Width = w_principal.WorkSpaceWidth()

This.width = ll_Width - 270
This.height = ll_Height - 250

tab_mnto.width = width - 50 
tab_mnto.height = height - 150
tab_mnto.tp_mnto.dw_datos.width = width - 120
tab_mnto.tp_mnto.dw_filtro.width = width - 120
tab_mnto.tp_mnto.dw_datos.height = height - tab_mnto.tp_mnto.dw_datos.y - 270
//Redimensionamiento de ventana - FIN

//ls_opcion = Message.StringParm
////asigna el código del módulo
//li_pos = POS(ls_opcion,'_')
//is_sistema = mid(ls_opcion,li_pos + 1 ,2)
//ls_opcion = left(ls_opcion,li_pos - 1)
//
////Dejar como estaba cuando se supere el tema de los accesos
//is_tipo_acceso = "M"
//IF is_tipo_acceso = 'C' THEN
//	m_base_mnto.m_registro.m_nuevo.Enabled=False
//	m_base_mnto.m_registro.m_activar.Enabled=false
//	m_base_mnto.m_registro.m_anular.Enabled=false
//END IF

tab_mnto.tp_mnto.dw_datos.SetFocus()
end event

event ue_activar;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Activar - Para realizar la activación lógica del registro seleccionado
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoia	08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)

//activar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(9) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN

	ll_fila                   = tab_mnto.tp_mnto.dw_datos.GetRow()
	
	ll_pi_n_cproyecto  = tab_mnto.tp_mnto.dw_datos.object.n_cproyecto[ll_fila]
	ll_pi_n_citemdetp  = tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[ll_fila]
	ll_pi_n_citemdetda	= tab_mnto.tp_mnto.dw_datos.object.n_citemdetda[ll_fila]
	li_pi_n_estado		= tab_mnto.tp_mnto.dw_datos.object.n_estado[ll_fila]
	
	ls_pi_a_usumod    = gs_cod_usuario
	ls_pi_a_nomprg    = Upper(this.classname( ))
	
	IF  Isvalid(iw_detalle) THEN 
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe cerrar la ventana de edición~npara inactivar el registro.', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF li_pi_n_estado = 1 then
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro figura con estado "ACTIVO".', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF
	
	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Ud. desea activar el registro?',Question!,YesNo!) = 1 THEN

		li_pi_n_estado = 1
		sqlca.pkg_usp_del_controlentregable(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda, ls_po_valor_retorno, ls_po_msg_retorno)		
		li_sqlca = sqlca.sqlcode

		if li_sqlca = -1 then
			tab_mnto.tp_mnto.dw_datos.TriggerEvent('dberror')
			rollback using sqlca;
			return
		elseif integer(ls_po_valor_retorno) < 0 THEN
			rollback using sqlca;
		     messageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede activar por error en el proceso~USP_DEL_CONTROLENTREGABLE '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF

		commit using sqlca;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se activo el registro correctamente.', Information!)

	END IF

END IF
end event

event ue_adicionar;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Adicionar - Llamar a ventana de edición de nuevos registros
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Long ll_Fila
String ls_codigo
str_argumentos lstr_param

//adicionar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(1) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

il_n_cproyecto 	= tab_mnto.tp_mnto.dw_filtro.object.n_cproyecto[1]
lstr_param.arg_long[1] = tab_mnto.tp_mnto.dw_datos.GetRow()
lstr_param.arg_long[2] = tab_mnto.tp_mnto.dw_filtro.object.n_cproyecto[1]
lstr_param.arg_string[1] = 'A'
lstr_param.arg_string[2] = is_tipo_acceso

OpensheetWithParm(iw_detalle,lstr_param,this,0,Original!)
iw_detalle.is_nombremenu = is_nombremenu
end event

event ue_anular;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Anular - Para realizar la anulación lógica del registro seleccionado
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)

//anular
IF il_tipoventana = 2 THEN
	wf_validacionprevia(3) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN

	ll_fila                   = tab_mnto.tp_mnto.dw_datos.GetRow()
	
	ll_pi_n_cproyecto  = tab_mnto.tp_mnto.dw_datos.object.n_cproyecto[ll_fila]
	ll_pi_n_citemdetp  = tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[ll_fila]
	ll_pi_n_citemdetda	= tab_mnto.tp_mnto.dw_datos.object.n_citemdetda[ll_fila]
	li_pi_n_estado		= tab_mnto.tp_mnto.dw_datos.object.n_estado[ll_fila]
	
	ls_pi_a_usumod    = gs_cod_usuario
	ls_pi_a_nomprg    = Upper(this.classname( ))
	
	IF  Isvalid(iw_detalle) THEN 
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe cerrar la ventana de edición~npara inactivar el registro.', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF li_pi_n_estado = 0 then
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro figura con estado "INACTIVO".', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Ud. desea inactivar el registro?',Question!,YesNo!) = 1 THEN

		//Validar Integridad referencial
		if wf_integridad_referencial(ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda) = -1 then
			Return
		end if

		li_pi_n_estado = 0
		sqlca.pkg_usp_del_controlentregable(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda, ls_po_valor_retorno, ls_po_msg_retorno)		
		li_sqlca = sqlca.sqlcode

		if li_sqlca = -1 then
			tab_mnto.tp_mnto.dw_datos.TriggerEvent('dberror')
			rollback using sqlca;
			return
		elseif integer(ls_po_valor_retorno) < 0 THEN
			rollback using sqlca;
		     messageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede anular por error en el proceso~USP_DEL_CONTROLENTREGABLE '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF

		commit using sqlca;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se inactivó el registro correctamente.', Information!)

	END IF

END IF
end event

event ue_borrar;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Borrar - Para realizar la eliminación lógica del registro seleccionado
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)

//borrar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(8) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN

	ll_fila                   = tab_mnto.tp_mnto.dw_datos.GetRow()
	
	ll_pi_n_cproyecto  = tab_mnto.tp_mnto.dw_datos.object.n_cproyecto[ll_fila]
	ll_pi_n_citemdetp  = tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[ll_fila]
	ll_pi_n_citemdetda	= tab_mnto.tp_mnto.dw_datos.object.n_citemdetda[ll_fila]
	li_pi_n_estado		= tab_mnto.tp_mnto.dw_datos.object.n_estado[ll_fila]
	
	ls_pi_a_usumod    = gs_cod_usuario
	ls_pi_a_nomprg    = Upper(this.classname( ))

	IF  Isvalid(iw_detalle) THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe cerrar la ventana de edición~npara borrar el registro.', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Ud. desea borrar el registro?',Question!,YesNo!) = 1 THEN

		//Validar Integridad referencial
		if wf_integridad_referencial(ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda) = -1 then
			Return
		end if

		li_pi_n_estado = 2
		sqlca.pkg_usp_del_controlentregable(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ll_pi_n_citemdetp, ll_pi_n_citemdetda, ls_po_valor_retorno, ls_po_msg_retorno)		
		li_sqlca = sqlca.sqlcode

		IF li_sqlca = -1 THEN
			tab_mnto.tp_mnto.dw_datos.TriggerEvent('dberror')
			rollback using sqlca;
			return
		ELSEIF integer(ls_po_valor_retorno) < 0 THEN
			rollback using sqlca;
			messageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede borrar por error en el proceso~USP_DEL_CONTROLENTREGABLE '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			return
		END IF

		commit using sqlca;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se borró el registro correctamente.', Information!)

	END IF

END IF
end event

event ue_modificar;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Modificar - Para realizar la modificación del registro seleccionado llamando a la ventana de edición
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_n_cproyecto, ll_n_citemdetp, ll_n_citemdetda, ll_fila
Integer li_estado
str_argumentos lstr_param

//modificar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(2) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN

	ll_fila					= tab_mnto.tp_mnto.dw_datos.getRow( )
	ll_n_cproyecto		= tab_mnto.tp_mnto.dw_datos.object.n_cproyecto[ll_fila]
	ll_n_citemdetp		= tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[ll_fila]
	ll_n_citemdetda 	= tab_mnto.tp_mnto.dw_datos.object.n_citemdetda[ll_fila]
	li_estado				= tab_mnto.tp_mnto.dw_datos.object.n_estado[ll_fila]
	
	lstr_param.arg_long[1] = ll_n_cproyecto
	lstr_param.arg_long[2] = ll_n_citemdetp
	lstr_param.arg_long[3] = ll_n_citemdetda
	lstr_param.arg_string[1] = is_tipo_acceso
	lstr_param.arg_string[2] = 'M'

	IF li_estado <> 1 THEN
		lstr_param.arg_string[2] = 'C'
		OpensheetWithParm(iw_detalle,lstr_param,this,0,Original!)
	ELSE
		lstr_param.arg_string[1] = 'M'
		OpensheetWithParm(iw_detalle,lstr_param,this,0,Original!)
	END IF
	iw_detalle.is_nombremenu = is_nombremenu
END IF
end event

event ue_preliminar;call super::ue_preliminar;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Preliminar - Para realizar la visualización del reporte del catalogo actual en la ventana de vista de reportes
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

IF il_tipoventana = 2 THEN
	wf_validacionprevia(7) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN

	iuo_previo.is_dataobject='dw_rpt_controlentregable'
	iuo_previo.il_param1 = tab_mnto.tp_mnto.dw_datos.object.N_CPROYECTO[tab_mnto.tp_mnto.dw_datos.getrow()]
	
	OpenSheetWithParm(iw_preview,iuo_previo,W_PRINCIPAL,0,Original!)

END IF
end event

event ue_recuperar;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Recuperar - Refrescar Dw bandeja tipo de entregable
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
String ls_colname
long ll_n_cproyecto

//recuperar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(5) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_filtro.Rowcount()=0 OR isnull(tab_mnto.tp_mnto.dw_filtro.object.n_cproyecto[1])  OR  tab_mnto.tp_mnto.dw_filtro.object.n_cproyecto[1] <=0 THEN
	RETURN
END IF	
ll_n_cproyecto = tab_mnto.tp_mnto.dw_filtro.object.n_cproyecto[1]

tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
tab_mnto.tp_mnto.dw_datos.Reset()

ls_colname = is_order + "_t.Color = '8388608'" //Color navy

tab_mnto.tp_mnto.dw_datos.Modify(ls_colname)
tab_mnto.tp_mnto.dw_datos.Retrieve(ll_n_cproyecto)
tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)
tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)


tab_mnto.tp_mnto.dw_datos.SetSort("n_cproyecto ASC, n_citemdetp ASC, n_citemdetda ASC")
tab_mnto.tp_mnto.dw_datos.Sort()

if tab_mnto.tp_mnto.dw_datos.rowcount( ) > 0 then
	tab_mnto.tp_mnto.dw_datos.scrolltorow(1)
	tab_mnto.tp_mnto.dw_datos.selectrow(0,false)
	tab_mnto.tp_mnto.dw_datos.selectrow(1,true)
end if
end event

event close;call super::close;/*
Autor		    : James Tomasto.
Descripción / Objetivo : Evento Close - Cierra ventana preliminar si estuviera abierto
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

IF IsValid(iw_preview) THEN
	CLOSE(iw_preview)
END IF

IF IsValid(iw_detalle) THEN
	CLOSE(iw_detalle)
END IF
end event

event ue_exportar;call super::ue_exportar;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Exportar
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

//exportar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(6) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF
end event

event ue_filtrar;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Filtrar
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

//filtrar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(4) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

istr_filter.dw = tab_mnto.tp_mnto.dw_datos
OpenWithParm(w_filter, istr_filter)
istr_filter = Message.PowerObjectParm

IF Len(istr_filter.filtrar) = 0 or isnull(istr_filter.filtrar) THEN
	IF tab_mnto.tp_mnto.dw_datos.rowcount() > 0 THEN
		tab_mnto.tp_mnto.dw_datos.scrolltorow(1)
		tab_mnto.tp_mnto.dw_datos.SetRow(1)
		tab_mnto.tp_mnto.dw_datos.SelectRow(0,false)
		tab_mnto.tp_mnto.dw_datos.SelectRow(1,true)
	ELSE
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, "No se encontró información para el filtro indicado.", Exclamation!)
	END IF
ELSE
	IF tab_mnto.tp_mnto.dw_datos.rowcount() = 0 THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, "No se encontró información para el filtro indicado.", Exclamation!)
	END IF
END IF
end event

type st_error_busqueda from w_base_mnto`st_error_busqueda within w_mnto_controlentregable
end type

type dw_reporte from w_base_mnto`dw_reporte within w_mnto_controlentregable
integer x = 2350
integer y = 476
integer width = 1015
integer height = 260
string dataobject = "dw_rpt_tipoentregaproy"
end type

type pb_find from w_base_mnto`pb_find within w_mnto_controlentregable
boolean visible = false
integer x = 2939
integer y = 2128
boolean enabled = false
end type

type em_texto from w_base_mnto`em_texto within w_mnto_controlentregable
boolean visible = false
integer x = 1504
integer y = 2132
boolean enabled = false
textcase textcase = upper!
end type

type st_1 from w_base_mnto`st_1 within w_mnto_controlentregable
boolean visible = false
integer x = 1038
integer y = 2136
end type

type tab_mnto from w_base_mnto`tab_mnto within w_mnto_controlentregable
integer x = 32
integer y = 28
integer width = 4370
integer height = 2064
long backcolor = 15780518
end type

type tp_mnto from w_base_mnto`tp_mnto within tab_mnto
integer y = 112
integer width = 4334
integer height = 1936
string picturename = "Form!"
dw_filtro dw_filtro
end type

on tp_mnto.create
this.dw_filtro=create dw_filtro
int iCurrent
call super::create
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_filtro
end on

on tp_mnto.destroy
call super::destroy
destroy(this.dw_filtro)
end on

type dw_datos from w_base_mnto`dw_datos within tp_mnto
integer x = 9
integer y = 176
integer width = 4311
integer height = 1748
string title = "Bandeja Detalle de Entregables x Actividad"
string dataobject = "dw_mnto_controlentregable"
end type

event dw_datos::clicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Clicked - Ordena de forma ASC y DESC las columnas de la bandeja tipo de entragable
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@JBTA		08-09-2017		Versión inicial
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
		is_campo = ls_name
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

event dw_datos::doubleclicked;call super::doubleclicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Doble Clicked - Consultar el registro
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@jtomastoa		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
IF dwo.Type = "column" THEN
	w_mnto_controlentregable.TriggerEvent('ue_modificar')
End If
end event

event dw_datos::dberror;call super::dberror;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento dberror - Informar al usuario los errores detectados
Fecha		    : 15-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@JAGT		15-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

f_bderror(sqlca.sqldbcode,sqlca.sqlerrtext)
RETURN 1  
// No mostrar los errores en la BD
end event

event dw_datos::constructor;call super::constructor;THIS.SetTransObject(SQLCA)
end event

type dw_filtro from datawindow within tp_mnto
integer x = 9
integer y = 40
integer width = 4311
integer height = 130
integer taborder = 20
boolean bringtotop = true
string title = "none"
string dataobject = "dw_ext_proyectos_sfe"
boolean border = false
boolean livescroll = true
end type

event buttonclicked;/*
Autor		    : James Tomasto.
Descripción / Objetivo : Evento Buttonclicked - Realiza acciones al pulsar el botón
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	08-09-2017		Versión inicial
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
			messagebox(dw_datos.title, 'No Existen Proyectos Activos.',Exclamation!)
			Return
		END IF
 
		openwithparm ( w_bqd_proyecto, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
	     
		il_n_cproyecto = long(lstr_arg.arg_string[1])
		is_desproy      = lstr_arg.arg_string[2]
		
		dw_filtro.object.n_cproyecto[1] = il_n_cproyecto
		dw_filtro.object.des_proyecto[1] = lstr_arg.arg_string[2]
		
	    w_mnto_controlentregable.postevent("ue_recuperar")
		
end choose



end event

event constructor;/*
Autor		    : James Tomasto.
Descripción / Objetivo : Evento Constructor - Construye el datawindow
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
THIS.SetTransObject(SQLCA)
THIS.InsertRow(0)

end event

