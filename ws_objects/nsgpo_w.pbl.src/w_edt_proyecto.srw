$PBExportHeader$w_edt_proyecto.srw
$PBExportComments$Actualización de la tabla de SUCURSALES
forward
global type w_edt_proyecto from w_base_main
end type
type sle_fecha from singlelineedit within w_edt_proyecto
end type
type em_viable from editmask within w_edt_proyecto
end type
type dw_delete_poblacion from datawindow within w_edt_proyecto
end type
type dw_fisico_financiero from datawindow within w_edt_proyecto
end type
type st_1 from statictext within w_edt_proyecto
end type
type dw_sunnas from datawindow within w_edt_proyecto
end type
type tab_2 from tab within w_edt_proyecto
end type
type tabpage_12 from userobject within tab_2
end type
type dw_detalle_informativo from datawindow within tabpage_12
end type
type tabpage_12 from userobject within tab_2
dw_detalle_informativo dw_detalle_informativo
end type
type tabpage_6 from userobject within tab_2
end type
type cb_actividad from commandbutton within tabpage_6
end type
type dw_detalle_actividad from datawindow within tabpage_6
end type
type tabpage_6 from userobject within tab_2
cb_actividad cb_actividad
dw_detalle_actividad dw_detalle_actividad
end type
type tabpage_9 from userobject within tab_2
end type
type dw_detalle_poblacion from datawindow within tabpage_9
end type
type cb_poblacion from commandbutton within tabpage_9
end type
type tabpage_9 from userobject within tab_2
dw_detalle_poblacion dw_detalle_poblacion
cb_poblacion cb_poblacion
end type
type tabpage_7 from userobject within tab_2
end type
type dw_detalle_metafisicas from datawindow within tabpage_7
end type
type cb_meta_fisicas from commandbutton within tabpage_7
end type
type tabpage_7 from userobject within tab_2
dw_detalle_metafisicas dw_detalle_metafisicas
cb_meta_fisicas cb_meta_fisicas
end type
type tabpage_8 from userobject within tab_2
end type
type dw_detalle_recursos from datawindow within tabpage_8
end type
type cb_recurso from commandbutton within tabpage_8
end type
type tabpage_8 from userobject within tab_2
dw_detalle_recursos dw_detalle_recursos
cb_recurso cb_recurso
end type
type tabpage_10 from userobject within tab_2
end type
type dw_detalle_financiamiento from datawindow within tabpage_10
end type
type cb_financiamiento from commandbutton within tabpage_10
end type
type tabpage_10 from userobject within tab_2
dw_detalle_financiamiento dw_detalle_financiamiento
cb_financiamiento cb_financiamiento
end type
type tabpage_11 from userobject within tab_2
end type
type dw_detalle_convenio from datawindow within tabpage_11
end type
type cb_convenio from commandbutton within tabpage_11
end type
type tabpage_11 from userobject within tab_2
dw_detalle_convenio dw_detalle_convenio
cb_convenio cb_convenio
end type
type tabpage_5 from userobject within tab_2
end type
type cb_contrato from commandbutton within tabpage_5
end type
type dw_contratos from datawindow within tabpage_5
end type
type tabpage_5 from userobject within tab_2
cb_contrato cb_contrato
dw_contratos dw_contratos
end type
type tabpage_13 from userobject within tab_2
end type
type cb_detalle_estado from commandbutton within tabpage_13
end type
type dw_detalle_estado from datawindow within tabpage_13
end type
type tabpage_13 from userobject within tab_2
cb_detalle_estado cb_detalle_estado
dw_detalle_estado dw_detalle_estado
end type
type tabpage_14 from userobject within tab_2
end type
type cb_documentos from commandbutton within tabpage_14
end type
type dw_documentos_adj from datawindow within tabpage_14
end type
type tabpage_14 from userobject within tab_2
cb_documentos cb_documentos
dw_documentos_adj dw_documentos_adj
end type
type tabpage_15 from userobject within tab_2
end type
type cb_situacion from commandbutton within tabpage_15
end type
type dw_detalle_situacion from datawindow within tabpage_15
end type
type tabpage_15 from userobject within tab_2
cb_situacion cb_situacion
dw_detalle_situacion dw_detalle_situacion
end type
type tabpage_16 from userobject within tab_2
end type
type dw_detalle_equipo from datawindow within tabpage_16
end type
type tabpage_16 from userobject within tab_2
dw_detalle_equipo dw_detalle_equipo
end type
type tab_2 from tab within w_edt_proyecto
tabpage_12 tabpage_12
tabpage_6 tabpage_6
tabpage_9 tabpage_9
tabpage_7 tabpage_7
tabpage_8 tabpage_8
tabpage_10 tabpage_10
tabpage_11 tabpage_11
tabpage_5 tabpage_5
tabpage_13 tabpage_13
tabpage_14 tabpage_14
tabpage_15 tabpage_15
tabpage_16 tabpage_16
end type
type dw_conexiones_domiciliaria from datawindow within w_edt_proyecto
end type
type dw_tot_poblacion from datawindow within w_edt_proyecto
end type
type dw_check from datawindow within w_edt_proyecto
end type
type tab_1 from tab within w_edt_proyecto
end type
type tabpage_1 from userobject within tab_1
end type
type st_2 from statictext within tabpage_1
end type
type dw_nombre from datawindow within tabpage_1
end type
type tabpage_1 from userobject within tab_1
st_2 st_2
dw_nombre dw_nombre
end type
type tabpage_3 from userobject within tab_1
end type
type dw_descripcion from datawindow within tabpage_3
end type
type tabpage_3 from userobject within tab_1
dw_descripcion dw_descripcion
end type
type tabpage_2 from userobject within tab_1
end type
type dw_justificacion from datawindow within tabpage_2
end type
type tabpage_2 from userobject within tab_1
dw_justificacion dw_justificacion
end type
type tabpage_17 from userobject within tab_1
end type
type dw_objetivo from datawindow within tabpage_17
end type
type tabpage_17 from userobject within tab_1
dw_objetivo dw_objetivo
end type
type tabpage_4 from userobject within tab_1
end type
type dw_observacion from datawindow within tabpage_4
end type
type tabpage_4 from userobject within tab_1
dw_observacion dw_observacion
end type
type tab_1 from tab within w_edt_proyecto
tabpage_1 tabpage_1
tabpage_3 tabpage_3
tabpage_2 tabpage_2
tabpage_17 tabpage_17
tabpage_4 tabpage_4
end type
type pb_salir from picturebutton within w_edt_proyecto
end type
type pb_grabar from picturebutton within w_edt_proyecto
end type
type dw_cabecera from datawindow within w_edt_proyecto
end type
type gb_1 from groupbox within w_edt_proyecto
end type
type gb_2 from groupbox within w_edt_proyecto
end type
type dw_datos from datawindow within w_edt_proyecto
end type
type gb_3 from groupbox within w_edt_proyecto
end type
end forward

global type w_edt_proyecto from w_base_main
integer width = 5563
integer height = 2836
boolean minbox = true
boolean maxbox = true
boolean hscrollbar = true
boolean vscrollbar = true
windowstate windowstate = maximized!
long backcolor = 15780518
integer unitsperline = 2
integer linesperpage = 1
integer unitspercolumn = 2
integer columnsperpage = 1
toolbaralignment toolbaralignment = alignatright!
boolean center = false
sle_fecha sle_fecha
em_viable em_viable
dw_delete_poblacion dw_delete_poblacion
dw_fisico_financiero dw_fisico_financiero
st_1 st_1
dw_sunnas dw_sunnas
tab_2 tab_2
dw_conexiones_domiciliaria dw_conexiones_domiciliaria
dw_tot_poblacion dw_tot_poblacion
dw_check dw_check
tab_1 tab_1
pb_salir pb_salir
pb_grabar pb_grabar
dw_cabecera dw_cabecera
gb_1 gb_1
gb_2 gb_2
dw_datos dw_datos
gb_3 gb_3
end type
global w_edt_proyecto w_edt_proyecto

type prototypes
//CLASE DE PROYECTO
//subroutine PKG_USP_INS_CLASEPROYECTO(string pi_a_usucre, date pi_a_feccre, string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref long po_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_CLASEPROYECTO"
//subroutine PKG_USP_UPD_CLASEPROYECTO(string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_CLASEPROYECTO"
//subroutine PKG_USP_DEL_CLASEPROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_CLASEPROYECTO"
//
end prototypes

type variables
Integer 	ii_return
String 	is_adic_modif, is_tipo, is_fila, is_programa, is_c_depto, is_c_provincia
Long		il_codigo_proyecto, il_n_depto, il_n_provincia, il_clase
Long		il_tamaño_tab, il_tamaño_win
Boolean	ib_insert = false	//	indicador de registro insertado
Boolean	ib_delete_pob = false	//	indicador de registro eliminado en detalle de población beneficiada
Boolean	ib_close = false
Boolean	ib_actualizar_activ = true, ib_boton = false //controlar el cerrar (X) de la ventana



end variables

forward prototypes
public function integer wf_validar_cambios ()
public function integer wf_validar_campos ()
public function integer wf_validar_duplicidad (long pl_codigo, string ps_descripcion)
public function integer wf_validar_concurrencia (long pl_codigo)
public function boolean wf_object_modificados_tab ()
public function boolean wf_dw_grabar ()
public function integer wf_actualizar_proyecto_sap ()
public function integer wf_actualizar_proyecto_nsgpo ()
public subroutine wf_calcular_porcentajes_proy ()
end prototypes

public function integer wf_validar_cambios ();/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Función para validar cambios al salir sin grabar
Fecha		   					: 25-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		25-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

integer li_rpta
dwitemstatus ldws_status

dw_datos.accepttext( )

ldws_status = dw_datos.getitemstatus(1 , 0, primary! ) 

If ldws_status = newmodified! Then
	li_rpta = Messagebox(dw_datos.title,'Esta ingresando un nuevo registro.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
	If li_rpta = 1 then
		return 1
	End If
ElseIf ldws_status = datamodified! Then
	li_rpta = Messagebox(dw_datos.title,'El registro ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
	If li_rpta = 1 then
		return 1
	End If
elseif wf_object_modificados_tab() = true THEN
	li_rpta = Messagebox(dw_datos.title,'El registro ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
	If li_rpta = 1 then
		return 1
	End If
Elseif ldws_status = new! or ldws_status = notmodified! Then
	return 1
End If

return 0
end function

public function integer wf_validar_campos ();/*
Autor		    				  : Edson Gaspar Vargas
Descripción / Objetivo : Función validar campos obligatorios al registrar
Fecha		    				  : 25-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		25-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
String 	ls_valor, ls_dato
Long		ll_codigo, ll_registro
Long		ll_n_pdirectae, ll_n_pindirecte
//Double	ldo_codigo1,ldo_codigo2,ldo_codigo3,ldo_codigo4
Double	ld_monto
Date		ld_ini, ld_fin, ld_ini_old

dw_datos.accepttext( )
ll_registro	= dw_datos.getrow( )

//Nombre del Proyecto
ls_dato = dw_datos.GetItemString( ll_registro, 'nombre_corto')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title ,'Debe ingresar un Nombre.', Exclamation!)
		dw_cabecera.SetColumn('nombre_corto')
		dw_cabecera.SetFocus()	
		Return 0
	END IF
	//Validar Caracter Especial
		ls_valor = f_val_caracter_mnto(ls_dato)
		If len(trim(ls_valor))>0 or isnull(ls_valor) then
			dw_datos.Object.nombre_corto[ll_registro] = ls_valor
			ls_dato = ls_valor
		ElseIf ls_valor = '' then
			dw_cabecera.setcolumn("nombre_corto")
			dw_cabecera.setfocus()
			Return 0
		End If
//Descripción
ls_dato = dw_datos.GetItemString( ll_registro, 'nombre_proyecto')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title ,'Debe ingresar la Descripción del proyecto.', Exclamation!)
		Tab_1.SelectTab(1)
		tab_1.tabpage_1.dw_nombre.SetColumn('nombre_proyecto')	
		tab_1.tabpage_1.dw_nombre.SetFocus()	
		Return 0
	END IF
//	//Validar Caracter Especial
//		ls_valor = f_val_caracter_mnto(ls_dato)
//		If len(trim(ls_valor))>0 or isnull(ls_valor) then
//			dw_datos.Object.nombre_corto[ll_registro] = ls_valor
//			ls_dato = ls_valor
//		ElseIf ls_valor = '' then
//			dw_cabecera.setcolumn("nombre_corto")
//			dw_cabecera.setfocus()
//			Return 0
//		End If
		
//Tipo de Inversión
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_codclasepr')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar el Tipo Inversión.', Exclamation!)
		dw_datos.SetColumn('n_codclasepr')
		dw_datos.SetFocus()	
		Return 0
	END IF
// Validar caracteres 	del código ingresado para el tipo de inversión
ls_dato = trim(dw_datos.GetItemString( ll_registro, 'c_cproyecto2'))	
	IF Len(ls_dato) >0 OR Not IsNull(ls_dato) THEN
		//Validar Caracter Especial
		ls_valor = f_val_caracter_mnto(ls_dato)
		If len(trim(ls_valor))>0 or isnull(ls_valor) then
			dw_datos.Object.c_cproyecto2[ll_registro] = ls_valor
			ls_dato = ls_valor
		ElseIf ls_valor = '' then
			dw_cabecera.setcolumn("c_cproyecto2")
			dw_cabecera.setfocus()
			Return 0
		End If
	END IF	
//Fase
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_codfasepr')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar la Fase.', Exclamation!)
		dw_datos.SetColumn('n_codfasepr')
		dw_datos.SetFocus()	
		Return 0
	END IF	
//Etapa
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_codprocpr')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar la Etapa.', Exclamation!)
		dw_datos.SetColumn('n_codprocpr')
		dw_datos.SetFocus()	
		Return 0
	END IF
//Situación
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_csituacion')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar la Situación.', Exclamation!)
		dw_datos.SetColumn('n_csituacion')
		dw_datos.SetFocus()	
		Return 0
	END IF
//Costo Total Estimado
ld_monto = dw_datos.GetItemDecimal( ll_registro, 'n_costoestim')	
	IF IsNull(ld_monto) or ld_monto = 0 THEN
		MessageBox(dw_datos.Title,'Debe de ingresar el Costo Total Estimado.', Exclamation!)
		dw_datos.SetColumn('n_costoestim')
		dw_datos.SetFocus()	
		Return 0
	END IF
	if ld_monto < 0 then
		MessageBox(dw_datos.Title,'El monto del Costo Total Estimado no puede ser negativo.', Exclamation!)
		dw_datos.SetColumn('n_costoestim')
		dw_datos.SetFocus()	
		Return 0
	end if
	
//Validar caracteres del Centro Gestor
ls_dato = trim(dw_datos.GetItemString( ll_registro, 'centro_gestor'))	
	IF Len(ls_dato) >0 OR Not IsNull(ls_dato) THEN
		//Validar Caracter Especial
		ls_valor = f_val_caracter_mnto(ls_dato)
		If len(trim(ls_valor))>0 or isnull(ls_valor) then
			dw_datos.Object.centro_gestor[ll_registro] = ls_valor
			ls_dato = ls_valor
		ElseIf ls_valor = '' then
			dw_cabecera.setcolumn("centro_gestor")
			dw_cabecera.setfocus()
			Return 0
		End If
	END IF	
//Tipo de Programa
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_codtipprog')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar el Tipo de Programa.', Exclamation!)
		dw_datos.SetColumn('n_codtipprog')
		dw_datos.SetFocus()	
		Return 0
	END IF	
//Unidad Formuladora Evaluadora
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_unidadform')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar la Unidad Formuladora Evaluadora.', Exclamation!)
		dw_datos.SetColumn('n_unidadform')
		dw_datos.SetFocus()	
		Return 0
	END IF
//Unidad Ejecutora
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_unidadejec')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar la Unidad Ejecutora.', Exclamation!)
		dw_datos.SetColumn('n_unidadejec')
		dw_datos.SetFocus()	
		Return 0
	END IF		
//Equipo
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_codequipo')
	IF IsNull(ll_codigo) or ll_codigo = 0 THEN
		MessageBox(dw_datos.Title,'Debe de seleccionar el Equipo.', Exclamation!)
		dw_datos.SetFocus()	
		Return 0
	END IF
// Fechas de inicio y fin de proyecto
ld_ini	= Date(dw_datos.Object.d_finicioest[ll_registro])
ld_fin	= Date(dw_datos.object.d_ffinest[ll_registro])

IF ld_ini = Date('01-01-1900') or  ld_ini = Date('1900-01-01') or ld_ini = date('31-12-2999') or ld_ini = date('2999-12-31') or isnull(ld_ini)   THEN
	Messagebox(dw_datos.title, "La Fecha Inicio del proyecto es inválida." )
	dw_datos.SetColumn('d_finicioest')
	return 0
END IF
IF ld_fin = Date('01-01-1900') or  ld_fin = Date('1900-01-01') or ld_fin = date('31-12-2999') or ld_fin = date('2999-12-31') or isnull(ld_fin) THEN
	Messagebox(dw_datos.title, "La Fecha Fin del proyecto es inválida." )
	dw_datos.SetColumn('d_ffinest')
	return 0
END IF
		
IF Integer(Left(string(ld_ini,'yyyy-mm-dd'), 4)) < 1000 THEN
//IF Integer(Right(string(ld_ini), 4)) < 1000 THEN
	Messagebox(dw_datos.title, "La Fecha Inicio del proyecto es inválida." )
	dw_datos.SetColumn('d_finicioest')
	return 0
END IF
IF Integer(Left(string(ld_fin,'yyyy-mm-dd'), 4)) < 1000 THEN
//IF Integer(Right(string(ld_fin,'yyyy-mm-dd'), 4)) < 1000 THEN
	Messagebox(dw_datos.title, "La Fecha Fin del proyecto es inválida." )
	dw_datos.SetColumn('d_ffinest')
	return 0
END IF										
			
if ld_ini > ld_fin then
	Messagebox(dw_datos.title, "La Fecha Inicio del proyecto no puede ser mayor a la Fecha Fin del proyecto." )
	dw_datos.SetColumn('d_finicioest')
	return 0
elseif ld_ini = ld_fin then
	if Messagebox("Alerta", "La Fecha Inicio del proyecto es igual a la Fecha Fin del proyecto"&
									+" ¿Desea continuar con la grabación?", Exclamation!, OKCancel! ) = 2 then
		return	 0									
	end if
end if

//Grupo Tarifario
ll_codigo = dw_datos.GetItemNumber( ll_registro, 'n_igpotarifa')
	IF ll_codigo = 1 THEN
		if isnull(dw_datos.GetItemString( ll_registro, 'c_cgpotarifa')) or trim(dw_datos.GetItemString( ll_registro, 'c_cgpotarifa')) = "" then
			MessageBox(dw_datos.Title,'Debe de seleccionar un Grupo Tarifario.', Exclamation!)
			dw_datos.SetColumn('c_cgpotarifa')	
			Return 0
		end if
	END IF

////dw_sunnas
//ldo_codigo1 	= dw_datos.GetItemDecimal( dw_datos.Getrow(), 'n_pppssanmto')
//ldo_codigo2 	= dw_datos.GetItemDecimal( dw_datos.Getrow(), 'n_pppsaguasu')
//ldo_codigo3 	= dw_datos.GetItemDecimal( dw_datos.Getrow(), 'n_pppsmonito')
//ldo_codigo4 	= dw_datos.GetItemDecimal( dw_datos.Getrow(), 'n_pppsgestio')
//if isnull(ldo_codigo1) then ldo_codigo1 = 0
//if isnull(ldo_codigo2) then ldo_codigo2 = 0
//if isnull(ldo_codigo3) then ldo_codigo3 = 0
//if isnull(ldo_codigo4) then ldo_codigo4 = 0
//
//if ldo_codigo1 = 0 and ldo_codigo2 = 0 then
//else
//	IF (ldo_codigo1 + ldo_codigo2) > 100 THEN
//		MessageBox(dw_datos.Title,'La suma de porcentajes de los Servicios de Saneamiento y Aguas Subterráneas no pueden superar el 100 %.', Exclamation!)
//		dw_sunnas.SetFocus()	
//		Return 0
//	ELSEIF (ldo_codigo1 + ldo_codigo2) < 100 THEN
//		MessageBox(dw_datos.Title,'La suma de porcentajes de los Servicios de Saneamiento y Aguas Subterráneas debe ser igual al 100 %.', Exclamation!)
//		dw_sunnas.SetFocus()	
//		Return 0
//	END IF
//	if ldo_codigo2 > 0 then
//		IF (ldo_codigo3 + ldo_codigo4) > 100 THEN
//			MessageBox(dw_datos.Title,'La suma de porcentajes de los Tipos de Componente de Monitoreo y Gestión no pueden superar el 100 %.', Exclamation!)
//			dw_sunnas.SetFocus()	
//			Return 0
//		ELSEIF  (ldo_codigo3 + ldo_codigo4) < 100 THEN
//			MessageBox(dw_datos.Title,'La suma de porcentajes de los Tipos de Componente de Monitoreo y Gestión debe ser igual al 100 %.', Exclamation!)
//			dw_sunnas.SetFocus()	
//			Return 0
//		END IF
//	end if
//end if

//Población
ll_n_pdirectae 	= dw_datos.GetItemNumber( dw_datos.Getrow(), 'n_pdirectae')
ll_n_pindirecte 	= dw_datos.GetItemNumber( dw_datos.Getrow(), 'n_pindirecte')
if isnull(ll_n_pdirectae) then ll_n_pdirectae = 0
if isnull(ll_n_pindirecte) then ll_n_pindirecte = 0
if ll_n_pdirectae < 0 then
	MessageBox(dw_datos.Title,'La cantidad ingresada en el campo Directa Estimada no puede negativo.', Exclamation!)
	dw_tot_poblacion.SetFocus()	
	dw_tot_poblacion.SetColumn('n_pdirectae')
	Return 0
end if
if ll_n_pindirecte < 0 then
	MessageBox(dw_datos.Title,'La cantidad ingresada en el campo Indirecta Estimada no puede negativo.', Exclamation!)
	dw_tot_poblacion.SetFocus()	
	dw_tot_poblacion.SetColumn('n_pindirecte')
	Return 0
end if

Return 1
end function

public function integer wf_validar_duplicidad (long pl_codigo, string ps_descripcion);/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Función validar registros duplicados
Fecha		    					: 25-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		25-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
integer indicador

SELECT count(*)
   INTO :indicador
  FROM gpo_proyecto 
WHERE c_abreviatur 	= :ps_descripcion 
    AND n_estado in(0,1) 
    AND N_CPROYECTO <> :pl_codigo
USING SQLCA;

IF NOT ISNULL(indicador) THEN
	RETURN indicador;
ELSE
	RETURN 0;
END IF
end function

public function integer wf_validar_concurrencia (long pl_codigo);/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Función validar concurrencia
Fecha		    					: 25-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 		Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		25-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
Datetime ldt_fecmod
Integer 	li_indicador
String		ls_programa

SELECT a_fecmod, A_NOMPRG
   INTO :ldt_fecmod, :ls_programa
  FROM GPO_PROYECTO 
WHERE n_cproyecto = :pl_codigo 
USING SQLCA;

if isnull(ls_programa) or trim(ls_programa) = "" then // Todavia no ha sido modificado
	return 1
end if

if UPPER(trim(ls_programa)) = is_programa then
	// Validamos la concurrencia
	IF dw_datos.object.a_fecmod[1] <= ldt_fecmod THEN
		li_indicador = 1
	ELSE
		MessageBox(dw_datos.title, 'Error de Concurrencia: Registro ha sido actualizado por otro usuario.', Exclamation!)
		dw_datos.SetFocus()
		li_indicador = 0
	END IF
else
	li_indicador = 1
end if

RETURN li_indicador

end function

public function boolean wf_object_modificados_tab ();Long				ll_fila_tab, ll_fila_tabpage
UserObject		luo_obj
DataWindow		ldw_object

if UpperBound(tab_2.Control) > 0  then
	for ll_fila_tab = 1 to UpperBound(tab_2.Control )
		luo_obj	= tab_2.Control[ll_fila_tab]
		if luo_obj.visible = FALSE then continue
		for ll_fila_tabpage = 1 to UpperBound(luo_obj.control)
			IF luo_obj.control[ll_fila_tabpage].TypeOf() = DataWindow! THEN
				if luo_obj.Control[ll_fila_tabpage].ClassName() <> 'dw_detalle_informativo' then
					ldw_object	= luo_obj.control[ll_fila_tabpage]
					ldw_object.accepttext( )
					IF ldw_object.ModifiedCount() > 0 or ib_insert THEN 
						return true
					END IF
				end if
			END IF

		next
	next
end if
RETURN FALSE
end function

public function boolean wf_dw_grabar ();
/*
Fecha				: 30-11-2017
Descripción		: Invoca al evento que realiza el commit
Argumentos		: Ninguno
Retorno			: Ninguno
--------------------------------------------------------------------------------------------------------------
Modificaciones
Id.	Persona	Fecha		Descripción
-------------------------------------------------------------------------------------------------------------*/

integer			li_i, li_i2
UserObject		luo_tabpage, luo_object
DataWindow		ldw_objec

FOR li_i = 1 TO UPPERBOUND(tab_2.control)	
	luo_tabpage	= tab_2.control[li_i]
	IF NOT (luo_tabpage.visible) THEN CONTINUE
//	luo_tabpage.dynamic event ue_graba_bd(ab_graba)
	for li_i2 = 1 to UpperBound(luo_tabpage.Control)
		if luo_tabpage.Control[li_i2].TypeOf() = DataWindow! then			
			if luo_tabpage.Control[li_i2].ClassName() <> 'dw_detalle_informativo' then
				IF luo_tabpage.Control[li_i2].ClassName() = 'dw_detalle_poblacion' then // Se adiciona esta opción ya que el DW DE POBLACION es un DW AGRUPADO
					if ib_delete_pob = TRUE then
						ldw_objec	= luo_tabpage.Control[li_i2]
						ldw_objec.accepttext( )
//						if ldw_objec.modifiedCount( ) = 0 and ldw_objec.DeletedCount( ) = 0 then CONTINUE
						if NOT ldw_objec. Dynamic event ue_grabar() then 
							RETURN FALSE
						end if
					else
						
					end if
				ELSE
					ldw_objec	= luo_tabpage.Control[li_i2]
					ldw_objec.accepttext( )
					if ldw_objec.modifiedCount( ) = 0 and ldw_objec.DeletedCount( ) = 0 then CONTINUE
					if NOT ldw_objec. Dynamic event ue_grabar() then 
						RETURN FALSE
					end if
				END IF
			end if
		end if
	next
NEXT

RETURN TRUE

end function

public function integer wf_actualizar_proyecto_sap ();Long ll_anio, ll_maxcodproy, ll_newcodproy, ll_maxcodproydb, ll_row1, ll_codproy, ll_codarea
Integer li_cantconfperiodo, li_rsw1, li_rsw2, li_rsw3 
String ls_mandante, ls_nomproyecto, ls_nomproyecto1, ls_nomproyectosap, ls_nomproyecto2, ls_desproyecto, ls_desproyecto1, ls_desproyecto2, ls_desproyecto3
String ls_objproyecto, ls_objproyecto1, ls_objproyecto2
String ls_codarea, ls_coddeptmto, ls_codprov, ls_coddist, ls_region, ls_zona, ls_sector
Decimal lde_importeinvsoles
Long ll_coddeptmto, ll_codprov, ll_coddist, ll_mandante, ll_codproySAP, ll_anioSAP, ll_version

dw_cabecera.accepttext( )
tab_1.tabpage_1.dw_nombre.accepttext( )
tab_1.tabpage_17.dw_objetivo.accepttext( )
dw_datos.accepttext( )

ll_anio = integer(String(Today(), "yyyy"))
ls_mandante = ProfileString('ngspo.ini','Database','Mandante','')
ls_codarea = String(dw_datos.getitemnumber(1,"n_codequipo"))
ls_nomproyecto = TRIM(dw_cabecera.getitemstring(1,"nombre_corto"))
ls_desproyecto = TRIM(tab_1.tabpage_1.dw_nombre.getitemstring(1,"nombre_proyecto"))
ls_objproyecto = TRIM(tab_1.tabpage_17.dw_objetivo.getitemstring(1,"objetivo"))
lde_importeinvsoles = dw_datos.getitemnumber(1,"n_costoestim")
ll_mandante = long(ls_mandante)

ll_codproySAP = dw_datos.getitemnumber(1,"n_codproysap")
ll_anioSAP = dw_datos.getitemnumber(1,"n_aniosap")
IF ISNULL(ll_codproySAP) THEN ll_codproySAP = 0
IF ISNULL(ll_anioSAP) THEN ll_anioSAP = 0

IF tab_2.tabpage_9.dw_detalle_poblacion.rowcount() > 0 THEN
	ll_coddeptmto = tab_2.tabpage_9.dw_detalle_poblacion.getitemnumber(1,"n_depto")
	ll_codprov = tab_2.tabpage_9.dw_detalle_poblacion.getitemnumber(1,"n_provincia")
	ll_coddist = tab_2.tabpage_9.dw_detalle_poblacion.getitemnumber(1,"n_distrito")
	ls_region = " "
	ls_zona = " "
	ls_sector = " "
	
	SELECT DEP.c_deptocus INTO :ls_coddeptmto   FROM GPO_DEPARTAMENTO DEP WHERE DEP.N_DEPTO = :ll_coddeptmto USING SQLCA;
	SELECT SUBSTR(PRO.c_provcus,3,2) INTO :ls_codprov   FROM GPO_PROVINCIA PRO WHERE PRO.N_PROVINCIA = :ll_codprov USING SQLCA;	
     SELECT SUBSTR(D.c_distcus,5,2) INTO :ls_coddist  FROM GPO_DISTRITO D WHERE D.N_DISTRITO = :ll_coddist USING SQLCA;
	  
	IF ISNULL(ls_coddeptmto) OR LEN(ls_coddeptmto) = 0 THEN ls_coddeptmto = " " 
	IF ISNULL(ls_codprov) OR LEN(ls_codprov) = 0 THEN ls_codprov = " " 
	IF ISNULL(ls_coddist) OR LEN(ls_coddist) = 0 THEN ls_coddist = " " 
ELSE
	ls_coddeptmto = " "
	ls_codprov = " "
	ls_coddist = " "
	ls_region = " "
	ls_zona = " "
	ls_sector = 	" "
END IF

IF LEN(ls_nomproyecto) > 70 THEN
	ls_nomproyecto1 = LEFT(ls_nomproyecto,70)
	ls_nomproyecto2 = LEFT(RIGHT(ls_nomproyecto,LEN(ls_nomproyecto) - 70),70)
ELSE
	ls_nomproyecto1 = ls_nomproyecto
	ls_nomproyecto2 = " "
END IF
IF ISNULL(ls_nomproyecto1) OR LEN(ls_nomproyecto1) = 0 THEN ls_nomproyecto1 = " " 
IF ISNULL(ls_nomproyecto2) OR LEN(ls_nomproyecto2) = 0 THEN ls_nomproyecto2 = " " 

IF LEN(ls_desproyecto) > 70 THEN
	ls_desproyecto1 = LEFT(ls_desproyecto,70)
	ls_desproyecto2 = RIGHT(ls_desproyecto,LEN(ls_desproyecto) - 70)
	IF LEN(ls_desproyecto2) > 70 THEN
		ls_desproyecto3 = LEFT(RIGHT(ls_desproyecto2,LEN(ls_desproyecto2) - 70),70)
		ls_desproyecto2 = LEFT(ls_desproyecto2,70)
	ELSE
		ls_desproyecto3 = " "
	END IF
ELSE
	ls_desproyecto1 = ls_desproyecto
	ls_desproyecto2 = " "
	ls_desproyecto3 = " "
END IF
IF ISNULL(ls_desproyecto1) OR LEN(ls_desproyecto1) = 0 THEN ls_desproyecto1 = " " 
IF ISNULL(ls_desproyecto2) OR LEN(ls_desproyecto2) = 0 THEN ls_desproyecto2 = " " 
IF ISNULL(ls_desproyecto3) OR LEN(ls_desproyecto3) = 0 THEN ls_desproyecto3 = " " 

IF LEN(ls_objproyecto) > 70 THEN
	ls_objproyecto1 = LEFT(ls_objproyecto,70)
	ls_objproyecto2 = LEFT(RIGHT(ls_objproyecto,LEN(ls_objproyecto) - 70),70)
ELSE
	ls_objproyecto1 = ls_objproyecto
	ls_objproyecto2 = " "
END IF
IF ISNULL(ls_objproyecto1) OR LEN(ls_objproyecto1) = 0 THEN ls_objproyecto1 = " " 
IF ISNULL(ls_objproyecto2) OR LEN(ls_objproyecto2) = 0 THEN ls_objproyecto2 = " " 

IF is_adic_modif = 'A' OR (ll_codproySAP = 0 AND ll_anioSAP = 0) THEN
	ls_nomproyectosap = LEFT(ls_nomproyecto,140)  
	//Verificando x nombre de proyecto que no exista en SAP.
	SELECT COUNT(NROPROY) 
	INTO :li_rsw3 
	FROM Z4FICNAM@sini 
	WHERE TRIM(NOMPROY || NOMPROY2) = :ls_nomproyectosap 	
	USING SQLCA;
	
	IF li_rsw3 > 0 THEN
		RETURN 1
	END IF	
	
	SELECT COUNT(NROPROY) 
	INTO :li_cantconfperiodo 
	FROM Z4INVVERS@sini 
	WHERE PERIODO = :ll_anio 
	//AND VERSION = 1 
	AND SELVERS = 'X' 
	USING SQLCA;	
	
	IF ISNULL(li_cantconfperiodo) THEN li_cantconfperiodo = 0
	
	IF (li_cantconfperiodo = 0) THEN
		MessageBox(dw_datos.title,'No existe configuración de periodo para el año que intenta utilizar.', Exclamation!)
		RETURN -1
	END IF

	//Obteniendo el periodo actual activo
	SELECT VERSION 
	INTO :ll_version  
	FROM Z4INVVERS@sini 
	WHERE MANDT = :ls_mandante  
	AND PERIODO = :ll_anio  
	AND SELVERS = 'X' 
	USING SQLCA;	
	
	//Obteniendo el último codigo actualizado según el contador
	SELECT NROPROY  
	INTO :ll_maxcodproy 
	FROM Z4INVVERS@sini 
	WHERE PERIODO = :ll_anio 
	AND VERSION = :ll_version 
	USING SQLCA;
	
	ll_newcodproy = ll_maxcodproy + 1
	
	//Verificando que el nuevo código no se haya usado ya.
	SELECT COUNT(NROPROY) 
	INTO :li_rsw1 
	FROM Z4FICNAM@sini 
	WHERE ANOPROY = :ll_anio
	AND NROPROY = :ll_newcodproy 
	USING SQLCA;
	
	IF ISNULL(li_rsw1) THEN li_rsw1 = 0
	
	IF li_rsw1 > 0 THEN //En caso el nuevo código ya esté siendo usado se debe de buscar un código siguiente sin utilizar
	
		SELECT MAX(NROPROY) 
		INTO :ll_maxcodproydb 
		FROM Z4FICNAM@sini 
		WHERE ANOPROY = :ll_anio 
		USING SQLCA;	
		
		ll_newcodproy = 0
		FOR ll_row1 = 1 TO ll_maxcodproydb
			
			SELECT COUNT(NROPROY) 
			INTO :li_rsw2 
			FROM Z4FICNAM@sini 
			WHERE ANOPROY = :ll_anio
			AND NROPROY = :ll_row1 
			USING SQLCA;	
			
			IF ISNULL(li_rsw2) THEN li_rsw2 = 0
			IF li_rsw2 = 0 THEN
				ll_newcodproy = ll_row1
				EXIT
			END IF
		NEXT
		IF (ISNULL(ll_newcodproy) OR ll_newcodproy = 0) THEN
			ll_newcodproy = ll_maxcodproydb + 1
		END IF
	END IF
	
	IF (ISNULL(ll_newcodproy) OR ll_newcodproy = 0) THEN
		MessageBox(dw_datos.title,'No fue posible generar el código SAP para el proyecto.', Exclamation!)
		RETURN -1
	END IF

	INSERT INTO Z4FICNAM@SINI
	(MANDT,
	ANOPROY,
	NROPROY,
	VERSION,
	FICTR,
	NOMPROY,
	NOMPROY2,
	DESPROY,
	DESPROY2,
	DESPROY3,
	OBJFINA,
	OBJSOCA,
	OBJSOCA2,
	OBJSOCO,
	OBJSOPOB,
	INVSOLS,
	DPTO,
	PROV,
	DIST,
	REGION,
	ZONA,
	SECTOR)
	VALUES
	(:ll_mandante,
	:ll_anio,
	:ll_newcodproy,
	0,
	:ls_codarea,
	:ls_nomproyecto1,
	:ls_nomproyecto2,
	:ls_desproyecto1,
	:ls_desproyecto2,
	:ls_desproyecto3,
	' ',
	:ls_objproyecto1,
	:ls_objproyecto2,
	' ',
	0,
	:lde_importeinvsoles,
	:ls_coddeptmto, 
	:ls_codprov, 
	:ls_coddist, 
	:ls_region, 
	:ls_zona, 
	:ls_sector
	) 
	USING SQLCA;
	
	IF SQLCA.SQLCode <> 0	 THEN RETURN -1
	
	dw_datos.setitem(1,"n_codproysap",ll_newcodproy)
	dw_datos.setitem(1,"n_aniosap",ll_anio)
	
	UPDATE Z4FICNAM@SINI
	SET NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY,'0000')))
	WHERE MANDT = :ll_mandante
	AND ANOPROY = :ll_anio
	AND NROPROY = :ll_newcodproy
	AND VERSION = 0
	USING SQLCA;
	
	IF SQLCA.SQLCode <> 0	 THEN RETURN -1	
	
//	string valor ,valor2
//	
//	valor = string(ll_newcodproy )
//	valor2 = string(valor,'0000')
////	RIGHT('00000000' + convert(varchar,18495),8 )
//	UPDATE Z4FICNAM@SINI   
//	SET NROPROY=   LPAD(:valor2,4,'0' )
//	WHERE ANOPROY = :ll_anio 
//		AND VERSION = 0
//		AND MANDT ='500'
//		USING SQLCA;
//	
//
//// UPDATE Z4FICNAM@SINI 
////     SET  Z4FICNAM@SINI.NROPROY = :ll_newcodproy     
////   WHERE ( Z4FICNAM@SINI.ANOPROY  = :ll_anio ) AND  
////         ( Z4FICNAM@SINI.VERSION     = 0 ) AND  
////         ( Z4FICNAM@SINI.MANDT    = '500' )  
////USING    SQLCA ; 
//
////SAP
	
	//IF li_rsw1 = 0 THEN
		UPDATE Z4INVVERS@sini 
		SET NROPROY = :ll_newcodproy 
		WHERE PERIODO = :ll_anio 
		AND VERSION = :ll_version 
		USING SQLCA;
		
		IF SQLCA.SQLCode <> 0	 THEN RETURN -1		
		
		UPDATE Z4INVVERS@sini 
		SET NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY,'0000'))) 
		WHERE PERIODO = :ll_anio 
		AND VERSION = :ll_version 
		USING SQLCA;		
	//END IF
	
	IF SQLCA.SQLCode <> 0	 THEN RETURN -1
ELSE	
	ll_codproy = dw_datos.getitemnumber(1,"n_codproysap")
	ll_anio = dw_datos.getitemnumber(1,"n_aniosap")
	
	//Obteniendo el periodo actual activo
	SELECT VERSION 
	INTO :ll_version  
	FROM Z4INVVERS@sini 
	WHERE MANDT = :ls_mandante  
	AND PERIODO = :ll_anio  
	AND SELVERS = 'X' 
	USING SQLCA;		
	
	UPDATE Z4FICNAM@sini 
	SET 
	NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY,'0000'))), 
	FICTR = :ls_codarea,
	NOMPROY = :ls_nomproyecto1,
	NOMPROY2 = :ls_nomproyecto2,
	DESPROY = :ls_desproyecto1,
	DESPROY2 = :ls_desproyecto2,
	DESPROY3 = :ls_desproyecto3,
	//OBJFINA = '',
	OBJSOCA = :ls_objproyecto1,
	OBJSOCA2 = :ls_objproyecto2,
	//OBJSOCO = '',
	//OBJSOPOB = 0,
	INVSOLS = :lde_importeinvsoles,
	DPTO = :ls_coddeptmto,
	PROV = :ls_codprov,
	DIST = :ls_coddist,
	REGION = :ls_region,
	ZONA = :ls_zona,
	SECTOR 	= :ls_sector  
	WHERE MANDT = :ll_mandante 
	AND ANOPROY = :ll_anio
	AND NROPROY = :ll_codproy 
	AND VERSION	= 0
	USING SQLCA;
	
	IF SQLCA.SQLCode <> 0	 THEN RETURN -1	
	
	UPDATE Z4INVVERS@sini 
	SET NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY,'0000'))) 
	WHERE PERIODO = :ll_anio 
	AND VERSION = :ll_version 
	USING SQLCA;		
	
	IF SQLCA.SQLCode <> 0	 THEN RETURN -1	
END IF


RETURN 1

end function

public function integer wf_actualizar_proyecto_nsgpo ();//SED-FON-127 ADICIONAL N°4
//Long 		ll_anio, ll_maxcodproy, ll_newcodproy, ll_maxcodproydb, ll_row1, ll_codproy, ll_codarea
//Integer 	li_cantconfperiodo, li_rsw1, li_rsw2
//String 	ls_mandante, ls_nomproyecto, ls_nomproyecto1, ls_nomproyecto2, ls_desproyecto, ls_desproyecto1, ls_desproyecto2, ls_desproyecto3
//String 	ls_objproyecto, ls_objproyecto1, ls_objproyecto2, ls_centrogestor
//String 	ls_codarea, ls_coddeptmto, ls_codprov, ls_coddist, ls_region, ls_zona, ls_sector
//Decimal 	lde_importeinvsoles
//Long 		ll_coddeptmto, ll_codprov, ll_coddist, ll_countp, ll_periodo, ll_version
//
//ls_mandante = ProfileString('ngspo.ini','Database','Mandante','')
//ls_centrogestor = TRIM(dw_datos.getitemstring(1,"centro_gestor"))
//ll_anio = integer(String(Today(), "yyyy"))
//ll_codproy = dw_cabecera.getitemnumber(1,"n_cproyecto")
//
//IF ISNULL(ls_centrogestor) OR LEN(ls_centrogestor) = 0 THEN
//	dw_datos.setitem(1,"n_codproysap", 0)
//	dw_datos.setitem(1,"n_aniosap", 0)	
//	RETURN 1
//END IF
//
//IF is_adic_modif = 'A'  THEN
//	SELECT COUNT(N_CPROYECTO) 
//	INTO :ll_countp 
//	FROM gpo_proyecto 
//	WHERE C_CPROYECTO = :ls_centrogestor 
//	AND N_ESTADO = 1 
//	USING SQLCA;
//ELSE
//	SELECT COUNT(N_CPROYECTO) 
//	INTO :ll_countp 
//	FROM gpo_proyecto 
//	WHERE C_CPROYECTO = :ls_centrogestor 
//	AND N_CPROYECTO <> :ll_codproy 
//	AND N_ESTADO = 1 
//	USING SQLCA;
//END IF
//
//IF ll_countp > 0 THEN
//	 MessageBox(dw_datos.title,'Ya existe un proyecto con el centro gestor indicado. Por favor verificar no pueden existir dos o más proyectos con el mismo código de centro gestor SAP.', Exclamation!)
//	 RETURN -1
//END IF
//
//SELECT COUNT(NROPROY) 
//INTO :li_cantconfperiodo 
//FROM Z4INVVERS@sini 
//WHERE MANDT = :ls_mandante  
//AND PERIODO = :ll_anio  
//AND SELVERS = 'X' 
//USING SQLCA;
//
//IF ISNULL(li_cantconfperiodo) THEN li_cantconfperiodo = 0
//
//IF (li_cantconfperiodo = 0) THEN
//	MessageBox(dw_datos.title,'No existe configuración de periodo para el año actual que intenta utilizar.', Exclamation!)
//	RETURN -1
//END IF
//
//SELECT PERIODO, VERSION 
//INTO :ll_periodo, :ll_version  
//FROM Z4INVVERS@sini 
//WHERE MANDT = :ls_mandante  
//AND PERIODO = :ll_anio  
//AND SELVERS = 'X' 
//USING SQLCA;
//
////Verificando que el código de centro gestor exista en el periodo y versión actual del año en SAP.
////SELECT COUNT(NROPROY)
////INTO :li_rsw1
////FROM Z4FICNAM@SINI
////WHERE MANDT = :ls_mandante  
////AND ANOPROY = :ll_periodo
////AND FICTR_PRY = :ls_centrogestor
////USING SQLCA;
//
////13.12.18 MCZ
//SELECT COUNT(*)
//INTO :li_rsw1
//FROM FMFCTRT@SINI
//WHERE MANDT = :ls_mandante  
//AND FICTR = :ls_centrogestor
//USING SQLCA;
////13.12.18 MCZ
//
//IF ISNULL(li_rsw1) THEN li_rsw1 = 0
//IF li_rsw1 <= 0 THEN
//	 MessageBox(dw_datos.title,'No existe información en SAP del proyecto con el centro gestor indicado.', Exclamation!)
//	 RETURN -1
//END IF
//
//SELECT NROPROY 
//INTO :ll_codproy 
//FROM Z4FICNAM@SINI 
//WHERE MANDT = :ls_mandante 
//AND ANOPROY = :ll_periodo
//AND FICTR_PRY = :ls_centrogestor
//USING SQLCA;
//
//dw_datos.setitem(1,"n_codproysap", ll_codproy)
//dw_datos.setitem(1,"n_aniosap", ll_periodo)
//
RETURN 1
end function

public subroutine wf_calcular_porcentajes_proy ();//
Long		ll_tot_registros, ll_fila
Double	ldo_n_avanceesti, ldo_n_avancereal, ldo_tot_estimada, ldo_tot_real
Double	ldo_promedio_esti, ldo_promedio_real

if tab_2.tabpage_6.dw_detalle_actividad.RowCount() > 0 then
	
	tab_2.tabpage_6.dw_detalle_actividad.accepttext( )
	
	ll_tot_registros	= tab_2.tabpage_6.dw_detalle_actividad.RowCount()
	For ll_fila = 1 to ll_tot_registros
		ldo_n_avanceesti	=	tab_2.tabpage_6.dw_detalle_actividad.object.n_avanceesti[ll_fila]
		ldo_n_avancereal	=  tab_2.tabpage_6.dw_detalle_actividad.object.n_avancereal[ll_fila]
		if isnull(ldo_n_avanceesti) then ldo_n_avanceesti = 0
		if isnull(ldo_n_avancereal) then ldo_n_avancereal = 0
		
		ldo_tot_estimada	= ldo_tot_estimada + ldo_n_avanceesti
		ldo_tot_real			= ldo_tot_real + ldo_n_avancereal	
	Next
	ldo_promedio_esti	= ldo_tot_estimada / ll_tot_registros
	ldo_promedio_real= ldo_tot_real / ll_tot_registros
else
	ldo_promedio_esti		= 0 
	ldo_promedio_real	= 0
end if
	
dw_datos.object.n_avanceesti[dw_datos.getrow()] = ldo_promedio_esti
dw_datos.object.n_avancereal[dw_datos.getrow()] = ldo_promedio_real

end subroutine

on w_edt_proyecto.create
int iCurrent
call super::create
this.sle_fecha=create sle_fecha
this.em_viable=create em_viable
this.dw_delete_poblacion=create dw_delete_poblacion
this.dw_fisico_financiero=create dw_fisico_financiero
this.st_1=create st_1
this.dw_sunnas=create dw_sunnas
this.tab_2=create tab_2
this.dw_conexiones_domiciliaria=create dw_conexiones_domiciliaria
this.dw_tot_poblacion=create dw_tot_poblacion
this.dw_check=create dw_check
this.tab_1=create tab_1
this.pb_salir=create pb_salir
this.pb_grabar=create pb_grabar
this.dw_cabecera=create dw_cabecera
this.gb_1=create gb_1
this.gb_2=create gb_2
this.dw_datos=create dw_datos
this.gb_3=create gb_3
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.sle_fecha
this.Control[iCurrent+2]=this.em_viable
this.Control[iCurrent+3]=this.dw_delete_poblacion
this.Control[iCurrent+4]=this.dw_fisico_financiero
this.Control[iCurrent+5]=this.st_1
this.Control[iCurrent+6]=this.dw_sunnas
this.Control[iCurrent+7]=this.tab_2
this.Control[iCurrent+8]=this.dw_conexiones_domiciliaria
this.Control[iCurrent+9]=this.dw_tot_poblacion
this.Control[iCurrent+10]=this.dw_check
this.Control[iCurrent+11]=this.tab_1
this.Control[iCurrent+12]=this.pb_salir
this.Control[iCurrent+13]=this.pb_grabar
this.Control[iCurrent+14]=this.dw_cabecera
this.Control[iCurrent+15]=this.gb_1
this.Control[iCurrent+16]=this.gb_2
this.Control[iCurrent+17]=this.dw_datos
this.Control[iCurrent+18]=this.gb_3
end on

on w_edt_proyecto.destroy
call super::destroy
destroy(this.sle_fecha)
destroy(this.em_viable)
destroy(this.dw_delete_poblacion)
destroy(this.dw_fisico_financiero)
destroy(this.st_1)
destroy(this.dw_sunnas)
destroy(this.tab_2)
destroy(this.dw_conexiones_domiciliaria)
destroy(this.dw_tot_poblacion)
destroy(this.dw_check)
destroy(this.tab_1)
destroy(this.pb_salir)
destroy(this.pb_grabar)
destroy(this.dw_cabecera)
destroy(this.gb_1)
destroy(this.gb_2)
destroy(this.dw_datos)
destroy(this.gb_3)
end on

event open;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento Open - Recibir los parámetros de la ventana de bandeja y recuperar
								  los datos del registro seleccionado o inicializar los obejtos y variables de instancia o comunes
Fecha		    					: 02-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		02-10-2017		Versión inicial
cayauja		20.03.23			SED-FON-127 (RSIS32,RSIS43,RSIS45)
--------------------------------------------------------------------------------------------------------------
*/
This.Settoolbar( 1, false)

Long 		ll_fila, ll_row, ll_row_filtro
Long		ll_codigo_clase, ll_codigo_fase, ll_codigo_etapa
Integer 	li_nulo, li_tipoinv
DataWindowChild	ldwc_object, ldwc_clasti
DataWindowChild ldwc_convenio_det

This.x=0
This.y=0

//Redimensionamiento de ventana - INI
Long ll_Height, ll_Width 
ll_Height = w_principal.WorkSpaceHeight()
ll_Width = w_principal.WorkSpaceWidth()

This.width = ll_Width - 20
This.height = ll_Height - 250

tab_2.width = width - 80 
//tab_2.height = height - tab_2.y - 450
//tab_2.tp_mnto.dw_datos.width = width - 150
//tab_2.tp_mnto.dw_filtro.width = width - 120
//tab_2.tp_mnto.dw_datos.height = height - tab_2.tp_mnto.dw_datos.y - 600
//tab_2.tp_historial.dw_historial.width = width - 150
//tab_2.tp_historial.dw_historial.height = height - tab_2.tp_historial.dw_historial.y - 600
//Redimensionamiento de ventana - FIN

il_tamaño_tab 	= tab_2.height
il_tamaño_win	= this.height

dw_cabecera.SetTransObject(SQLCA)
dw_datos.SetTransObject(SQLCA)
dw_sunnas.SetTransObject(SQLCA)
dw_fisico_financiero.SetTransObject(SQLCA)

tab_1.tabpage_1.dw_nombre.SetTransObject(SQLCA)
tab_1.tabpage_2.dw_justificacion.SetTransObject(SQLCA)
tab_1.tabpage_3.dw_descripcion.SetTransObject(SQLCA)
tab_1.tabpage_4.dw_observacion.SetTransObject(SQLCA)
tab_1.tabpage_17.dw_objetivo.SetTransObject(SQLCA)

tab_2.tabpage_5.dw_contratos.SetTransObject(SQLCA)
tab_2.tabpage_6.dw_detalle_actividad.SetTransObject(SQLCA)
tab_2.tabpage_9.dw_detalle_poblacion.SetTransObject(SQLCA)
tab_2.tabpage_7.dw_detalle_metafisicas.SetTransObject(SQLCA)
tab_2.tabpage_8.dw_detalle_recursos.SetTransObject(SQLCA)
tab_2.tabpage_10.dw_detalle_financiamiento.SetTransObject(SQLCA)
tab_2.tabpage_11.dw_detalle_convenio.SetTransObject(SQLCA)
tab_2.tabpage_12.dw_detalle_informativo.SetTransObject(SQLCA)
//tab_2.tabpage_14.dw_documentos_adj.SetTransObject(SQLCA)
tab_2.tabpage_15.dw_detalle_situacion.SetTransObject(SQLCA)
tab_2.tabpage_16.dw_detalle_equipo.SetTransObject(SQLCA)

dw_tot_poblacion.SetTransObject( SQLCA)

is_Adic_modif 			= Mid(message.StringParm,1,1)
is_Tipo          			= Mid(message.StringParm,2,1)
is_fila 		  			= mid(message.StringParm,3,6)
il_codigo_proyecto	  	= Long(Mid(message.StringParm,9))

tab_2.tabpage_5.dw_contratos.GetChild('n_cconvenio', ldwc_convenio_det)
ldwc_convenio_det.SetTransObject(SQLCA)
ldwc_convenio_det.Retrieve(il_codigo_proyecto)

SELECT N_DEPTO,C_DEPTO into :il_n_depto , :is_c_depto
FROM GPO_DEPARTAMENTO 
WHERE UPPER(C_DEPTO) LIKE'%LIMA%' AND ROWNUM = 1;

SELECT N_PROVINCIA,C_PROVINCIA into :il_n_provincia, :is_c_provincia 
FROM GPO_PROVINCIA 
WHERE n_depto = :il_n_depto 
AND UPPER(C_PROVINCIA) LIKE'%LIMA%' 
AND ROWNUM = 1;



//A: Adicionar		M: Modificar
IF is_adic_modif='A' THEN
	This.Title='Registrar Proyecto'
	dw_cabecera.insertrow(0)
	dw_datos.InsertRow(0)	
	dw_sunnas.InsertRow(0)	
	dw_fisico_financiero.InsertRow(0)
	// insertamos registros en el datawindow conexiones ya que es un registro nuevo
	dw_conexiones_domiciliaria.dataObject = 'dw_edt_proyecto_conexionesdomici'
	ll_row	=	dw_conexiones_domiciliaria.InsertRow(0)
	dw_conexiones_domiciliaria.setitem(ll_row,'nombre','Alcantarillado:')
	ll_row	=	dw_conexiones_domiciliaria.InsertRow(0)
	dw_conexiones_domiciliaria.setitem(ll_row,'nombre','Agua potable:')

	tab_1.tabpage_1.dw_nombre.InsertRow(0)
	tab_1.tabpage_2.dw_justificacion.InsertRow(0)
	tab_1.tabpage_3.dw_descripcion.InsertRow(0)
	tab_1.tabpage_4.dw_observacion.InsertRow(0)
	tab_1.tabpage_17.dw_objetivo.InsertRow(0)
//	tab_2.tabpage_5.dw_contratos.Retrieve(0)
//	tab_2.tabpage_6.dw_detalle_actividad.Retrieve(0)
//	tab_2.tabpage_9.dw_detalle_poblacion.Retrieve(0)
//	tab_2.tabpage_7.dw_detalle_metafisicas.Retrieve(0)
//	tab_2.tabpage_8.dw_detalle_recursos.Retrieve(0)
//	tab_2.tabpage_10.dw_detalle_financiamiento.Retrieve(0)
//	tab_2.tabpage_11.dw_detalle_convenio.Retrieve(0)
//	tab_2.tabpage_12.dw_detalle_entregable.Retrieve(0)
//	tab_2.tabpage_14.dw_documentos_adj.Retrieve(0)
//	tab_2.tabpage_15.dw_detalle_situacion.Retrieve(0)
//	tab_2.tabpage_16.dw_detalle_equipo.Retrieve(0)
	dw_check.insertrow(0)
	dw_tot_poblacion.INSERTROW(0)
	ll_fila=dw_cabecera.RowCount()
	dw_cabecera.ScrollToRow(ll_fila)
	
	// Habilitar Campos
	f_protegecol(dw_cabecera,'nombre_corto','N','S')
	f_protegecol(dw_cabecera,'c_dalias','N','S')
	f_protegecol(dw_tot_poblacion,'n_pdirectae','N','S')
	f_protegecol(dw_tot_poblacion,'n_pindirecte','N','S')
	f_protegecol(tab_1.tabpage_1.dw_nombre,'nombre_proyecto','N','S')
	f_protegecol(tab_1.tabpage_2.dw_justificacion,'justificacion','N','S')
	f_protegecol(tab_1.tabpage_3.dw_descripcion,'descripcion','N','S')
	f_protegecol(tab_1.tabpage_4.dw_observacion,'observacion','N','S')		
	f_protegecol(tab_1.tabpage_17.dw_objetivo,'objetivo','N','S')		
	f_protegecol(dw_datos,'centro_gestor','N','S')	
	f_protegecol(dw_datos,'n_nprioridad','N','S')
	f_protegecol(dw_datos,'n_codclasepr','N','N')  //MCZ 29.08.18
	f_protegecol(dw_datos,'c_cproyecto2','N','S')
	f_protegecol(dw_datos,'n_costoestim','N','S')
	f_protegecol(dw_datos,'financiamiento','N','S')
	f_protegecol(dw_datos,'n_codtipprog','N','S')
	f_protegecol(dw_datos,'n_unidadform','N','S')
	f_protegecol(dw_datos,'n_unidadejec','N','S')
//	f_protegecol(dw_datos,'n_codtipopro','S','S')  //MCZ 29.08.18
	f_protegecol(dw_datos,'n_cnormaprio','N','S')
	f_protegecol(dw_datos,'n_codtipobra','N','S')
//	f_protegecol(dw_datos,'c_ddesestima','N','S')  //MCZ 08.03.19
	dw_check.enabled = true
	dw_datos.getchild('n_codclasepr',ldwc_clasti)
	ldwc_clasti.settransobject(sqlca)
	ldwc_clasti.retrieve()
	ldwc_clasti.insertrow(1)
	ldwc_clasti.setitem(1,'n_codclasepr',0)
	ldwc_clasti.setitem(1,'c_abrclasepr','<Seleccione>')
	dw_datos.setitem(1,'n_codclasepr',0)
	f_protegecol(dw_datos,'n_coddoctec','S','S') // Nuevo Control de Cambio N° 5 / SED-FON-127
ELSE
	This.Title='Actualizar Proyecto'
	dw_cabecera.Retrieve(il_codigo_proyecto)
	tab_1.tabpage_1.dw_nombre.Retrieve(il_codigo_proyecto)	
	 ll_codigo_clase	= tab_1.tabpage_1.dw_nombre.object.N_CODCLASEPR[tab_1.tabpage_1.dw_nombre.GetRow()]
	 ll_codigo_fase	= tab_1.tabpage_1.dw_nombre.object.N_CODFASEPR[tab_1.tabpage_1.dw_nombre.GetRow()]
	 ll_codigo_etapa	= tab_1.tabpage_1.dw_nombre.object.N_CODPROCPR[tab_1.tabpage_1.dw_nombre.GetRow()]
	 dw_datos.GetChild('N_CODCLASEPR', ldwc_object)
	 ldwc_object.SetTransObject(SQLCA)
	 ldwc_object.Retrieve()
	 dw_datos.GetChild('N_CODFASEPR', ldwc_object)
	 ldwc_object.SetTransObject(SQLCA)
	 ldwc_object.Retrieve(ll_codigo_clase)
	 dw_datos.GetChild('N_CODPROCPR', ldwc_object)
	 ldwc_object.SetTransObject(SQLCA)
	 ldwc_object.Retrieve(ll_codigo_fase, ll_codigo_clase)
	 dw_datos.GetChild('N_CSITUACION', ldwc_object)
	 ldwc_object.SetTransObject(SQLCA)
	 ldwc_object.Retrieve(ll_codigo_clase, ll_codigo_fase,ll_codigo_etapa)
	
	dw_datos.Retrieve(il_codigo_proyecto)
	dw_sunnas.Retrieve(il_codigo_proyecto)
	dw_fisico_financiero.Retrieve(il_codigo_proyecto)
	
	tab_1.tabpage_2.dw_justificacion.Retrieve(il_codigo_proyecto)
	tab_1.tabpage_3.dw_descripcion.Retrieve(il_codigo_proyecto)
	tab_1.tabpage_4.dw_observacion.Retrieve(il_codigo_proyecto)
	tab_1.tabpage_17.dw_objetivo.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_5.dw_contratos.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_6.dw_detalle_actividad.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_9.dw_detalle_poblacion.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_7.dw_detalle_metafisicas.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_8.dw_detalle_recursos.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_10.dw_detalle_financiamiento.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_11.dw_detalle_convenio.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_12.dw_detalle_informativo.Retrieve(il_codigo_proyecto)
//	tab_2.tabpage_14.dw_documentos_adj.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_15.dw_detalle_situacion.Retrieve(il_codigo_proyecto)
	tab_2.tabpage_16.dw_detalle_equipo.Retrieve(il_codigo_proyecto)
	
	ll_fila = dw_check.InsertRow(0)
	dw_check.object.pmo[ll_fila] 	=  dw_datos.object.N_IPPMO[dw_datos.getrow()]
	dw_check.object.pmi[ll_fila] 	=  dw_datos.object.N_IPPMI[dw_datos.getrow()]
	dw_check.object.mvc[ll_fila] 	=  dw_datos.object.N_ICONVEMVCS[dw_datos.getrow()] 
	setnull(li_nulo)
	if  dw_datos.object.n_nprioridad[dw_datos.getrow()]  	= 0 then dw_datos.object.n_nprioridad[dw_datos.getrow()] = li_nulo
	if  dw_datos.object.financiamiento[dw_datos.getrow()]  	= 0 then dw_datos.object.financiamiento[dw_datos.getrow()] = li_nulo
	if  dw_datos.object.n_csituacion[dw_datos.getrow()]  		= 0 then dw_datos.object.n_csituacion[dw_datos.getrow()] = li_nulo
//	dw_tot_poblacion.RETRIEVE(il_codigo_proyecto, dw_datos.OBJECT.n_codclasepr[ll_fila] )
	dw_tot_poblacion.RETRIEVE(il_codigo_proyecto)
	
	// Conexiones Domiciliarias
	dw_conexiones_domiciliaria.dataObject = 'dw_edt_proyecto_metafisicos'
	dw_conexiones_domiciliaria.SetTransObject( SQLCA)
	dw_conexiones_domiciliaria.RETRIEVE(il_codigo_proyecto, dw_datos.OBJECT.n_codclasepr[ll_fila] )
	
	li_tipoinv = dw_datos.object.n_codclasepr[dw_datos.getrow()]
	il_clase = li_tipoinv
	// Habilitar y/o Deshabilitar Campos segun el Estado del registro
	IF dw_datos.object.n_estado[dw_datos.Getrow()] = 0 THEN 
/* MCZ 08.03.19		
		if long(dw_datos.Object.n_cestadopry[dw_datos.Getrow()]) = 5 then
			dw_datos.Modify('c_ddesestima.BackGround.Color=' + string(RGB(255,255,255)))
		else
			dw_datos.Modify('c_ddesestima.BackGround.Color=' + string(RGB(191,192,191)))
			dw_datos.Object.c_ddesestima[dw_datos.Getrow()] =""
		end if
*/
		f_protegecol(dw_cabecera,'nombre_corto','S','S')
		f_protegecol(dw_cabecera,'c_dalias','S','S')
		f_protegecol(dw_tot_poblacion,'n_pdirectae','S','S')
		f_protegecol(dw_tot_poblacion,'n_pindirecte','S','S')
		f_protegecol(tab_1.tabpage_1.dw_nombre,'nombre_proyecto','S','S')
		f_protegecol(tab_1.tabpage_2.dw_justificacion,'justificacion','S','S')
		f_protegecol(tab_1.tabpage_3.dw_descripcion,'descripcion','S','S')
		f_protegecol(tab_1.tabpage_4.dw_observacion,'observacion','S','S')	
		f_protegecol(tab_1.tabpage_17.dw_objetivo,'objetivo','S','S')		
		f_protegecol(dw_datos,'centro_gestor','S','S')	
		f_protegecol(dw_datos,'n_nprioridad','S','S')
		f_protegecol(dw_datos,'n_codclasepr','N','N')  //MCZ 06.09.18 estaba como S,S
		f_protegecol(dw_datos,'c_cproyecto2','S','S')
		f_protegecol(dw_datos,'n_costoestim','S','S')
		f_protegecol(dw_datos,'financiamiento','S','S')
		f_protegecol(dw_datos,'n_codtipprog','S','S')
		f_protegecol(dw_datos,'n_unidadform','S','S')
		f_protegecol(dw_datos,'n_unidadejec','S','S')
//		f_protegecol(dw_datos,'n_codtipopro','N','S')  //MCZ 05.09.18
		f_protegecol(dw_datos,'n_cnormaprio','S','S')
		f_protegecol(dw_datos,'n_codtipobra','S','S')
//		f_protegecol(dw_datos,'c_ddesestima','S','S')  //MCZ 08.03.19
		dw_datos.enabled 	= false
		dw_check.enabled 	= false
		dw_fisico_financiero.enabled = false
		dw_sunnas.enabled = false
		tab_2.tabpage_5.dw_contratos.enabled = false
		tab_2.tabpage_6.dw_detalle_actividad.enabled = false
		tab_2.tabpage_9.dw_detalle_poblacion.enabled = false
		tab_2.tabpage_7.dw_detalle_metafisicas.enabled = false
		tab_2.tabpage_8.dw_detalle_recursos.enabled = false
		tab_2.tabpage_10.dw_detalle_financiamiento.enabled = false
		tab_2.tabpage_11.dw_detalle_convenio.enabled = false
		tab_2.tabpage_12.dw_detalle_informativo.enabled = false
	//	tab_2.tabpage_14.dw_documentos_adj.enabled = false
		tab_2.tabpage_15.dw_detalle_situacion.enabled = false
		tab_2.tabpage_16.dw_detalle_equipo.enabled = false		
		
	ELSE
		f_protegecol(dw_cabecera,'nombre_corto','N','S')
		f_protegecol(dw_cabecera,'c_dalias','N','S')
		f_protegecol(dw_tot_poblacion,'n_pdirectae','N','S')
		f_protegecol(dw_tot_poblacion,'n_pindirecte','N','S')		
		f_protegecol(tab_1.tabpage_1.dw_nombre,'nombre_proyecto','N','S')
		f_protegecol(tab_1.tabpage_2.dw_justificacion,'justificacion','N','S')
		f_protegecol(tab_1.tabpage_3.dw_descripcion,'descripcion','N','S')
		f_protegecol(tab_1.tabpage_4.dw_observacion,'observacion','N','S')		
		f_protegecol(tab_1.tabpage_17.dw_objetivo,'objetivo','N','S')		
		f_protegecol(dw_datos,'centro_gestor','N','S')	
		f_protegecol(dw_datos,'n_nprioridad','N','S')
		f_protegecol(dw_datos,'n_codclasepr','N','N')	// Inhabilitamos para que no se pueda modificar
		f_protegecol(dw_datos,'c_cproyecto2','N','S')
		f_protegecol(dw_datos,'n_costoestim','N','S')
		f_protegecol(dw_datos,'financiamiento','N','S')
		f_protegecol(dw_datos,'n_codtipprog','N','S')
		f_protegecol(dw_datos,'n_unidadform','N','S')
		f_protegecol(dw_datos,'n_unidadejec','N','S')
//		f_protegecol(dw_datos,'n_codtipopro','N','S')
		f_protegecol(dw_datos,'n_cnormaprio','N','S')
		f_protegecol(dw_datos,'n_codtipobra','N','S')		
//		f_protegecol(dw_datos,'c_ddesestima','N','S')  //MCZ 08.03.19
		dw_datos.enabled 	= true
		dw_check.enabled 	= true
		dw_fisico_financiero.enabled = true
		dw_sunnas.enabled = true
		tab_2.tabpage_5.dw_contratos.enabled = true
		tab_2.tabpage_6.dw_detalle_actividad.enabled = true
		tab_2.tabpage_9.dw_detalle_poblacion.enabled = true
		tab_2.tabpage_7.dw_detalle_metafisicas.enabled = true
		tab_2.tabpage_8.dw_detalle_recursos.enabled = true
		tab_2.tabpage_10.dw_detalle_financiamiento.enabled = true
		tab_2.tabpage_11.dw_detalle_convenio.enabled = true
		tab_2.tabpage_12.dw_detalle_informativo.enabled = true
//		tab_2.tabpage_14.dw_documentos_adj.enabled = true
		tab_2.tabpage_15.dw_detalle_situacion.enabled = true
		tab_2.tabpage_16.dw_detalle_equipo.enabled = true
/* MCZ 08.03.19		
		if long(dw_datos.Object.n_cestadopry[dw_datos.Getrow()]) = 5 then
			dw_datos.Modify('c_ddesestima.BackGround.Color=' + string(RGB(255,255,255)))
		else
			dw_datos.Modify('c_ddesestima.BackGround.Color=' + string(RGB(191,192,191)))
			dw_datos.Object.c_ddesestima[dw_datos.Getrow()] =""
		end if
*/		
//----------------------------------------------------------
//Nuevo Control de Cambio N° 5 / SED-FON-127

		long ll_fase
		ll_fase =	dw_datos.object.n_codfasepr[dw_datos.Getrow()]
		IF ll_fase = 1 then 
			f_protegecol(dw_datos,'n_coddoctec','N','S') 
			dw_datos.settaborder('n_coddoctec',240)
		else
			f_protegecol(dw_datos,'n_coddoctec','S','S') 
			dw_datos.settaborder('n_coddoctec',0)
		end if
//----------------------------------------------------------		
	END IF
	
END IF

IF is_Tipo ='C' THEN
	pb_grabar.Enabled=False
	f_protegedw(dw_datos, 'S', 'S')
	
	//SED-FON-127
	f_protegedw(dw_cabecera, 'S', 'S')	
	f_protegedw(dw_tot_poblacion, 'S', 'S')		
	f_protegedw(dw_conexiones_domiciliaria, 'S', 'S')		
	f_protegedw(dw_check, 'S', 'S')
	tab_1.tabpage_1.enabled = false
	tab_1.tabpage_17.enabled = false
	tab_2.tabpage_5.enabled = false
	tab_2.tabpage_6.enabled = false
	tab_2.tabpage_7.enabled = false
	tab_2.tabpage_8.enabled = false
	tab_2.tabpage_9.enabled = false
	tab_2.tabpage_10.enabled = false
	tab_2.tabpage_11.enabled = false
	tab_2.tabpage_12.enabled = false
	tab_2.tabpage_13.enabled = false
	tab_2.tabpage_14.enabled = false
	tab_2.tabpage_15.enabled = false
	tab_2.tabpage_16.enabled = false

		
END IF

IF is_Tipo ='S' THEN // Modo consulta 
	pb_grabar.Enabled=False
	f_protegedw(dw_datos, 'S', 'S')
	
	//SED-FON-127
	f_protegedw(dw_cabecera, 'S', 'S')	
	f_protegedw(dw_tot_poblacion, 'S', 'S')		
	f_protegedw(dw_conexiones_domiciliaria, 'S', 'S')		
	f_protegedw(dw_check, 'S', 'S')

	//SED-FON-127 14.04.2023
	//Inicio
	tab_1.tabpage_1.dw_nombre.enabled = false
	tab_1.tabpage_17.dw_objetivo.enabled = false
	
	tab_2.tabpage_5.dw_contratos.enabled = false
	tab_2.tabpage_6.dw_detalle_actividad.enabled = false
	tab_2.tabpage_7.dw_detalle_metafisicas.enabled = false
	tab_2.tabpage_8.dw_detalle_recursos.enabled = false
	tab_2.tabpage_9.dw_detalle_poblacion.enabled = false
	tab_2.tabpage_10.dw_detalle_financiamiento.enabled = false
	tab_2.tabpage_11.dw_detalle_convenio.enabled = false
	tab_2.tabpage_12.dw_detalle_informativo.enabled = false
	tab_2.tabpage_14.dw_documentos_adj.enabled = false
	tab_2.tabpage_15.dw_detalle_situacion.enabled = false
	tab_2.tabpage_16.dw_detalle_equipo.enabled = false
	//Fin
END IF

/* MCZ 22.03.19
IF li_tipoinv = 3 THEN  //Tipo de Inversion = IOARR?
	f_protegecol(dw_datos,'n_codtipopro','N','N')
ELSE
	f_protegecol(dw_datos,'n_codtipopro','S','S')
END IF
*/

dw_datos.GetChild('n_codtipopro', ldwc_clasti)
dw_datos.event ue_dddw('n_codclasepr', ldwc_clasti)

//A: Adicionar		M: Modificar
IF is_adic_modif='A' THEN
	tab_2.height 	= 150
	this.height 		= il_tamaño_win	
ELSE
	if tab_2.tabpage_6.dw_detalle_actividad.RowCount()=0 and tab_2.tabpage_9.dw_detalle_poblacion.RowCount()=0 and &
	   tab_2.tabpage_7.dw_detalle_metafisicas.RowCount()=0 and tab_2.tabpage_8.dw_detalle_recursos.RowCount()=0 and &
	   tab_2.tabpage_10.dw_detalle_financiamiento.RowCount() = 0 and tab_2.tabpage_11.dw_detalle_convenio.RowCount()=0 and &
	   tab_2.tabpage_15.dw_detalle_situacion.RowCount()=0 and &
	   tab_2.tabpage_5.dw_contratos.RowCount()=0 and &
	   tab_2.tabpage_16.dw_detalle_equipo.RowCount()=0 then

	   tab_2.height 	= 150 
	   this.height 	=  il_tamaño_win 
	else
		tab_2.height = il_tamaño_tab
		this.height = this.height + il_tamaño_tab
	end if	
	// Obtener % Avance Estimado y % Avance Real
	if tab_2.tabpage_6.dw_detalle_actividad.RowCount() > 0 then
		wf_calcular_porcentajes_proy()
	end if
END IF

//------------------------------------------------------------------------------
//---- SED-FON-127 ---------------------------------------------------------
//------NUEVO CONTRO DE CAMBIOS N° 7
date ld_viable
ld_viable = dw_datos.Object.d_fviabilidad[dw_datos.Getrow()]

IF Isnull(ld_viable) THEN
	sle_fecha.visible = true
ELSE
	em_viable.text = string(ld_viable,'dd/mm/yyyy')
	sle_fecha.visible = false
END IF

//------------------------------------------------------------------------------
dw_datos.SetItemStatus( dw_datos.Getrow(), 0, Primary!, NotModified!)
dw_cabecera.SetFocus()

end event

event closequery;call super::closequery;long	ll_o

if ib_boton = true then 
	messagebox(dw_datos.title, "No puede cerrar la ventana hasta que finalice la grabación" )
	return 1
else
	if not ib_close then
		If wf_validar_cambios() = 1 then
			return 0	// Cerrar 
		else
			return 1	// no cerrar
		End If
	else
	
	end if
end if
end event

event activate;call super::activate;This.WindowState = Maximized!
This.Settoolbar( 1, false)
end event

type sle_fecha from singlelineedit within w_edt_proyecto
integer x = 1678
integer y = 1380
integer width = 503
integer height = 92
integer taborder = 200
integer textsize = -9
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 33554432
long backcolor = 12632256
boolean displayonly = true
borderstyle borderstyle = stylelowered!
end type

type em_viable from editmask within w_edt_proyecto
integer x = 1669
integer y = 1380
integer width = 512
integer height = 88
integer taborder = 190
integer textsize = -9
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 33554432
boolean enabled = false
string text = "none"
alignment alignment = center!
borderstyle borderstyle = stylelowered!
maskdatatype maskdatatype = datemask!
string mask = "dd/mm/yyyy"
end type

type dw_delete_poblacion from datawindow within w_edt_proyecto
boolean visible = false
integer x = 631
integer y = 1944
integer width = 1838
integer height = 304
integer taborder = 190
string title = "none"
string dataobject = "dw_ext_delete_poblacion"
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event constructor;SetTransObject(SQLCA)
end event

type dw_fisico_financiero from datawindow within w_edt_proyecto
boolean visible = false
integer x = 4901
integer y = 576
integer width = 695
integer height = 448
integer taborder = 190
string title = "none"
string dataobject = "dw_edt_proyecto_fisico_financiero"
boolean border = false
boolean livescroll = true
end type

event editchanged;Choose Case dwo.Name		
	Case 'n_avancepf' 
		object.n_avancepf[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_avancepf[1] = dec(data)
		
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Físico Programado no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avancepf', GetItemDecimal(GetRow(), 'n_avancepf', primary!, TRUE ))	
			SetColumn('n_avancepf')
			return
		end if
		
	Case 'n_avanceef' 
		object.n_avanceef[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_avanceef[1] = dec(data)
		
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Físico Ejecutado no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avanceef', GetItemDecimal(GetRow(), 'n_avanceef', primary!, TRUE ))	
			SetColumn('n_avanceef')
			return
		end if
		
	Case 'n_avancepi' 
		object.n_avancepi[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_avancepi[1] = dec(data)
		
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Financiero Programado no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avancepi', GetItemDecimal(GetRow(), 'n_avancepi', primary!, TRUE ))	
			SetColumn('n_avancepi')
			return
		end if
		
	Case 'n_avanceei' 
		object.n_avanceei[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_avanceei[1] = dec(data)
		
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Financiero Ejecutado no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avanceei', GetItemDecimal(GetRow(), 'n_avanceei', primary!, TRUE ))	
			SetColumn('n_avanceei')
			return
		end if
		
End Choose

end event

type st_1 from statictext within w_edt_proyecto
boolean visible = false
integer x = 37
integer y = 1376
integer width = 503
integer height = 56
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long backcolor = 15780518
string text = "Datos Ficha SUNNAS"
alignment alignment = right!
boolean focusrectangle = false
end type

type dw_sunnas from datawindow within w_edt_proyecto
boolean visible = false
integer x = 73
integer y = 1440
integer width = 1024
integer height = 96
integer taborder = 190
string title = "none"
string dataobject = "dw_edt_proyecto_sunass"
boolean border = false
boolean livescroll = true
end type

event itemchanged;if dwo.name = 'n_pppsaguasu' then
	if long(data) <= 0 then
		This.Object.n_pppsmonito[row] = 0
		This.Object.n_pppsgestio[row] = 0
	end if	
end if
end event

event editchanged;Choose Case dwo.Name		
	Case 'n_pppssanmto' 
		object.n_pppssanmto[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_pppssanmto[1] = dec(data)
	Case 'n_pppsaguasu' 
		object.n_pppsaguasu[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_pppsaguasu[1] = dec(data)
		if isnull(data) or dec(data) = 0 then
			object.n_pppsmonito[row]	= 0
			object.n_pppsgestio[row]	= 0
		end if
	Case 'n_pppsmonito' 
		object.n_pppsmonito[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_pppsmonito[1] = dec(data)
	Case 'n_pppsgestio' 
		object.n_pppsgestio[row] = abs(dec(data)) // Decimal
		dw_datos.object.n_pppsgestio[1] = dec(data)
End Choose

end event

type tab_2 from tab within w_edt_proyecto
event create ( )
event destroy ( )
event type boolean ue_pregrabar ( )
integer x = 41
integer y = 1616
integer width = 5413
integer height = 1024
integer taborder = 180
integer textsize = -8
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long backcolor = 15780518
integer selectedtab = 1
tabpage_12 tabpage_12
tabpage_6 tabpage_6
tabpage_9 tabpage_9
tabpage_7 tabpage_7
tabpage_8 tabpage_8
tabpage_10 tabpage_10
tabpage_11 tabpage_11
tabpage_5 tabpage_5
tabpage_13 tabpage_13
tabpage_14 tabpage_14
tabpage_15 tabpage_15
tabpage_16 tabpage_16
end type

on tab_2.create
this.tabpage_12=create tabpage_12
this.tabpage_6=create tabpage_6
this.tabpage_9=create tabpage_9
this.tabpage_7=create tabpage_7
this.tabpage_8=create tabpage_8
this.tabpage_10=create tabpage_10
this.tabpage_11=create tabpage_11
this.tabpage_5=create tabpage_5
this.tabpage_13=create tabpage_13
this.tabpage_14=create tabpage_14
this.tabpage_15=create tabpage_15
this.tabpage_16=create tabpage_16
this.Control[]={this.tabpage_12,&
this.tabpage_6,&
this.tabpage_9,&
this.tabpage_7,&
this.tabpage_8,&
this.tabpage_10,&
this.tabpage_11,&
this.tabpage_5,&
this.tabpage_13,&
this.tabpage_14,&
this.tabpage_15,&
this.tabpage_16}
end on

on tab_2.destroy
destroy(this.tabpage_12)
destroy(this.tabpage_6)
destroy(this.tabpage_9)
destroy(this.tabpage_7)
destroy(this.tabpage_8)
destroy(this.tabpage_10)
destroy(this.tabpage_11)
destroy(this.tabpage_5)
destroy(this.tabpage_13)
destroy(this.tabpage_14)
destroy(this.tabpage_15)
destroy(this.tabpage_16)
end on

event type boolean ue_pregrabar();Long		ll_contar, ll_contar2
UserObject	luo_tabpage

FOR ll_contar = 1 to UPPERBOUND( control ) 			
	luo_tabpage	= control[ll_contar]
	IF NOT (luo_tabpage.visible) THEN CONTINUE
	
	for ll_contar2 = 1 to UpperBound(luo_tabpage.Control )
		if luo_tabpage.Control[ll_contar2].TypeOf() = DataWindow! then
			if luo_tabpage.Control[ll_contar2].ClassName() <> 'dw_detalle_informativo' then
				if NOT luo_tabpage.Control[ll_contar2].Dynamic Event ue_pregrabar() then
						return FALSE
				end if
			end if
		end if
	next
NEXT
	
RETURN TRUE
end event

type tabpage_12 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Etapas"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_informativo dw_detalle_informativo
end type

on tabpage_12.create
this.dw_detalle_informativo=create dw_detalle_informativo
this.Control[]={this.dw_detalle_informativo}
end on

on tabpage_12.destroy
destroy(this.dw_detalle_informativo)
end on

type dw_detalle_informativo from datawindow within tabpage_12
integer x = 55
integer y = 56
integer width = 4169
integer height = 768
integer taborder = 80
string title = "none"
string dataobject = "dw_edt_proyecto_informativo"
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event doubleclicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de edición
//Fecha		    					: 21-11-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		21-11-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//Integer	li_estado, li_count
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//if This.RowCount() <= 0 then Return
//if row >0 and row <= RowCount() then
//	ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//	IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//		if UpperBound(gs_window[] ) > 0 then
//			if gs_window[7] = 'w_edt_controlentregable' then
//				Messagebox("Aviso", "La ventana: '"+ gs_window_title[7] + "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//		end if
//		lstr_arg.arg_long[1] 	=ll_codigo	// Código proyecto
//		lstr_arg.arg_long[2] 	=this.object.n_citemdetp[this.GetRow() ]		// Código del entregable
//		lstr_arg.arg_long[3] 	=this.object.n_citemdetda[this.GetRow() ]	// Código del Item de la Actividad
//		lstr_arg.arg_string[1] ='A'			// Tipo de modificación A: adicionar, M:modificar
//		lstr_arg.arg_string[2] ='M'			// Tipo de acceso
//		li_estado = this.GetItemNumber(row,'n_estado')
//		
//		IF li_estado <> 1 then
//			lstr_arg.arg_string[2] = 'C'
//		else
//			lstr_arg.arg_string[1] = 'M'
//		end if
//		Openwithparm(w_edt_controlentregable_response, lstr_arg)
//		
//		ls_actualizar_dw	= Message.stringparm
//		if ls_actualizar_dw = 'SI' then
//			this.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//		end if
//	END IF
//end if
//
//
end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if
end event

event buttonclicked;if dwo.Name = 'b_insert' then
	ib_insert = true
end if
end event

event retrieveend;This.ResetUpdate()
end event

type tabpage_6 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Actividades"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
cb_actividad cb_actividad
dw_detalle_actividad dw_detalle_actividad
end type

on tabpage_6.create
this.cb_actividad=create cb_actividad
this.dw_detalle_actividad=create dw_detalle_actividad
this.Control[]={this.cb_actividad,&
this.dw_detalle_actividad}
end on

on tabpage_6.destroy
destroy(this.cb_actividad)
destroy(this.dw_detalle_actividad)
end on

type cb_actividad from commandbutton within tabpage_6
boolean visible = false
integer x = 55
integer y = 752
integer width = 494
integer height = 96
integer taborder = 180
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Actividad .."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//			if gs_window[2] = 'w_edt_detactividad' then
//				Messagebox("Aviso", "La ventana: '" + gs_window_title[2] +  "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//	end if
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_detactividad_response, lstr_arg)
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_6.dw_detalle_actividad.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF
//
end event

type dw_detalle_actividad from datawindow within tabpage_6
event type boolean ue_pregrabar ( )
event type boolean ue_grabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 80
string title = "none"
string dataobject = "dw_mnto_detactividad_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_n_codfasepr, ll_n_codprocpr, ll_n_codactpr,  ll_porc_avance
Date		ld_ini_proy, ld_fin_proy
Date  		ld_ini_est, ld_fin_est, ld_ini_real, ld_fin_real				
DwItemStatus	ldwis_object

This.AcceptText()
ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')		

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN
		// Fase
		ll_n_codfasepr	= This.GetItemNumber(ll_fila, 'n_codfasepr')
		if isnull(ll_n_codfasepr) or ll_n_codfasepr = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Fase en el detalle de actividad.")
			Tab_2.SelectTab(2)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Etapa
		ll_n_codprocpr	= This.GetItemNumber(ll_fila, 'n_codprocpr')
		if isnull(ll_n_codprocpr) or ll_n_codprocpr = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Etapa en el detalle de actividad.")
			Tab_2.SelectTab(2)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if		
		// Actividad
		ll_n_codactpr	= This.GetItemNumber(ll_fila, 'n_codactpr')
		if isnull(ll_n_codactpr) or ll_n_codactpr = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Actividad en el detalle de actividad.")
			Tab_2.SelectTab(2)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
					
		// % de Avance Estimado
		ll_porc_avance	= object.n_avanceesti[ll_fila]
		if isnull(ll_porc_avance) then ll_porc_avance = 0
		if ll_porc_avance > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Estimado no puede ser mayor al 100%." )
			Tab_2.SelectTab(2)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn('n_avanceesti')
			RETURN FALSE
		end if	
		
		// % de Avance Real
		ll_porc_avance	= object.n_avancereal[ll_fila]
		if isnull(ll_porc_avance) then ll_porc_avance = 0
		if ll_porc_avance > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Real no puede ser mayor al 100%." )
			Tab_2.SelectTab(2)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn('n_avancereal')	
			RETURN FALSE
		end if	
		
		// Control de Fechas		
		ld_ini_est			= Date(Object.d_finicioe[ll_fila])
		ld_fin_est		= Date(Object.d_ffine[ll_fila])
		ld_ini_real		= Date(Object.d_finicior[ll_fila])
		ld_fin_real		= Date(Object.d_ffinr[ll_fila])
							
		// FECHA ESTIMADA
				if date(ld_ini_est) < ld_ini_proy then
					Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
					Tab_2.SelectTab(2)
					SetColumn('d_finicioe')
					return false
				elseif date(ld_ini_est) > ld_fin_proy then
					Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
					Tab_2.SelectTab(2)
					SetColumn('d_finicioe')
					return	 false	
				elseif  date(ld_ini_est) > ld_fin_est then
					Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser mayor a la Fecha Fin Estimada." )	
					Tab_2.SelectTab(2)
					SetColumn('d_finicioe')
					return false	
				elseif isnull(ld_ini_est) then
					Messagebox(dw_datos.title, "Debe de ingresar la Fecha Inicio Estimada." )	
					Tab_2.SelectTab(2)
					SetColumn('d_finicioe')
					return false	
				end if	
		
				if date(ld_fin_est) < ld_ini_proy then
					Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
					Tab_2.SelectTab(2)
					SetColumn('d_ffine')
					return false
				elseif date(ld_fin_est) > ld_fin_proy then
					Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
					Tab_2.SelectTab(2)
					SetColumn('d_ffine')
					return false
				elseif date(ld_fin_est) < ld_ini_est then
					Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio Estimada." )
					Tab_2.SelectTab(2)
					SetColumn('d_ffine')
					return false	
				elseif isnull(ld_fin_est) then
					Messagebox(dw_datos.title, "Debe de ingresar la Fecha Fin Estimada." )	
					Tab_2.SelectTab(2)
					SetColumn('d_ffine')
					return false	
				end if	
				
		// FECHA REAL
/*				if date(ld_ini_real) < ld_ini_proy then
					Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser menor a la Fecha Inicio del Proyecto." )
					Tab_2.SelectTab(2)
					SetColumn('d_finicior')
					return false
				elseif date(ld_ini_real) > ld_fin_proy then
					Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser mayor a la Fecha Fin del Proyecto." )
					Tab_2.SelectTab(2)
					SetColumn('d_finicior')
					return false
				elseif date(ld_ini_real) > ld_fin_real then
					Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser mayor a la Fecha Fin Real." )
					Tab_2.SelectTab(2)
					SetColumn('d_finicior')
					return false
				elseif isnull(ld_ini_real) then
					Messagebox(dw_datos.title, "Debe de ingresar La Fecha Inicio Real." )
					Tab_2.SelectTab(2)
					SetColumn('d_finicior')
					return false	
				end if	
		
				if date(ld_fin_real) < ld_ini_proy then
					Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio del Proyecto." )
					Tab_2.SelectTab(2)
					SetColumn('d_ffinr')
					return false
				elseif isnull(ld_fin_real) then
					Messagebox(dw_datos.title, "Debe de ingresar la Fecha Fin Real." )
					Tab_2.SelectTab(2)
					SetColumn('d_ffinr')
					return false */ //MCZ 15.04.2019
					
//				elseif date(ld_fin_real) > ld_fin_proy then
//					Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser mayor a la Fecha Fin del Proyecto." )
//					Tab_2.SelectTab(2)
//					SetColumn('d_ffinr')
//					return false
//				elseif date(ld_fin_real) < ld_ini_real then
//					Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio Real." )
//					Tab_2.SelectTab(2)
//					SetColumn('d_ffinr')
//					return false				
//				end if	
	END IF
NEXT

RETURN TRUE
end event

event type boolean ue_grabar();Datetime		ld_d_finicioe, ld_d_ffine, ld_d_finicior, ld_d_ffinr, ld_d_flineabase
String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_c_npredeceso, ls_c_dobs, ls_pi_a_nomprg, ls_usuario
Integer	li_pi_n_estado
Long		ll_n_citemdetp, ll_n_codfasepr, ll_n_codprocpr,ll_n_codactpr, ll_n_cunidad , ll_n_codarea, ll_n_codrecurso 
Long		ll_n_codestado, ll_n_lineabase, ll_n_incencpce, ll_n_incencpcr, ll_codigo
Double	ldou_n_duracione, ldou_n_trabajoe, ldou_n_duracionr, ldou_n_trabajor, ldou_n_avanceesti, ldou_n_avancereal
Double	ldou_n_costoestim, ldou_n_costoreal
Boolean	lb_result = false
String		ls_error, ls_spbd
Long		ll_fila, ll_n_cproyecto, ll_fila_dws, ll_nulo
DwItemStatus	ldwis_object
DataStore	ldws_store

setnull(ll_nulo)
This.accepttext( )
//IF This.ModifiedCount() = 0 AND This.DeletedCount() = 0 THEN 	RETURN FALSE

ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
			
	ll_n_citemdetp		= This.object.N_CITEMDETP[ll_fila]
	ll_n_codfasepr		= This.object.N_CODFASEPR[ll_fila]
	ll_n_codprocpr		= This.object.N_CODPROCPR[ll_fila]
	ll_n_codactpr		= This.object.N_CODACTPR[ll_fila]
	ldou_n_duracione	= This.object.N_DURACIONE[ll_fila]
	ldou_n_trabajoe	= This.object.N_TRABAJOE[ll_fila]
	ld_d_finicioe			= This.object.D_FINICIOE[ll_fila]
	ld_d_ffine			= This.object.D_FFINE[ll_fila]
	ls_c_npredeceso	= trim(This.object.C_NPREDECESO[ll_fila])
	ldou_n_duracionr	= This.object.N_DURACIONR[ll_fila]
	ldou_n_trabajor	= This.object.N_TRABAJOR[ll_fila]
	ld_d_finicior			= This.object.D_FINICIOR[ll_fila]
	ld_d_ffinr			= This.object.D_FFINR[ll_fila]
	ll_n_cunidad			= This.object.N_CUNIDAD[ll_fila]
	ll_n_codarea		= This.object.N_CODAREA[ll_fila]
	ll_n_codrecurso		= This.object.N_CODRECURSO[ll_fila]
	ldou_n_avanceesti	= This.object.N_AVANCEESTI[ll_fila]
	ldou_n_avancereal	= This.object.N_AVANCEREAL[ll_fila]
	ll_n_codestado		= This.object.N_CODESTADO[ll_fila]
	ls_c_dobs			= trim(This.object.C_DOBS[ll_fila])
	ldou_n_costoestim	= This.object.N_COSTOESTIM[ll_fila]
	ldou_n_costoreal	= This.object.N_COSTOREAL[ll_fila]
	ll_n_lineabase		= This.object.N_LINEABASE[ll_fila]
	ld_d_flineabase	= This.object.D_FLINEABASE[ll_fila]
	ll_n_incencpce		= This.object.n_incencpce[ll_fila]
	ll_n_incencpcr		= This.object.n_incencpcr[ll_fila]
	li_pi_n_estado 		=  This.GetItemNumber(ll_fila,'n_estado')
	if isnull(ldou_n_duracionr)  then ldou_n_duracionr	= 0
	if isnull(ldou_n_costoestim) then ldou_n_costoestim	= 0
	if isnull(ldou_n_costoreal) then ldou_n_costoreal		= 0
	if isnull(ls_c_npredeceso) then ls_c_npredeceso	= ' '		
	if isnull(ls_c_dobs) then ls_c_dobs	= ' '
	
	if ll_n_codrecurso = 0 then ll_n_codrecurso	= ll_nulo
	ll_codigo = ll_n_citemdetp
	
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETACTIV_PROYECTO"	
		SQLCA.PKG_USP_INS_DETACTIV_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_codactpr, ldou_n_duracione, ldou_n_trabajoe, &
																 ld_d_finicioe, ld_d_ffine, ls_c_npredeceso, ldou_n_duracionr, ldou_n_trabajor, ld_d_finicior, ld_d_ffinr, ll_n_cunidad, ll_n_codarea, &
																 ll_n_codrecurso, ldou_n_avanceesti, ldou_n_avancereal, ll_n_codestado, ls_c_dobs, ldou_n_costoestim, ldou_n_costoreal, ll_n_lineabase, &
																 ll_n_incencpce, ll_n_incencpcr, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno ) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETACTIV_PROYECTO"
		SQLCA.PKG_USP_UPD_DETACTIV_PROYECTO( ls_usuario, ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_n_citemdetp, ll_n_codfasepr, ll_n_codprocpr, ll_n_codactpr, ldou_n_duracione, ldou_n_trabajoe, ld_d_finicioe , ld_d_ffine, ls_c_npredeceso, ldou_n_duracionr, ldou_n_trabajor, ld_d_finicior, ld_d_ffinr, ll_n_cunidad, ll_n_codarea, ll_n_codrecurso, ldou_n_avanceesti, ldou_n_avancereal, ll_n_codestado, ls_c_dobs, ldou_n_costoestim, ldou_n_costoreal, ll_n_lineabase, ld_d_flineabase, ll_n_incencpce, ll_n_incencpcr, ls_po_valor_retorno,  ls_po_msg_retorno)
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	END IF
		
NEXT

// Actualizamos los registros eliminados
ldws_store	= Create DataStore
ldws_store.DataObject = This.DataOBject
ldws_store.SetTransObject(SQLCA)

This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
ldws_store.accepttext( )
for ll_fila_dws = 1 to ldws_store.RowCount()
	ll_n_citemdetp		= ldws_store.object.N_CITEMDETP[ll_fila_dws]
	
	ls_spbd = "USP_DEL_DETACTIV_PROYECTO"
	SQLCA.PKG_USP_DEL_DETACTIV_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
	if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
	if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
	
	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
		ROLLBACK USING SQLCA;
		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
		Destroy ldws_store
		Return FALSE
	END IF
next
Destroy ldws_store

RETURN TRUE

end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if












end event

event doubleclicked;//Long  		ll_codigo
//Integer	li_estado, li_count
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//if This.RowCount() <= 0 then Return
//if row >0 and row <= RowCount() then
//	ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//	IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//		if UpperBound(gs_window[] ) > 0 then
//			if gs_window[2] = 'w_edt_detactividad' then
//				Messagebox("Aviso", "La ventana: '"+ gs_window_title[2] +  "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//		end if
//		lstr_arg.arg_string[1] =String(ll_codigo) //codigo del proyecto
//		lstr_arg.arg_string[2] =String(this.Object.n_citemdetp[this.GetRow()]) //numero de item
//		lstr_arg.arg_string[3] ='M' //tipo
//		lstr_arg.arg_string[4] ='M' //si esta anulado o borrado
//		lstr_arg.arg_string[5] =string(0) //numero de fila
//		lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] //nombre del proyecto
//		lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) //codigo de clase
//		lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//		li_estado = this.GetItemNumber(row,'n_estado')
//		IF li_estado <> 1 then
//			lstr_arg.arg_string[4] ='C'
//		end if
//		Openwithparm(w_edt_detactividad_response, lstr_arg)
//		
//		ls_actualizar_dw	= Message.stringparm
//		if ls_actualizar_dw = 'SI' then
//			this.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//		end if
//	END IF
//end if
//	
end event

event retrieveend;this.Modify('d_finicioe.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffine.Color=' + string(RGB(250,100,100)))
//this.Modify('n_avanceesti.Color=' + string(RGB(250,100,100)))
//this.Modify('n_duracionr.Color=' + string(RGB(250,100,100)))
this.Modify('d_finicior.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffinr.Color=' + string(RGB(250,100,100)))
this.Modify('n_avancereal.Color=' + string(RGB(250,100,100)))
this.Modify('n_codestado.Color=' + string(RGB(250,100,100)))

this.Modify('d_finicioe.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffine.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_avanceesti.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_duracionr.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_finicior.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffinr.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_avancereal.BackGround.Color=' + string(RGB(209,242,235)))
// Recalculamos el Porcentajes del Proyecto
wf_calcular_porcentajes_proy()	
This.ResetUpdate()


	


end event

event editchanged;//Date		ld_ini_proy, ld_fin_proy
//Date  		ld_ini_est, ld_fin_est, ld_ini_real, ld_fin_real
//Date		ld_ini_est_old, ld_fin_est_old, ld_ini_real_old, ld_fin_real_old
//Long		ll_plazo_jecucion_est, ll_plazo_jecucion_real, ll_total_dias, ll_cant_dias_transcurridas
//Double	ldo_porcent
//
//ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
//ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')
//
//ld_ini_est_old 	= Date(GetItemDateTime(GetRow(), 'd_finicioe', Primary!, TRUE ))
//ld_fin_est_old 	= Date(GetItemDateTime(GetRow(), 'd_ffine', Primary!, TRUE ))
//ld_ini_real_old 	= Date(GetItemDateTime(GetRow(), 'd_finicior', Primary!, TRUE ))
//ld_fin_real_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinr', Primary!, TRUE ))
//AcceptText()
//ld_ini_est			= Date(Object.d_finicioe[row])
//ld_fin_est		= Date(Object.d_ffine[row])
//ld_ini_real		= Date(Object.d_finicior[row])
//ld_fin_real		= Date(Object.d_ffinr[row])
//ib_insert = true
////n_avanceesti
//Choose Case dwo.Name		
//	Case 'n_avanceesti' 
//		object.n_avanceesti[row] = abs(dec(data)) // decimal	
//	Case 'n_avancereal' 
//		object.n_avancereal[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Avance Real no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_avancereal', GetItemDecimal(GetRow(), 'n_avancereal', primary!, TRUE ))	
//			This.SetItem( row, 'n_codestado', GetItemDecimal(GetRow(), 'n_codestado', primary!, TRUE ))	
//			SetColumn('n_avancereal')									
//			return
//		end if
//		if dec(data) > 0 and dec(data) < 100 then 
//			object.n_codestado[row] = 2
//		elseif dec(data) >= 100 then 
//			object.n_codestado[row] = 3
//		else
//			object.n_codestado[row] = 1
//		end if
//		// Recalculamos el Porcentajes del Proyecto
//		wf_calcular_porcentajes_proy()
//		
//// FECHA ESTIMADA
//	Case 'd_finicioe'
//		if  date('2999-12-31') = date(ld_ini_est) and date('2999-12-31') = date(ld_fin_est) then 
//				ll_plazo_jecucion_est = 0
//		else
//			if date(data) > ld_fin_est then
//				Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser mayor a la Fecha Fin Estimada." )
//				This.SetItem( row, 'd_finicioe', ld_ini_est_old)
//				This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))				
//				SetColumn('d_finicioe')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_finicioe', ld_ini_est_old)
//				This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
//				SetColumn('d_finicioe')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_finicioe', ld_ini_est_old)
//				This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
//				SetColumn('d_finicioe')
//				return
//			end if
//			ll_plazo_jecucion_est = DaysAfter( ld_ini_est, ld_fin_est)
//			ll_plazo_jecucion_est = ll_plazo_jecucion_est + 1			
//		end if	
//		Object.n_duracione[row] = ll_plazo_jecucion_est
//		
//		// Calculamos el Porcentaje estimado del registro de la actividad seleccionada				
//					ll_total_dias	= ll_plazo_jecucion_est					// este es el 100%
//					// Calculamos los dias transcurridos
//					if today() >= date(ld_fin_est) then
//						ll_cant_dias_transcurridas = 0
//					elseif today() > date(ld_ini_est) and today() < date(ld_fin_est) then
//						ll_cant_dias_transcurridas 	= DaysAfter( ld_ini_est, today())
//						ll_cant_dias_transcurridas	= ll_cant_dias_transcurridas + 1	
//					elseif today() = date(ld_ini_est) then
//						ll_cant_dias_transcurridas 	= 1
//					else
//						ll_cant_dias_transcurridas = -1					
//					end if
//					// Asignamos el porcentaje
//					if ll_cant_dias_transcurridas = 0 then
//						ldo_porcent = 100
//					elseif ll_cant_dias_transcurridas > 0 then
//						ldo_porcent	= (ll_cant_dias_transcurridas * 100) / ll_total_dias			
//					else
//						ldo_porcent = 0
//					end if
//					//Asignamos el porcentaje estimado
//					if ldo_porcent > 100 then
//						Object.n_avanceesti[row]	= 100
//					else
//						Object.n_avanceesti[row]	= ldo_porcent
//					end if								
//		// Recalculamos el Porcentajes del Proyecto
//		wf_calcular_porcentajes_proy()
//		
//	Case 'd_ffine'
//		if  date('2999-12-31') = date(ld_ini_est) and date('2999-12-31') = date(ld_fin_est) then 
//				ll_plazo_jecucion_est = 0
//		else
//			if date(data) < ld_ini_est then
//				Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio Estimada." )
//				This.SetItem( row, 'd_ffine', ld_fin_est_old)
//				This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
//				SetColumn('d_ffine')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_ffine', ld_fin_est_old)
//				This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
//				SetColumn('d_ffine')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_ffine', ld_fin_est_old)
//				This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
//				SetColumn('d_ffine')
//				return
//			end if
//			ll_plazo_jecucion_est = DaysAfter( ld_ini_est, ld_fin_est)
//			ll_plazo_jecucion_est	= ll_plazo_jecucion_est + 1
//		end if	
//		Object.n_duracione[row] = ll_plazo_jecucion_est
//		
//		// Calculamos el Porcentaje estimado del registro de la actividad seleccionada				
//					ll_total_dias	= ll_plazo_jecucion_est					// este es el 100%
//					// Calculamos los dias transcurridos
//					if today() >= date(ld_fin_est) then
//						ll_cant_dias_transcurridas = 0
//					elseif today() > date(ld_ini_est) and today() < date(ld_fin_est) then
//						ll_cant_dias_transcurridas 	= DaysAfter( ld_ini_est, today())
//						ll_cant_dias_transcurridas	= ll_cant_dias_transcurridas + 1	
//					elseif today() = date(ld_ini_est) then
//						ll_cant_dias_transcurridas 	= 1
//					else
//						ll_cant_dias_transcurridas = -1					
//					end if
//					// Asignamos el porcentaje
//					if ll_cant_dias_transcurridas = 0 then
//						ldo_porcent = 100
//					elseif ll_cant_dias_transcurridas > 0 then
//						ldo_porcent	= (ll_cant_dias_transcurridas * 100) / ll_total_dias			
//					else
//						ldo_porcent = 0
//					end if
//					//Asignamos el porcentaje estimado
//					if ldo_porcent > 100 then
//						Object.n_avanceesti[row]	= 100
//					else
//						Object.n_avanceesti[row]	= ldo_porcent
//					end if	
//		// Recalculamos el Porcentajes del Proyecto
//		wf_calcular_porcentajes_proy()
//		
//// FECHA REAL
//	Case 'd_finicior'
//		if  date('2999-12-31') = date(ld_ini_real) and date('2999-12-31') = date(ld_fin_real) then 
//				ll_plazo_jecucion_real = 0
//		else
//			if date(data) > ld_fin_real then
//				Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser mayor a la Fecha Fin Real." )
//				This.SetItem( row, 'd_finicior', ld_ini_real_old)
//				SetColumn('d_finicior')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_finicior', ld_ini_real_old)
//				SetColumn('d_finicior')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_finicior', ld_ini_real_old)
//				SetColumn('d_finicior')
//				return
//			end if
//			ll_plazo_jecucion_real = DaysAfter( ld_ini_real, ld_fin_real)
//			ll_plazo_jecucion_real	= ll_plazo_jecucion_real + 1
//		end if	
//		Object.n_duracionr[row] = ll_plazo_jecucion_real
//	Case 'd_ffinr'
//		if  date('2999-12-31') = date(ld_ini_real) and date('2999-12-31') = date(ld_fin_real) then 
//				ll_plazo_jecucion_real = 0
//		else
//			if date(data) < ld_ini_real then
//				Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio Real." )
//				This.SetItem( row, 'd_ffinr', ld_fin_real_old)
//				SetColumn('d_ffinr')
//				return
////			elseif date(data) < ld_ini_proy then
////				Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio del Proyecto." )
////				This.SetItem( row, 'd_ffinr', ld_fin_real_old)
////				SetColumn('d_ffinr')
////				return
////			elseif date(data) > ld_fin_proy then
////				Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser mayor a la Fecha Fin del Proyecto." )
////				This.SetItem( row, 'd_ffinr', ld_fin_real_old)
////				SetColumn('d_ffinr')
////				return
//			end if
//			ll_plazo_jecucion_real = DaysAfter( ld_ini_real, ld_fin_real)
//			ll_plazo_jecucion_real	= ll_plazo_jecucion_real + 1
//		end if	
//		Object.n_duracionr[row] = ll_plazo_jecucion_real
//End Choose
//
end event

event buttonclicked;str_argumentos  lstr_arg
Long		ll_n_codclasepr, ll_codigo, ll_nulo

This.AcceptText()
This.ScrollToRow(row)
ll_n_codclasepr	= dw_datos.Object.n_codclasepr[dw_datos.GetRow()]	// Tipo de Inversión
setnull(ll_nulo)
Choose Case dwo.Name
	Case 'b_insert' 		
		ib_insert = true
		This.object.n_estado[rowcount()] = 1
		This.object.n_codestado[rowcount()] = 1
		This.object.n_avanceesti[rowcount()] = 0
		This.object.n_duracione[rowcount()] = 1
		This.object.n_duracionr[rowcount()] = 1		
		This.ScrollToRow(rowcount())
		This.selectrow( 0, false)
		This.selectrow( rowcount(), true)
		This.SetFocus()
		
		if isnull(dw_datos.Object.n_codprocpr[dw_datos.getrow()]) or dw_datos.Object.n_codprocpr[dw_datos.getrow()]=0 then
			this.deleterow( rowcount())
			Messagebox(dw_datos.Title,"No ha seleccionado la Etapa del proyecto", Exclamation!)
			return
		end if		
		This.Object.n_codfasepr[RowCount()] 	= dw_datos.Object.n_codfasepr[dw_datos.getrow()]
    	    	This.Object.desfase[RowCount()]			= dw_datos.describe( "Evaluate('LookUpDisplay(n_codfasepr)',"+string(dw_datos.getrow())+")") //descripción de la fase
		This.Object.n_codprocpr[RowCount()] 	= dw_datos.Object.n_codprocpr[dw_datos.getrow()]
    	    	This.Object.etapa[RowCount()]			= dw_datos.describe( "Evaluate('LookUpDisplay(n_codprocpr)',"+string(dw_datos.getrow())+")") //descripción de la etapa				  
//		lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion

		this.event editchanged(rowcount(), this.object.d_ffine, string(today()))
		this.event editchanged(rowcount(), this.object.d_ffinr, string(today()))
		
	Case 'b_delete' 
		ib_insert = true
		This.DeleteRow(This.GetRow())
		
	Case 'b_fase'		
		if isnull(ll_n_codclasepr) or ll_n_codclasepr = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Tipo de inversión", Exclamation!)
			dw_datos.SetColumn('n_codclasepr')
			dw_datos.SetFocus()	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Fase"
		lstr_arg.arg_string[2] = "dw_bqd_fase_x_tipoinversion"
		lstr_arg.arg_string[3] = "n_codfasepr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if Isnull(This.Object.n_codfasepr[This.GetRow()]) or (This.Object.n_codfasepr[This.GetRow()]  <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.etapa[This.GetRow()]	= ""  
			This.Object.n_codactpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.descripcion[This.GetRow()]	= ""
					  
			This.Object.n_codfasepr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.desfase[This.GetRow()]	= lstr_arg.arg_string[2] 
		end if    	    
         dw_datos.SetFocus()
			
	Case 'b_etapa'
		ll_codigo	= This.Object.n_codfasepr[This.GetRow()] // Fase del detalle de la actividad
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Fase en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Etapa"
		lstr_arg.arg_string[2] = "dw_bqd_etapa_x_tipoinver_fase"
		lstr_arg.arg_string[3] = "n_codprocpr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 2	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		lstr_arg.arg_long[3]	= ll_codigo	// Fase del detalle de la actividad
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if Isnull(This.Object.n_codprocpr[This.GetRow()]) or (This.Object.n_codprocpr[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 
			This.Object.n_codactpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.descripcion[This.GetRow()]	= ""
			
			This.Object.n_codprocpr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	   		This.Object.etapa[This.GetRow()]	= lstr_arg.arg_string[2] 		  					  
		end if		    	     
         dw_datos.SetFocus()
			
	Case 'b_actividad'
		ll_codigo	= This.Object.n_codprocpr[This.GetRow()]	// Etapa del detalle de la actividad
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Etapa en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Actividad"
		lstr_arg.arg_string[2] = "dw_bqd_actividad_x_tipoinv_fase_etapa"
		lstr_arg.arg_string[3] = "n_codactpr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 3	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= dw_datos.Object.n_codclasepr[dw_datos.GetRow()]	// Tipo de Inversión
		lstr_arg.arg_long[3]	= This.Object.n_codfasepr[This.GetRow()]	// Fase del detalle de la actividad
		lstr_arg.arg_long[4]	= ll_codigo	// Etapa del detalle de la actividad
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		
	    This.Object.n_codactpr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    This.Object.descripcion[This.GetRow()]	= lstr_arg.arg_string[2]  
         dw_datos.SetFocus()	
End Choose
end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_fase'
		This.SetColumn('desfase')
	Case 'b_etapa'
		This.SetColumn('etapa')
	Case 'b_actividad'
		This.SetColumn('descripcion')	
End Choose
end event

event itemchanged;Date		ld_ini_proy, ld_fin_proy
Date  		ld_ini_est, ld_fin_est, ld_ini_real, ld_fin_real
Date		ld_ini_est_old, ld_fin_est_old, ld_ini_real_old, ld_fin_real_old
Long		ll_plazo_jecucion_est, ll_plazo_jecucion_real, ll_total_dias, ll_cant_dias_transcurridas
Double	ldo_porcent

ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')

ld_ini_est_old 	= Date(GetItemDateTime(GetRow(), 'd_finicioe', Primary!, TRUE ))
ld_fin_est_old 	= Date(GetItemDateTime(GetRow(), 'd_ffine', Primary!, TRUE ))
ld_ini_real_old 	= Date(GetItemDateTime(GetRow(), 'd_finicior', Primary!, TRUE ))
ld_fin_real_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinr', Primary!, TRUE ))
AcceptText()
ld_ini_est			= Date(Object.d_finicioe[row])
ld_fin_est		= Date(Object.d_ffine[row])
ld_ini_real		= Date(Object.d_finicior[row])
ld_fin_real		= Date(Object.d_ffinr[row])
ib_insert = true
//n_avanceesti
Choose Case dwo.Name		
	Case 'n_avanceesti' 
		object.n_avanceesti[row] = abs(dec(data)) // decimal	
	Case 'n_avancereal' 
		object.n_avancereal[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Real no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avancereal', GetItemDecimal(GetRow(), 'n_avancereal', primary!, TRUE ))	
			This.SetItem( row, 'n_codestado', GetItemDecimal(GetRow(), 'n_codestado', primary!, TRUE ))	
			SetColumn('n_avancereal')									
			return
		end if
		if dec(data) > 0 and dec(data) < 100 then 
			object.n_codestado[row] = 2
		elseif dec(data) >= 100 then 
			object.n_codestado[row] = 3
		else
			object.n_codestado[row] = 1
		end if
		// Recalculamos el Porcentajes del Proyecto
		wf_calcular_porcentajes_proy()
		
// FECHA ESTIMADA
	Case 'd_finicioe'
		if  date('2999-12-31') = date(ld_ini_est) and date('2999-12-31') = date(ld_fin_est) then 
				ll_plazo_jecucion_est = 0
		else
			if date(data) > ld_fin_est then
				Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser mayor a la Fecha Fin Estimada." )
		//		This.SetItem( row, 'd_finicioe', ld_ini_est_old)
		//		This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))				
				SetColumn('d_finicioe')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
		//		This.SetItem( row, 'd_finicioe', ld_ini_est_old)
		//		This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
				SetColumn('d_finicioe')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
		//		This.SetItem( row, 'd_finicioe', ld_ini_est_old)
		//		This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
				SetColumn('d_finicioe')
				return
			end if
			ll_plazo_jecucion_est = DaysAfter( ld_ini_est, ld_fin_est)
//			ll_plazo_jecucion_est = ll_plazo_jecucion_est + 1		//MCZ 23.04.19	
		end if	
		Object.n_duracione[row] = ll_plazo_jecucion_est
		
		// Calculamos el Porcentaje estimado del registro de la actividad seleccionada				
					ll_total_dias	= ll_plazo_jecucion_est					// este es el 100%
					// Calculamos los dias transcurridos
					if today() >= date(ld_fin_est) then
						ll_cant_dias_transcurridas = 0
					elseif today() > date(ld_ini_est) and today() < date(ld_fin_est) then
						ll_cant_dias_transcurridas 	= DaysAfter( ld_ini_est, today())
						ll_cant_dias_transcurridas	= ll_cant_dias_transcurridas + 1	
					elseif today() = date(ld_ini_est) then
						ll_cant_dias_transcurridas 	= 1
					else
						ll_cant_dias_transcurridas = -1					
					end if
					// Asignamos el porcentaje
					if ll_cant_dias_transcurridas = 0 then
						ldo_porcent = 100
					elseif ll_cant_dias_transcurridas > 0 then
						ldo_porcent	= (ll_cant_dias_transcurridas * 100) / ll_total_dias			
					else
						ldo_porcent = 0
					end if
					//Asignamos el porcentaje estimado
					if ldo_porcent > 100 then
						Object.n_avanceesti[row]	= 100
					else
						Object.n_avanceesti[row]	= ldo_porcent
					end if								
		// Recalculamos el Porcentajes del Proyecto
		wf_calcular_porcentajes_proy()
		
	Case 'd_ffine'
		if  date('2999-12-31') = date(ld_ini_est) and date('2999-12-31') = date(ld_fin_est) then 
				ll_plazo_jecucion_est = 0
		else
			if date(data) < ld_ini_est then
				Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio Estimada." )
//				This.SetItem( row, 'd_ffine', ld_fin_est_old)
//				This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
				SetColumn('d_ffine')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
	//			This.SetItem( row, 'd_ffine', ld_fin_est_old)
	//			This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
				SetColumn('d_ffine')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
	//			This.SetItem( row, 'd_ffine', ld_fin_est_old)
	//			This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
				SetColumn('d_ffine')
				return
			end if
			ll_plazo_jecucion_est = DaysAfter( ld_ini_est, ld_fin_est)
			ll_plazo_jecucion_est	= ll_plazo_jecucion_est + 1
		end if	
		Object.n_duracione[row] = ll_plazo_jecucion_est
		
		// Calculamos el Porcentaje estimado del registro de la actividad seleccionada				
					ll_total_dias	= ll_plazo_jecucion_est					// este es el 100%
					// Calculamos los dias transcurridos
					if today() >= date(ld_fin_est) then
						ll_cant_dias_transcurridas = 0
					elseif today() > date(ld_ini_est) and today() < date(ld_fin_est) then
						ll_cant_dias_transcurridas 	= DaysAfter( ld_ini_est, today())
						ll_cant_dias_transcurridas	= ll_cant_dias_transcurridas + 1	
					elseif today() = date(ld_ini_est) then
						ll_cant_dias_transcurridas 	= 1
					else
						ll_cant_dias_transcurridas = -1					
					end if
					// Asignamos el porcentaje
					if ll_cant_dias_transcurridas = 0 then
						ldo_porcent = 100
					elseif ll_cant_dias_transcurridas > 0 then
						ldo_porcent	= (ll_cant_dias_transcurridas * 100) / ll_total_dias			
					else
						ldo_porcent = 0
					end if
					//Asignamos el porcentaje estimado
					if ldo_porcent > 100 then
						Object.n_avanceesti[row]	= 100
					else
						Object.n_avanceesti[row]	= ldo_porcent
					end if	
		// Recalculamos el Porcentajes del Proyecto
		wf_calcular_porcentajes_proy()
		
// FECHA REAL
	Case 'd_finicior'
		if  date('2999-12-31') = date(ld_ini_real) and date('2999-12-31') = date(ld_fin_real) then 
				ll_plazo_jecucion_real = 0
		else
			if date(data) > ld_fin_real then
				Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser mayor a la Fecha Fin Real." )
	//			This.SetItem( row, 'd_finicior', ld_ini_real_old)
				SetColumn('d_finicior')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_finicior', ld_ini_real_old)
				SetColumn('d_finicior')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio Real no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_finicior', ld_ini_real_old)
				SetColumn('d_finicior')
				return
			end if
			ll_plazo_jecucion_real = DaysAfter( ld_ini_real, ld_fin_real)
			ll_plazo_jecucion_real	= ll_plazo_jecucion_real + 1
		end if	
		Object.n_duracionr[row] = ll_plazo_jecucion_real
		
	Case 'd_ffinr'
		if  date('2999-12-31') = date(ld_ini_real) and date('2999-12-31') = date(ld_fin_real) then 
				ll_plazo_jecucion_real = 0
		else
			if date(data) < ld_ini_real then
				Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio Real." )
//				This.SetItem( row, 'd_ffinr', ld_fin_real_old)
				SetColumn('d_ffinr')
				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_ffinr', ld_fin_real_old)
//				SetColumn('d_ffinr')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_ffinr', ld_fin_real_old)
//				SetColumn('d_ffinr')
//				return
			end if
			ll_plazo_jecucion_real = DaysAfter( ld_ini_real, ld_fin_real)
			ll_plazo_jecucion_real	= ll_plazo_jecucion_real + 1
		end if	
		Object.n_duracionr[row] = ll_plazo_jecucion_real
		
End Choose

end event

event losefocus;This.accepttext( )

end event

type tabpage_9 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Población Beneficiada"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_poblacion dw_detalle_poblacion
cb_poblacion cb_poblacion
end type

on tabpage_9.create
this.dw_detalle_poblacion=create dw_detalle_poblacion
this.cb_poblacion=create cb_poblacion
this.Control[]={this.dw_detalle_poblacion,&
this.cb_poblacion}
end on

on tabpage_9.destroy
destroy(this.dw_detalle_poblacion)
destroy(this.cb_poblacion)
end on

type dw_detalle_poblacion from datawindow within tabpage_9
event type boolean ue_pregrabar ( )
event type boolean ue_grabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 748
integer taborder = 50
string title = "none"
string dataobject = "dw_mnto_detpoblaf_proy"
boolean hscrollbar = true
boolean vscrollbar = true
boolean hsplitscroll = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_codigo
DwItemStatus	ldwis_object

AcceptText()

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN
		// Fase
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codfasepr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Fase en el detalle de Población Beneficiada.")
			Tab_2.SelectTab(3)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Etapa
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codprocpr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Etapa en el detalle de Población Beneficiada.")
			Tab_2.SelectTab(3)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if		
		// Departamento
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_depto')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar el Departamento en el detalle de Población Beneficiada.")
			Tab_2.SelectTab(3)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
		// Provincia
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_provincia')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Provincia en el detalle de Población Beneficiada.")
			Tab_2.SelectTab(3)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
		// Distrito
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_distrito')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar el Distrito en el detalle de Población Beneficiada.")
			Tab_2.SelectTab(3)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
		
		// Total Sector - Total Habilitación Urbana
		if isnull(object.cant_sector[ll_fila]) or object.cant_sector[ll_fila] <= 0 or isnull(object.cant_localidad[ll_fila]) or object.cant_localidad[ll_fila] <= 0 then
			messagebox(dw_datos.title, "En el Detalle de Población Beneficiada debe de ingresar al menos una Habilitación Urbana para el distrito seleccionado.")
			Tab_2.SelectTab(3)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if
//		// Indirecta Real
//		if object.n_pindirectr[ll_fila] < 0 then
//			messagebox(dw_datos.title, "La cantidad Indirecta Real en el detalle de Población Beneficiada no puede ser negativa.")
//			Tab_2.SelectTab(2)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn("n_pindirectr")
//			SetFocus()
//			RETURN FALSE
//		end if
//		// Directa Estimada
//		if object.n_pdirectae[ll_fila] < 0 then
//			messagebox(dw_datos.title, "La cantidad Directa Estimada en el detalle de Población Beneficiada no puede ser negativa.")
//			Tab_2.SelectTab(2)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn("n_pdirectae")
//			SetFocus()
//			RETURN FALSE
//		end if
//		// Indirecta Estimada
//		if object.n_pindirecte[ll_fila] < 0 then
//			messagebox(dw_datos.title, "La cantidad Indirecta Estimada en el detalle de Población Beneficiada no puede ser negativa.")
//			Tab_2.SelectTab(2)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn("n_pindirecte")
//			SetFocus()
//			RETURN FALSE
//		end if		
	END IF
NEXT

RETURN TRUE
end event

event type boolean ue_grabar();String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_c_dobs, ls_pi_a_nomprg, ls_usuario
String		ls_error, ls_spbd
Integer	li_pi_n_estado
Boolean	lb_result = false
Long		ll_fila, ll_n_cproyecto, ll_fila_dws, ll_nulo, ll_codigo, ll_cod_distrito_ant
Long		ll_n_citemdetp, ll_n_codfasepr, ll_n_codprocpr, ll_n_distrito, ll_n_localidad, ll_n_sector, ll_n_sectorhid, ll_n_pdirectae
Long		ll_n_pindirecte, ll_n_ptotalest, ll_n_pdirectar, ll_n_pindirectr, ll_n_ptotalreal, ll_n_depto, ll_n_provincia
DwItemStatus	ldwis_object
DataStore	ldws_store

setnull(ll_nulo)
This.accepttext( )
//IF This.ModifiedCount() = 0 AND This.DeletedCount() = 0 THEN RETURN FALSE

ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
//ls_pi_a_nomprg 	= Upper(parent.ClassName())
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
			
//	ll_n_citemdetp		= This.object.N_CITEMDETP[ll_fila]
	ll_n_codfasepr		= This.object.N_CODFASEPR[ll_fila]
	ll_n_codprocpr		= This.object.N_CODPROCPR[ll_fila]
	ll_n_distrito 			= This.object.N_DISTRITO[ll_fila]
//	ll_n_localidad 		= This.object.N_LOCALIDAD[ll_fila]
//	ll_n_sector 			= This.object.N_SECTOR[ll_fila]
//	ll_n_sectorhid 		= This.object.N_SECTORHID[ll_fila]
//	ll_n_pdirectae 		= This.object.N_PDIRECTAE[ll_fila]
//	ll_n_pindirecte 		= This.object.N_PINDIRECTE[ll_fila]
//	ll_n_ptotalest 		= This.object.N_PTOTALEST[ll_fila]
//	ll_n_pdirectar 		= This.object.N_PDIRECTAR[ll_fila]
//	ll_n_pindirectr 		= This.object.N_PINDIRECTR[ll_fila]
//	ll_n_ptotalreal 		= This.object.N_PTOTALREAL[ll_fila]
	ll_n_depto 			= This.object.N_DEPTO[ll_fila]
	ll_n_provincia 		= This.object.N_PROVINCIA[ll_fila]
	ls_c_dobs 			= trim(This.object.C_DOBS[ll_fila])
	ll_cod_distrito_ant	= This.Object.cod_distrito_antiguo[ll_fila]  // Obtenemos el código de distrito antiguo para actualizar los registros 
	li_pi_n_estado 		=  This.GetItemNumber(ll_fila,'n_estado')
	
	if isnull(ll_n_localidad)  then ll_n_localidad	= 0
	if isnull(ll_n_sector) then ll_n_sector	= 0
	if isnull(ll_n_sectorhid) then ll_n_sectorhid		= 0
	if isnull(ll_n_pdirectae) then ll_n_pdirectae	= 0
	if isnull(ll_n_pindirecte) then ll_n_pindirecte	= 0
	if isnull(ll_n_ptotalest) then ll_n_ptotalest	= 0
	if isnull(ll_n_pdirectar) then ll_n_pdirectar	= 0
	if isnull(ll_n_pindirectr) then ll_n_pindirectr	= 0
	if isnull(ll_n_ptotalreal) then ll_n_ptotalreal	= 0
	if isnull(ls_c_dobs) then ls_c_dobs	= ' '
	
	//ll_codigo = ll_n_citemdetp
	ll_codigo = 0
		
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETPOBLAF_PROYECTO"	
		SQLCA.PKG_USP_INS_DETPOBLAF_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_distrito, ll_n_localidad, ll_n_sector, ll_n_sectorhid, ll_n_pdirectae, ll_n_pindirecte, ll_n_ptotalest, ll_n_pdirectar, ll_n_pindirectr, ll_n_ptotalreal, ls_c_dobs, ll_n_depto, ll_n_provincia, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno ) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		//ll_codigo	= ll_cod_distrito_ant
		//ls_spbd = "USP_UPD_DETPOBLAF_PROYECTO"
		//SQLCA.PKG_USP_UPD_DETPOBLAF_PROYECTO( ls_usuario, ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_codigo, ll_n_codfasepr, ll_n_codprocpr, ll_n_distrito, ll_n_localidad, ll_n_sector, ll_n_sectorhid, ll_n_pdirectae, ll_n_pindirecte, ll_n_ptotalest, ll_n_pdirectar, ll_n_pindirectr, ll_n_ptotalreal, ls_c_dobs, ll_n_depto, ll_n_provincia, ls_po_valor_retorno, ls_po_msg_retorno)
		if ll_n_distrito <> ll_cod_distrito_ant then
				UPDATE GPO_DPOBLACIONAF SET N_DISTRITO = :ll_n_distrito
				WHERE N_CPROYECTO	=:ll_n_cproyecto AND      
						N_CODFASEPR		=:ll_n_codfasepr AND
						N_CODPROCPR		=:ll_n_codprocpr AND
						N_DEPTO 			=:ll_n_depto AND
						N_PROVINCIA		=:ll_n_provincia AND
						N_DISTRITO			=:ll_cod_distrito_ant AND
						N_ESTADO = 1;
				IF SQLCA.SQLCode <> 0 THEN
					ROLLBACK USING SQLCA;
					MessageBox(dw_datos.title, "Error al Actualizar el distrito.  " + SQLCA.sqlerrtext , Stopsign!)
					Return FALSE
				END IF
		end if
//		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
//		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext				
	END IF
		
NEXT

// Actualizamos los registros eliminados
if ib_delete_pob = true then
	dw_delete_poblacion.accepttext( )
	for ll_fila_dws = 1 to dw_delete_poblacion.RowCount()
	  	ll_n_codfasepr		= dw_delete_poblacion.object.cod_fase[ll_fila_dws]
		ll_n_codprocpr		= dw_delete_poblacion.object.cod_etapa[ll_fila_dws]
		ll_n_depto 			= dw_delete_poblacion.object.cod_departamento[ll_fila_dws]
		ll_n_provincia 		= dw_delete_poblacion.object.cod_provincia[ll_fila_dws]
		ll_n_distrito 			= dw_delete_poblacion.object.cod_distrito[ll_fila_dws]
		
		ls_spbd = "USP_DEL_DETPOBLAF_PROYECTO_SEC"
		SQLCA.PKG_USP_DEL_DETPOBLAF_PROYECTO_SEC( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_depto, ll_n_provincia, ll_n_distrito, ls_po_valor_retorno, ls_po_msg_retorno) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	next	
end if
//ldws_store	= Create DataStore
//ldws_store.DataObject = This.DataOBject
//ldws_store.SetTransObject(SQLCA)
//
//This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
//ldws_store.accepttext( )
//for ll_fila_dws = 1 to ldws_store.RowCount()
////	ll_n_citemdetp		= ldws_store.object.N_CITEMDETP[ll_fila_dws]	
//  	ll_n_codfasepr		= ldws_store.object.n_codfasepr[ll_fila_dws]
//	ll_n_codprocpr		= ldws_store.object.n_codprocpr[ll_fila_dws]
//	ll_n_depto 			= ldws_store.object.n_depto[ll_fila_dws]
//	ll_n_provincia 		= ldws_store.object.n_provincia[ll_fila_dws]
//	ll_n_distrito 			= ldws_store.object.n_distrito[ll_fila_dws]
//	
//	ls_spbd = "USP_DEL_DETPOBLAF_PROYECTO_SEC"
////	SQLCA.PKG_USP_DEL_DETPOBLAF_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
//	SQLCA.PKG_USP_DEL_DETPOBLAF_PROYECTO_SEC( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_depto, ll_n_provincia, ll_n_distrito, ls_po_valor_retorno, ls_po_msg_retorno) 
//	if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
//	if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
//	
//	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
//		ROLLBACK USING SQLCA;
//		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
//		Destroy ldws_store
//		Return FALSE
//	END IF
//next
//Destroy ldws_store


RETURN TRUE

end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)	
end if

end event

event doubleclicked;//Long  		ll_codigo
//Integer	li_estado, li_count
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//if This.RowCount() <= 0 then Return
//if row >0 and row <= RowCount() then
//	ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//	IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//		if UpperBound(gs_window[] ) > 0 then
//			if gs_window[1] = 'w_edt_detpoblaf' then
//				Messagebox("Aviso", "La ventana: '"+ gs_window_title[1] + "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//		end if
//		lstr_arg.arg_string[1] =String(ll_codigo) //codigo del proyecto
//		lstr_arg.arg_string[2] =String(this.Object.n_citemdetp[this.GetRow()]) //numero de item
//		lstr_arg.arg_string[3] ='M' //tipo
//		lstr_arg.arg_string[4] ='M' //si esta anulado o borrado
//		lstr_arg.arg_string[5] =string(0) //numero de fila
//		lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] //nombre del proyecto
//		lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) //codigo de clase
//		lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//		li_estado = this.GetItemNumber(row,'n_estado')
//		IF li_estado <> 1 then
//			lstr_arg.arg_string[4] ='C'
//		end if
//		Openwithparm(w_edt_detpoblaf_response, lstr_arg)
//		
//		ls_actualizar_dw	= Message.stringparm
//		if ls_actualizar_dw = 'SI' then
//			this.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//		end if
//	END IF
//end if
end event

event buttonclicked;/*
Autor		    : MAVH
Descripción : Manejo de Opciones en la Lista de Población Beneficiada
Fecha		    : 11-09-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
mvillano		11-09-2018		SED-055
--------------------------------------------------------------------------------------------------------------
*/

Long		ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_depto, ll_n_provincia
String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_pi_a_nomprg, ls_usuario, ls_spbd
str_argumentos  lstr_arg
Long		ll_n_codclasepr, ll_codigo, ll_nulo, ll_retorno, ll_cant_sector, ll_cant_localidad, ll_n_distrito
String		ls_cadena2,ls_cadena
Integer	li_fila
Long		ll_fila_delete
DwItemStatus	ll_dws
// SED-055 Inicio
Long	ln_cproyecto, ln_codfasepr, ln_codprocpr, ln_codclasepr, ln_distrito
String	ls_des_proyecto, ls_var_rec
Long	ll_fila
// SED-055 Inicio

This.AcceptText()
This.ScrollToRow(row)
ll_n_codclasepr	= dw_datos.Object.n_codclasepr[dw_datos.GetRow()]	// Tipo de Inversión
setnull(ll_nulo)

Choose Case dwo.Name
	Case 'b_insert' 		
		ib_insert = true
		This.ScrollToRow(rowcount())
		This.selectrow( 0, false)
		This.selectrow( rowcount(), true)
		This.SetFocus()
		
		if isnull(dw_datos.Object.n_codprocpr[dw_datos.getrow()]) or dw_datos.Object.n_codprocpr[dw_datos.getrow()]=0 then
			this.deleterow( rowcount())
			Messagebox(dw_datos.Title,"No ha seleccionado la Etapa del proyecto", Exclamation!)
			return
		end if	
		if RowCount() > 1 then
			if isnull(This.object.n_distrito[rowcount() - 1]) or This.object.n_distrito[rowcount() - 1] = 0 then
				this.deleterow( rowcount())
				Messagebox(dw_datos.Title,"No ha seleccionado el Distrito", Exclamation!)
				return
			end if
		end if
		This.Object.n_codfasepr[RowCount()] 	= dw_datos.Object.n_codfasepr[dw_datos.getrow()]
		This.Object.fase[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codfasepr)',"+string(dw_datos.getrow())+")") //descripción de la fase
		This.Object.n_codprocpr[RowCount()] 	= dw_datos.Object.n_codprocpr[dw_datos.getrow()]
		This.Object.etapa[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codprocpr)',"+string(dw_datos.getrow())+")") //descripción de la etapa				  
		This.object.n_depto[rowcount()] 			= il_n_depto 
		This.object.departamento[rowcount()] 	= is_c_depto
		This.object.n_provincia[rowcount()] 		= il_n_provincia 
		This.object.provincia[rowcount()] 			= is_c_provincia				

	Case 'b_delete' 		
		ib_insert = true		
		ll_dws	= This.GetItemStatus(This.GetRow(), 0, Primary!)
		IF ll_dws = NotModified! THEN
			ll_fila_delete	= dw_delete_poblacion.insertRow(0)
			dw_delete_poblacion.object.cod_fase[ll_fila_delete] 				= This.GetitemNumber( This.GetRow(), 'n_codfasepr')
			dw_delete_poblacion.object.cod_etapa[ll_fila_delete] 			= This.GetitemNumber( This.GetRow(), 'n_codprocpr')
			dw_delete_poblacion.object.cod_departamento[ll_fila_delete] 	= This.GetitemNumber( This.GetRow(), 'n_depto')
			dw_delete_poblacion.object.cod_provincia[ll_fila_delete] 		= This.GetitemNumber( This.GetRow(), 'n_provincia')
			dw_delete_poblacion.object.cod_distrito[ll_fila_delete] 			= This.GetitemNumber( This.GetRow(), 'n_distrito')
			ib_delete_pob = true	
		ELSEIF ll_dws = DataModified! THEN
			ll_fila_delete	= dw_delete_poblacion.insertRow(0)
			dw_delete_poblacion.object.cod_fase[ll_fila_delete] 				= This.GetitemNumber( This.GetRow(), 'n_codfasepr')
			dw_delete_poblacion.object.cod_etapa[ll_fila_delete] 			= This.GetitemNumber( This.GetRow(), 'n_codprocpr')
			dw_delete_poblacion.object.cod_departamento[ll_fila_delete] 	= This.GetitemNumber( This.GetRow(), 'n_depto')
			dw_delete_poblacion.object.cod_provincia[ll_fila_delete] 		= This.GetitemNumber( This.GetRow(), 'n_provincia')
			if This.GetitemNumber( This.GetRow(), 'n_distrito', primary!, true) = This.GetitemNumber( This.GetRow(), 'n_distrito', primary!, false) then
				dw_delete_poblacion.object.cod_distrito[ll_fila_delete] 			= This.GetitemNumber( This.GetRow(), 'n_distrito')
			else
				dw_delete_poblacion.object.cod_distrito[ll_fila_delete] 			= This.GetitemNumber( This.GetRow(), 'n_distrito', primary!, true)
			end if
			ib_delete_pob = true	
		END IF
		This.DeleteRow(This.GetRow())
				
	Case 'b_fase'
		if isnull(ll_n_codclasepr) or ll_n_codclasepr = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Tipo de inversión", Exclamation!)
			dw_datos.SetColumn('n_codclasepr')
			dw_datos.SetFocus()	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Fase"
		lstr_arg.arg_string[2] = "dw_bqd_fase_x_tipoinversion"
		lstr_arg.arg_string[3] = "n_codfasepr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if Isnull(This.Object.n_codfasepr[This.GetRow()]) or (This.Object.n_codfasepr[This.GetRow()]  <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.etapa[This.GetRow()]				= ""  
					  
			This.Object.n_codfasepr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.fase[This.GetRow()]	= lstr_arg.arg_string[2]		  
		end if

	Case 'b_etapa'
		ll_codigo	= This.Object.n_codfasepr[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Fase en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Etapa"
		lstr_arg.arg_string[2] = "dw_bqd_etapa_x_tipoinver_fase"
		lstr_arg.arg_string[3] = "n_codprocpr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 2	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		lstr_arg.arg_long[3]	= ll_codigo	// Fase del detalle de la actividad
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		
		if Isnull(This.Object.n_codprocpr[This.GetRow()])or (This.Object.n_codprocpr[This.GetRow()]  <> long(lstr_arg.arg_string[1])) then					  
			This.Object.n_codprocpr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.etapa[This.GetRow()]	= lstr_arg.arg_string[2]  	  
		end if
  			
	Case 'b_departamento'
		lstr_arg.arg_string[1] = "Buscar Departamento"
		lstr_arg.arg_string[2] = "dw_bqd_departamentos"
		lstr_arg.arg_string[3] = "n_depto"
		lstr_arg.arg_string[4] = "c_depto"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 0	// Indicador de parámetro de filtrado de datos
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_depto[This.GetRow()]) or (This.Object.n_depto[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 
			This.Object.n_provincia[This.GetRow()] 		= ll_nulo
    	    		This.Object.provincia[This.GetRow()]			= ""
			This.Object.n_distrito[This.GetRow()] 			= ll_nulo
    	    		This.Object.distrito[This.GetRow()]			= ""
			This.Object.n_csectorhid[This.GetRow()] 	= ll_nulo
			This.Object.n_localidad[This.GetRow()] 		= ll_nulo
    	    		This.Object.localidad[This.GetRow()]			= ""
			
			This.Object.n_depto[This.GetRow()] 			= long(lstr_arg.arg_string[1])
    	    		This.Object.departamento[This.GetRow()]	= lstr_arg.arg_string[2]  
		end if
		
	Case 'b_provincia'
		ll_codigo	= This.Object.n_depto[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Departamento en el registro seleccionado", Exclamation!)	
			Return
		end if
		
		ll_n_distrito	= This.Object.n_distrito[This.GetRow()] 
		if ll_n_distrito > 0 or not isnull(ll_n_distrito) then
			ll_cant_sector		= This.Object.cant_sector[This.GetRow()] 
			ll_cant_localidad	= This.Object.cant_localidad[This.GetRow()] 
			if isnull(ll_cant_sector) then ll_cant_sector = 0
			if isnull(ll_cant_localidad) then ll_cant_localidad = 0			
			if ll_cant_localidad > 0 or ll_cant_sector > 0 then
				Messagebox(dw_datos.Title,"No puede cambiar la provincia ya que el distrito seleccionado contiene datos vinculados al sector y la habilitación urbana.", Exclamation!)	
				Return
			end if
		end if
		
		lstr_arg.arg_string[1] = "Buscar Provincia"
		lstr_arg.arg_string[2] = "dw_bqd_provincias_x_departamento"
		lstr_arg.arg_string[3] = "n_provincia"
		lstr_arg.arg_string[4] = "c_provincia"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_codigo	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_provincia[This.GetRow()]) or (This.Object.n_provincia[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 
			This.Object.n_distrito[This.GetRow()] 			= ll_nulo
    	    		This.Object.distrito[This.GetRow()]			= ""
		//	This.Object.n_csectorhid[This.GetRow()] 	= ll_nulo
		//	This.Object.n_localidad[This.GetRow()] 		= ll_nulo
			This.Object.cant_sector[This.GetRow()] 		= ll_nulo
			This.Object.cant_localidad[This.GetRow()] 	= ll_nulo		
    	    	//	This.Object.localidad[This.GetRow()]			= ""					  
			This.Object.n_provincia[This.GetRow()] 		= long(lstr_arg.arg_string[1])
    	    		This.Object.provincia[This.GetRow()]			= lstr_arg.arg_string[2]		
			il_n_provincia 	= long(lstr_arg.arg_string[1])
			is_c_provincia	= lstr_arg.arg_string[2]		
		end if
		
		il_n_provincia 	= long(lstr_arg.arg_string[1])

		SELECT TO_NUMBER(SUBSTR(C_PROVCUS,1,2)) INTO :il_n_depto
		FROM GPO_PROVINCIA 
		WHERE N_PROVINCIA = :il_n_provincia
		AND ROWNUM = 1;
		
		SELECT C_DEPTO into :is_c_depto
		FROM GPO_DEPARTAMENTO 
		WHERE N_DEPTO = :il_n_depto AND ROWNUM = 1;

		This.Object.n_depto[This.GetRow()]	= il_n_depto
		This.Object.departamento[This.GetRow()] = is_c_depto

	Case 'b_distrito'
		ll_codigo	= This.Object.n_provincia[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Provincia en el registro seleccionado", Exclamation!)	
			Return
		end if
		
		ll_n_distrito	= This.Object.n_distrito[This.GetRow()] 
		if ll_n_distrito > 0 or not isnull(ll_n_distrito) then
			ll_cant_sector		= This.Object.cant_sector[This.GetRow()] 
			ll_cant_localidad	= This.Object.cant_localidad[This.GetRow()] 
			if isnull(ll_cant_sector) then ll_cant_sector = 0
			if isnull(ll_cant_localidad) then ll_cant_localidad = 0			
			if ll_cant_localidad > 0 or ll_cant_sector > 0 then
				Messagebox(dw_datos.Title,"No puede cambiar el distrito ya que existen datos vinculados al sector y la habilitación urbana.", Exclamation!)	
				Return
			end if
		end if
		
		lstr_arg.arg_string[1] = "Buscar Distrito"
		lstr_arg.arg_string[2] = "dw_bqd_distritos_x_provincia"
		lstr_arg.arg_string[3] = "n_distrito"
		lstr_arg.arg_string[4] = "c_distrito"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_codigo	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_distrito[This.GetRow()]) or (This.Object.n_distrito[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 
//			This.Object.n_csectorhid[This.GetRow()] 	= ll_nulo
//			This.Object.n_localidad[This.GetRow()] 		= ll_nulo
//    	    		This.Object.localidad[This.GetRow()]			= ""	

			ls_cadena2 = string(Object.n_codfasepr[GetRow()]) + string(Object.n_codprocpr[GetRow()]) + string(Object.n_depto[GetRow()]) + string(Object.n_provincia[GetRow()]) + trim(lstr_arg.arg_string[1])
			IF GetRow() = RowCount() THEN
				for li_fila = 1 to This.rowcount( ) - 1
					ls_cadena = string(Object.n_codfasepr[li_fila]) + string(Object.n_codprocpr[li_fila]) + string(Object.n_depto[li_fila]) + string(Object.n_provincia[li_fila]) + string(Object.n_distrito[li_fila])		
					if ls_cadena2 = ls_cadena then
						Messagebox(dw_datos.Title,"El distrito "+ lstr_arg.arg_string[2] +" ya se encuentra asignada para la fase, etapa, departamento y provincia seleccionada", Exclamation!)	
						Return
					end if
				next
			ELSE
				for li_fila = 1 to This.rowcount( ) 
					ls_cadena = string(Object.n_codfasepr[li_fila]) + string(Object.n_codprocpr[li_fila]) + string(Object.n_depto[li_fila]) + string(Object.n_provincia[li_fila]) + string(Object.n_distrito[li_fila])		
					if ls_cadena2 = ls_cadena then
						Messagebox(dw_datos.Title,"El distrito "+ lstr_arg.arg_string[2] +" ya se encuentra asignada para la fase, etapa, departamento y provincia seleccionada", Exclamation!)	
						Return
					end if
				next
			END IF
		
			This.Object.cod_distrito_antiguo[This.GetRow()]=This.Object.n_distrito[This.GetRow()]
			This.Object.n_distrito[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.distrito[This.GetRow()]	= lstr_arg.arg_string[2]
		end if
	
	Case 'b_sector'
		ll_codigo	= This.Object.n_distrito[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Distrito en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Sector"
		lstr_arg.arg_string[2] = "dw_bqd_sectores_x_distrito"
		lstr_arg.arg_string[3] = "n_sector"
		lstr_arg.arg_string[4] = "c_distrito"
		lstr_arg.arg_integer[1] = 1	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_codigo	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		
		if IsNull(This.Object.n_csectorhid[This.GetRow()]) or (This.Object.n_csectorhid[This.GetRow()]  <> long(lstr_arg.arg_string[1])) then 
		   This.Object.n_csectorhid[This.GetRow()] 	= long(lstr_arg.arg_string[1])
		end if
    	    		
	Case 'b_localidad'
		ll_codigo	= This.Object.n_distrito[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Distrito en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Localidad"
		lstr_arg.arg_string[2] = "dw_bqd_localidad_x_distrito"
		lstr_arg.arg_string[3] = "n_localidad"
		lstr_arg.arg_string[4] = "c_localidad"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_codigo	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		
		if IsNull(This.Object.n_localidad[This.GetRow()]) or (This.Object.n_localidad[This.GetRow()]  <> long(lstr_arg.arg_string[1])) then 
		   This.Object.n_localidad[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    	   This.Object.localidad[This.GetRow()]		= lstr_arg.arg_string[2]			  
		end if    	    

	
	Case 'b_sector_localidad'
		ll_codigo	= This.Object.n_distrito[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Distrito en el registro seleccionado", Exclamation!)	
			Return
		end if
		
//		IF This.GetItemStatus(row, 0, Primary!) = NewModified! THEN			
//			ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
//			ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
//			ls_usuario 			= gs_cod_usuario					
//			ll_n_codfasepr		= This.object.N_CODFASEPR[row]
//			ll_n_codprocpr		= This.object.N_CODPROCPR[row]			
//			ll_n_distrito 			= This.object.N_DISTRITO[row]
//			ll_n_depto 			= This.object.N_DEPTO[row]
//			ll_n_provincia 		= This.object.N_PROVINCIA[row]	
//			ll_codigo = 0
//			ls_spbd = 'USP_INS_DETPOBLAF_PROYECTO'
//			SQLCA.PKG_USP_INS_DETPOBLAF_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_distrito, 0, 0, 0, 0, 0, 0, 0, 0, 0, " ", ll_n_depto, ll_n_provincia, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno ) 
//			if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
//			if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
//			
//			IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
//				ROLLBACK USING SQLCA;
//				MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
//				Return
//			END IF
//			commit;
//			This.SetItemStatus( row, 0, Primary!, DataModified!)
//		END IF
		
		lstr_arg.arg_string[1] = dw_cabecera.Object.nombre_corto[dw_cabecera.GetRow()]	
		
		//SED-055 Inicio
		/*
         lstr_arg.arg_string[2] = Object.fase[GetRow()]
	    lstr_arg.arg_string[3] = Object.etapa[GetRow()]
		lstr_arg.arg_string[4] = Object.departamento[GetRow()]
		lstr_arg.arg_string[5] = Object.provincia[GetRow()]
		lstr_arg.arg_string[6] = Object.distrito[GetRow()]
		lstr_arg.arg_long[1] = dw_cabecera.Object.n_cproyecto[dw_cabecera.GetRow()]
		lstr_arg.arg_long[2] = This.Object.n_codfasepr[This.GetRow()]
	  	lstr_arg.arg_long[3] = This.Object.n_codprocpr[This.GetRow()]
	  	lstr_arg.arg_long[4] = This.Object.n_depto[This.GetRow()]
		lstr_arg.arg_long[5] = This.Object.n_provincia[This.GetRow()]
		lstr_arg.arg_long[6] = This.Object.n_distrito[This.GetRow()]
		*/ 
		lstr_arg.arg_string[2]	= Object.departamento[GetRow()]
		lstr_arg.arg_string[3]	= Object.provincia[GetRow()]
		lstr_arg.arg_string[4]	= Object.distrito[GetRow()]
		lstr_arg.arg_long[1]	= dw_cabecera.Object.n_cproyecto[dw_cabecera.GetRow()]
		lstr_arg.arg_long[2]	= This.Object.n_depto[This.GetRow()]
		lstr_arg.arg_long[3]	= This.Object.n_provincia[This.GetRow()]
		lstr_arg.arg_long[4]	= This.Object.n_distrito[This.GetRow()]
		lstr_arg.arg_long[5]	= This.Object.n_codfasepr[This.GetRow()]
		lstr_arg.arg_long[6]	= This.Object.n_codprocpr[This.GetRow()]
		//openwithparm (w_edt_poblacion_sector_x_loc, lstr_arg )
		OpenWithParm (w_edt_poblacion_sector_x_loc_lote, lstr_arg )
		//SED-055 Fin

		ll_retorno = Message.doubleparm 
		if ll_retorno = 1 then 
			This.retrieve(il_codigo_proyecto)		  
		end if    	    
End Choose
end event

event retrieveend;//this.Modify('n_pdirectar.Color=' + string(RGB(250,100,100)))
//this.Modify('n_pindirectr.Color=' + string(RGB(250,100,100)))
//this.Modify('n_pdirectae.Color=' + string(RGB(250,100,100)))
//this.Modify('n_pindirecte.Color=' + string(RGB(250,100,100)))
//this.Modify('c_dobs.Color=' + string(RGB(250,100,100)))

//this.Modify('n_pdirectar.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_pindirectr.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_pdirectae.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_pindirecte.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('c_dobs.BackGround.Color=' + string(RGB(209,242,235)))
//This.ResetUpdate()
end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_fase'
		This.SetColumn('fase')
	Case 'b_etapa'
		This.SetColumn('etapa')
	Case 'b_departamento'
		This.SetColumn('departamento')
	Case 'b_provincia'
		This.SetColumn('provincia')
	Case 'b_distrito'
		This.SetColumn('distrito')
//	Case 'b_sector'
//		This.SetColumn('n_csectorhid')
//	Case 'b_localidad'    
//		This.SetColumn('localidad')
End Choose
end event

type cb_poblacion from commandbutton within tabpage_9
boolean visible = false
integer x = 55
integer y = 752
integer width = 507
integer height = 96
integer taborder = 190
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Población .."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[1] = 'w_edt_detpoblaf' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[1] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_detpoblaf_response, lstr_arg)
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_9.dw_detalle_poblacion.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF
end event

type tabpage_7 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Técnico"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_metafisicas dw_detalle_metafisicas
cb_meta_fisicas cb_meta_fisicas
end type

on tabpage_7.create
this.dw_detalle_metafisicas=create dw_detalle_metafisicas
this.cb_meta_fisicas=create cb_meta_fisicas
this.Control[]={this.dw_detalle_metafisicas,&
this.cb_meta_fisicas}
end on

on tabpage_7.destroy
destroy(this.dw_detalle_metafisicas)
destroy(this.cb_meta_fisicas)
end on

type dw_detalle_metafisicas from datawindow within tabpage_7
event type boolean ue_grabar ( )
event type boolean ue_pregrabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 10
string title = "none"
string dataobject = "dw_mnto_dettecnico_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_grabar();String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_c_dobs, ls_pi_a_nomprg, ls_usuario
String		ls_error, ls_spbd
Integer	li_pi_n_estado
Boolean	lb_result = false
Long		ll_fila, ll_n_cproyecto, ll_fila_dws, ll_nulo, ll_codigo
Long		ll_n_citemdetp, ll_n_codfasepr, ll_n_codprocpr
Long		ll_n_componente, ll_n_unidadmedi, ll_n_unidadmed2
Double	ldou_n_numcomponr, ldou_n_cantidadr, ldou_n_cantidade, ldou_n_cantidad2r
DwItemStatus	ldwis_object
DataStore	ldws_store

setnull(ll_nulo)
This.accepttext( )
//IF This.ModifiedCount() = 0 AND This.DeletedCount() = 0 THEN RETURN FALSE

ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
//ls_pi_a_nomprg 	= Upper(parent.ClassName())
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
			
 	ll_n_citemdetp 			= This.object.N_CITEMDETP[ll_fila]
	ll_n_codfasepr 			= This.object.N_CODFASEPR[ll_fila]
    ll_n_codprocpr 			= This.object.N_CODPROCPR [ll_fila]
	ll_n_componente 		= This.object.N_COMPONENTE[ll_fila]
    ll_n_unidadmedi 		= This.object.N_UNIDADMEDI[ll_fila]
    ll_n_unidadmed2 		= This.object.N_UNIDADMED2[ll_fila]
    ldou_n_numcomponr 	= This.object.N_NUMCOMPONR[ll_fila]
	ldou_n_cantidadr 		= This.object.N_CANTIDADR[ll_fila]
	ldou_n_cantidade 		= This.object.N_CANTIDADe[ll_fila]
    ls_c_dobs 				= trim(This.object.C_DOBS[ll_fila]) 
	li_pi_n_estado 			= This.GetItemNumber(ll_fila,'n_estado')
	ldou_n_cantidad2r		= This.object.N_CANTIDAD2R[ll_fila]
	
	if isnull(ll_n_unidadmed2)  then ll_n_unidadmed2	= 0
	if isnull(ldou_n_numcomponr) then ldou_n_numcomponr	= 0
	if isnull(ldou_n_cantidadr) then ldou_n_cantidadr		= 0
	if isnull(ldou_n_cantidade) then ldou_n_cantidade		= 0
	if isnull(ls_c_dobs) then ls_c_dobs	= ' '
	if isnull(ldou_n_cantidad2r) then ldou_n_cantidad2r		= 0
	
	ll_codigo = ll_n_citemdetp
		
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETTECNICO_PROYECTO"	
		SQLCA.PKG_USP_INS_DETTECNICO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_componente, ll_n_unidadmedi, ll_n_unidadmed2, ldou_n_numcomponr, ldou_n_cantidadr, ls_c_dobs, ldou_n_cantidade, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno)
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETTECNICO_PROYECTO"
		SQLCA.PKG_USP_UPD_DETTECNICO_PROYECTO( ls_usuario, ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_codigo, ll_n_componente, ll_n_unidadmedi, ll_n_unidadmed2, ldou_n_numcomponr, ldou_n_cantidadr, ls_c_dobs, ldou_n_cantidade, ls_po_valor_retorno, ls_po_msg_retorno)
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	END IF

NEXT

// Actualizamos los registros eliminados
ldws_store	= Create DataStore
ldws_store.DataObject = This.DataOBject
ldws_store.SetTransObject(SQLCA)

This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
ldws_store.accepttext( )
for ll_fila_dws = 1 to ldws_store.RowCount()
	ll_n_citemdetp		= ldws_store.object.N_CITEMDETP[ll_fila_dws]
	
	ls_spbd = "USP_DEL_DETTECNICO_PROYECTO"
	SQLCA.PKG_USP_DEL_DETTECNICO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
	if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
	if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
	
	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
		ROLLBACK USING SQLCA;
		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
		Destroy ldws_store
		Return FALSE
	END IF
next
Destroy ldws_store

RETURN TRUE

end event

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_codigo
DwItemStatus	ldwis_object

AcceptText()
FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN
		// Fase
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codfasepr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Fase en el detalle técnico.")
			Tab_2.SelectTab(4)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Etapa
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codprocpr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Etapa en el detalle de  Meta Físicas.")
			Tab_2.SelectTab(4)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if		
		// Componente
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_componente')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar el Componente en el detalle técnico.")
			Tab_2.SelectTab(4)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
		// Unidad de Medida
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_unidadmedi')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Unidad de Medida en el detalle técnico.")
			Tab_2.SelectTab(4)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if			
		// Cant. Real de Componentes de Obra
		if object.n_cantidadr[ll_fila] < 0 then
			messagebox(dw_datos.title, "La Cant. Real de Componentes de Obra en el detalle técnico no puede ser negativo.")
			Tab_2.SelectTab(4)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn("n_cantidadr")
			SetFocus()
			RETURN FALSE
		end if	
		// Cant. Estimada de Componentes de Obra
		if object.n_cantidade[ll_fila] < 0 then
			messagebox(dw_datos.title, "La Cant. Estimada de Componentes de Obra en el detalle técnico no puede ser negativo.")
			Tab_2.SelectTab(4)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn("n_cantidade")
			SetFocus()
			RETURN FALSE
		end if			
	END IF
NEXT

RETURN TRUE
end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if

end event

event doubleclicked;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento para invocar la ventana de edición
Fecha		    					: 21-11-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		21-11-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
//Long  		ll_codigo
//Integer	li_estado, li_count
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//if This.RowCount() <= 0 then Return
//if row >0 and row <= RowCount() then
//	ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//	IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//		if UpperBound(gs_window[] ) > 0 then
//			if gs_window[3] = 'w_edt_dettecnico' then
//				Messagebox("Aviso", "La ventana: '"+ gs_window_title[3] + "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//		end if
//		lstr_arg.arg_string[1] =String(ll_codigo) //codigo del proyecto
//		lstr_arg.arg_string[2] =String(this.Object.n_citemdetp[this.GetRow()]) //numero de item
//		lstr_arg.arg_string[3] ='M' //tipo
//		lstr_arg.arg_string[4] ='M' //si esta anulado o borrado
//		lstr_arg.arg_string[5] =string(0) //numero de fila
//		lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] //nombre del proyecto
//		lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) //codigo de clase
//		lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//		li_estado = this.GetItemNumber(row,'n_estado')
//		IF li_estado <> 1 then
//			lstr_arg.arg_string[4] ='C'
//		end if
//		Openwithparm(w_edt_dettecnico_response, lstr_arg)
//		
//		ls_actualizar_dw	= Message.stringparm
//		if ls_actualizar_dw = 'SI' then
//			this.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//		end if
//	END IF
//end if

end event

event buttonclicked;str_argumentos  lstr_arg
Long		ll_n_codclasepr, ll_codigo, ll_nulo

This.AcceptText()
This.ScrollToRow(row)
ll_n_codclasepr	= dw_datos.Object.n_codclasepr[dw_datos.GetRow()]	// Tipo de Inversión
setnull(ll_nulo)
Choose Case dwo.Name
	Case 'b_insert'		
		ib_insert = true
		This.object.n_estado[rowcount()] = 1
		This.object.n_numcomponr[rowcount()] = 1		
		This.ScrollToRow(rowcount())
		This.selectrow( 0, false)
		This.selectrow( rowcount(), true)
		This.SetFocus()
		This.SetColumn('fase')
		
		if isnull(dw_datos.Object.n_codprocpr[dw_datos.getrow()]) or dw_datos.Object.n_codprocpr[dw_datos.getrow()]=0 then
			this.deleterow( rowcount())
			Messagebox(dw_datos.Title,"No ha seleccionado la Etapa del proyecto", Exclamation!)
			return
		end if	
		This.Object.n_codfasepr[RowCount()] 	= dw_datos.Object.n_codfasepr[dw_datos.getrow()]
    	    	This.Object.fase[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codfasepr)',"+string(dw_datos.getrow())+")") //descripción de la fase
		This.Object.n_codprocpr[RowCount()] 	= dw_datos.Object.n_codprocpr[dw_datos.getrow()]
    	    	This.Object.etapa[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codprocpr)',"+string(dw_datos.getrow())+")") //descripción de la etapa				  
				  
	Case 'b_delete' 
		ib_insert = true
		This.DeleteRow(This.GetRow())
		
	Case 'b_fase'
		Tab_2.SetFocus()
		This.SetColumn('n_citemdetp')
		if isnull(ll_n_codclasepr) or ll_n_codclasepr = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Tipo de inversión", Exclamation!)
			dw_datos.SetColumn('n_codclasepr')
			dw_datos.SetFocus()	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Fase"
		lstr_arg.arg_string[2] = "dw_bqd_fase_x_tipoinversion"
		lstr_arg.arg_string[3] = "n_codfasepr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_codfasepr[This.GetRow()]) or (This.Object.n_codfasepr[This.GetRow()] <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.etapa[This.GetRow()]				= ""  
					  
			This.Object.n_codfasepr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.fase[This.GetRow()]			= lstr_arg.arg_string[2]		  
		end if
		
	Case 'b_etapa'
		ll_codigo	= This.Object.n_codfasepr[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Fase en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Etapa"
		lstr_arg.arg_string[2] = "dw_bqd_etapa_x_tipoinver_fase"
		lstr_arg.arg_string[3] = "n_codprocpr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 2	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		lstr_arg.arg_long[3]	= ll_codigo	// Fase del detalle de la actividad
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN

		if IsNull(This.Object.n_codprocpr[This.GetRow()]) or (This.Object.n_codprocpr[This.GetRow()] <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.etapa[This.GetRow()]	= lstr_arg.arg_string[2]  	  
		end if
		
	Case 'b_componente'
	//	n_componente
		lstr_arg.arg_string[1] = "Buscar Componente"				
		lstr_arg.arg_string[2] = "dw_bqd_tcomponente_activos"
		lstr_arg.arg_string[3] = "n_componente"
		lstr_arg.arg_string[4] = "c_componente"
		lstr_arg.arg_integer[1]  = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	  = 0	// Indicador de parámetro de filtrado de datos
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_componente[This.GetRow()] ) or (This.Object.n_componente[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 					  
			This.Object.n_componente[This.GetRow()] 		= long(lstr_arg.arg_string[1])
    	    		This.Object.componente[This.GetRow()]			= lstr_arg.arg_string[2]  		  
		end if
	
	Case 'b_um_1'
	//	n_componente
		lstr_arg.arg_string[1] = "Buscar Unida de Medida"				
		lstr_arg.arg_string[2] = "dw_bqd_unidad_medida"
		lstr_arg.arg_string[3] = "n_numitem"
		lstr_arg.arg_string[4] = "c_ddcatalogo"
		lstr_arg.arg_nombremenu = "ABR" // INDICADOR DE OBTENER DESCRIPCION ABREVIADA
		lstr_arg.arg_integer[1]  = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	  = 0	// Indicador de parámetro de filtrado de datos
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_unidadmedi[This.GetRow()] ) or (This.Object.n_unidadmedi[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 					  
			This.Object.n_unidadmedi[This.GetRow()] 		= long(lstr_arg.arg_string[1])
    	    		This.Object.unidad_medida[This.GetRow()]		= lstr_arg.arg_string[2]  		  
		end if
End Choose
end event

event editchanged;This.accepttext( )
ib_insert = true
end event

event retrieveend;this.Modify('n_numcomponr.Color=' + string(RGB(250,100,100)))
this.Modify('n_cantidadr.Color=' + string(RGB(250,100,100)))
this.Modify('c_dobs.Color=' + string(RGB(250,100,100)))
this.Modify('n_cantidade.Color=' + string(RGB(250,100,100)))

this.Modify('n_numcomponr.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_cantidadr.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_dobs.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_cantidade.BackGround.Color=' + string(RGB(209,242,235)))
This.ResetUpdate()

end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_fase'
		This.SetColumn('fase')
	Case 'b_etapa'
		This.SetColumn('etapa')
	Case 'b_componente'
		This.SetColumn('componente')	
End Choose
end event

type cb_meta_fisicas from commandbutton within tabpage_7
boolean visible = false
integer x = 55
integer y = 752
integer width = 549
integer height = 96
integer taborder = 190
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Met. Físicas.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[3] = 'w_edt_dettecnico' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[3] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_dettecnico_response, lstr_arg)
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_7.dw_detalle_metafisicas.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF
//
end event

type tabpage_8 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Recursos"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_recursos dw_detalle_recursos
cb_recurso cb_recurso
end type

on tabpage_8.create
this.dw_detalle_recursos=create dw_detalle_recursos
this.cb_recurso=create cb_recurso
this.Control[]={this.dw_detalle_recursos,&
this.cb_recurso}
end on

on tabpage_8.destroy
destroy(this.dw_detalle_recursos)
destroy(this.cb_recurso)
end on

type dw_detalle_recursos from datawindow within tabpage_8
event type boolean ue_grabar ( )
event type boolean ue_pregrabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 50
string title = "none"
string dataobject = "dw_mnto_detrecursos_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_grabar();Datetime ld_d_finicioe, ld_d_ffine, ld_d_finicior, ld_d_ffinr, ld_d_flineabase,ld_D_FINIASIGNA,ld_D_FFINASIGNA,ld_pi_a_feccre
String ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String ls_c_npredeceso, ls_c_dobs, ls_pi_a_nomprg, ls_usuario
Integer li_pi_n_estado
Long ll_n_citemdetp,ll_N_CODROL,ll_N_PCTJEDEDIC,ll_N_CODRECURSO,ll_po_n_codrecurso,ll_pi_n_codrecurso
Long ll_n_codestado, ll_n_lineabase, ll_n_incencpce, ll_n_incencpcr, ll_codigo
Double ldou_n_duracione, ldou_n_trabajoe, ldou_n_duracionr, ldou_n_trabajor, ldou_n_avanceesti, ldou_n_avancereal
Double ldou_n_costoestim, ldou_n_costoreal
Boolean lb_result = false
String ls_error, ls_spbd
Long ll_fila, ll_n_cproyecto, ll_fila_dws, ll_nulo
DwItemStatus ldwis_object
DataStore ldws_store

setnull(ll_nulo)
This.accepttext( )

ll_n_cproyecto = dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg = 'W_EDT_PROYECTO'
ls_usuario = gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object = This.GetItemStatus(ll_fila, 0, Primary!)

    ll_N_CITEMDETP 		= THIS.object.N_CITEMDETP[ll_fila]
	ll_N_CODRECURSO 	= THIS.object.N_CODRECURSO[ll_fila]
    ll_N_CODROL 			= THIS.object.N_CODROL[ll_fila]
	ll_N_PCTJEDEDIC 		= THIS.object.N_PCTJEDEDIC[ll_fila]
	ls_C_DOBS 				= trim(THIS.object.C_DOBS[ll_fila])
	ld_D_FINIASIGNA 		= THIS.object.D_FINIASIGNA[ll_fila]
    ld_D_FFINASIGNA 		= THIS.object.D_FFINASIGNA[ll_fila]
	 
	li_pi_n_estado 			= THIS.GetItemNumber(ll_fila,'n_estado')
	
	if isnull(ll_N_CODRECURSO) 	then ll_N_CODRECURSO	= 0
	if isnull(ll_N_CODROL) 		then ll_N_CODROL			= 0
	if isnull(ll_N_PCTJEDEDIC) 	then ll_N_PCTJEDEDIC	= 0
	if isnull(ls_C_DOBS) 			then ls_C_DOBS				= ' '
	
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETRECURSOS"
		SQLCA.PKG_USP_INS_DETRECURSOS(ls_usuario, ld_pi_a_feccre,ls_pi_a_nomprg, li_pi_n_estado,ll_N_CPROYECTO,ll_N_CITEMDETP,ll_N_CODRECURSO,ll_N_CODROL,ll_N_PCTJEDEDIC,ls_C_DOBS,ld_D_FINIASIGNA,ld_D_FFINASIGNA, ls_po_valor_retorno, ls_po_msg_retorno)

		if trim(ls_po_valor_retorno) 	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then ls_po_msg_retorno 	= SQLCA.sqlerrtext
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETRECUROS"
		//Validar Concurrencia
		SQLCA.PKG_USP_UPD_DETRECURSOS(ls_usuario, ld_pi_a_feccre, ls_pi_a_nomprg, li_pi_n_estado,ll_N_CPROYECTO,ll_N_CITEMDETP,ll_N_CODRECURSO,ll_N_CODROL,ll_N_PCTJEDEDIC,ls_C_DOBS,ld_D_FINIASIGNA,ld_D_FFINASIGNA, ls_po_valor_retorno, ls_po_msg_retorno)
		ll_po_n_codrecurso = ll_pi_n_codrecurso
		
		if trim(ls_po_valor_retorno) = "" then ls_po_valor_retorno = string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) = "" then ls_po_msg_retorno = SQLCA.sqlerrtext
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	END IF
NEXT

// Actualizamos los registros eliminados
ldws_store = Create DataStore
ldws_store.DataObject = This.DataOBject
ldws_store.SetTransObject(SQLCA)

This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
ldws_store.accepttext( )
for ll_fila_dws = 1 to ldws_store.RowCount()
	ll_n_citemdetp = ldws_store.object.N_CITEMDETP[ll_fila_dws]
	
	ls_spbd = "USP_DEL_DETRECURSOS2"
	SQLCA.PKG_USP_DEL_DETRECURSO2( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
	
	if trim(ls_po_valor_retorno) 	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
	if trim(ls_po_msg_retorno) 	= "" then ls_po_msg_retorno 	= SQLCA.sqlerrtext
	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
		ROLLBACK USING SQLCA;
		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
		Destroy ldws_store
		Return FALSE
	END IF
next
Destroy ldws_store

RETURN TRUE

end event

event type boolean ue_pregrabar();Long 		ll_fila,ll_dato
Long 		ll_n_codfasepr, ll_n_codprocpr, ll_n_codactpr
Datetime ldt_fecha
Date		ld_ini_proy, ld_fin_proy
Date  		ld_ini_asig, ld_fin_asig
DwItemStatus ldwis_object
Datawindow dw_recurso

AcceptText()
FOR ll_fila = 1 TO rowcount()
	ldwis_object = This.GetItemStatus(ll_fila, 0, Primary!)
	
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN

		ll_dato = THIS.getitemnumber( ll_fila, 'N_CODRECURSO')
		If IsNull( ll_dato) Then
			MessageBox(dw_datos.title,'Debe de seleccionar el Recurso.', Exclamation!)						
			Tab_2.SelectTab(5)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)		
			THIS.SetColumn('N_CODRECURSO')
			SetFocus()
			RETURN FALSE
		END IF
		
		ll_dato = THIS.getitemnumber( ll_fila, 'N_CODROL')
		If IsNull( ll_dato) Then
			MessageBox(dw_datos.title,'Debe de seleccionar el Rol.', Exclamation!)			
			Tab_2.SelectTab(5)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)		
			THIS.SetColumn('N_CODROL')
			SetFocus()
			RETURN FALSE
		END IF
		
//		ll_dato = THIS.getitemnumber( ll_fila, 'N_PCTJEDEDIC')
//		If IsNull( ll_dato) or ll_dato<=0 Then
//			MessageBox(dw_datos.title,'Debe ingresar el Porcentaje Dedicación.', Exclamation!)			
//			Tab_2.SelectTab(4)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)
//			THIS.SetColumn('N_PCTJEDEDIC')
//			SetFocus()
//			RETURN FALSE
//		END IF
		// % de Porcentaje de Dedicación
		ll_dato	= object.n_pctjededic[ll_fila]
		if isnull(ll_dato) then ll_dato = 0
		if ll_dato > 100 then			
			Messagebox(dw_datos.title, "El % de Dedicación no puede ser mayor al 100%." )
			Tab_2.SelectTab(5)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn('n_pctjededic')	
			RETURN FALSE
		end if	
		
		IF ll_dato>100 THEN
			MessageBox(dw_datos.title,'Debe ingresar un Porcentaje menor o igual al 100.', Exclamation!)			
			Tab_2.SelectTab(5)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			THIS.SetColumn('N_PCTJEDEDIC')
			SetFocus()
			RETURN FALSE
		END IF
		
		ldt_fecha = THIS.object.D_FINIASIGNA[ll_fila]
		IF Isnull(ldt_fecha) THEN
			MessageBox(dw_datos.title,'Debe ingresar Fecha Inicio Asignación.', Exclamation!)			
			Tab_2.SelectTab(5)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			THIS.SetColumn('D_FINIASIGNA')
			SetFocus()
			RETURN FALSE
		END IF 

//		ldt_fecha = THIS.object.D_FFINASIGNA[ll_fila]  //MCZ 08.05.19
//		IF Isnull(ldt_fecha) THEN
//			MessageBox(dw_datos.title,'Debe ingresar Fecha Fin Asignación.', Exclamation!)			
//			Tab_2.SelectTab(5)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			THIS.SetColumn('D_FFINASIGNA')
//			SetFocus()
//			RETURN FALSE
//		END IF		

		// Validación de fechas
		ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
		ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')		
		ld_ini_asig	= Date(Object.d_finiasigna[ll_fila])
		ld_fin_asig	= Date(Object.d_ffinasigna[ll_fila])
	
		if ld_ini_asig < ld_ini_proy then
			Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser menor a la Fecha Inicio del Proyecto." )
			Tab_2.SelectTab(5)
			SetColumn('d_finiasigna')
			return false
		elseif ld_ini_asig > ld_fin_proy then
			Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser mayor a la Fecha Fin del Proyecto." )
			Tab_2.SelectTab(5)
			SetColumn('d_finiasigna')
			return false
		elseif ld_ini_asig > ld_fin_asig then
			Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser mayor a la Fecha Fin Asignación." )
			Tab_2.SelectTab(5)
			SetColumn('d_finiasigna')
			return false
		end if
	
//		if ld_fin_asig < ld_ini_proy then  // MCZ 08.05.19
//			Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser menor a la Fecha Inicio del Proyecto." )
//			Tab_2.SelectTab(5)
//			SetColumn('d_ffinasigna')
//			return false
//		elseif ld_fin_asig > ld_fin_proy then
//			Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser mayor a la Fecha Fin del Proyecto." )
//			Tab_2.SelectTab(5)
//			SetColumn('d_ffinasigna')
//			return false
//		elseif ld_fin_asig < ld_ini_asig then
//			Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser menor a la Fecha Inicio Asignación." )
//			Tab_2.SelectTab(5)
//			SetColumn('d_ffinasigna')
//			return false
//		end if
			
	END IF 
NEXT

RETURN TRUE
end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if
end event

event buttonclicked;str_argumentos  lstr_arg
Long ll_n_codclasepr, ll_codigo, ll_nulo

This.AcceptText()
This.ScrollToRow(row)
ll_n_codclasepr = dw_datos.Object.n_codclasepr[dw_datos.GetRow()] // Tipo de Inversión
setnull(ll_nulo)
Choose Case dwo.Name
CASE  'b_rol'
	lstr_arg.arg_string[1] = "Búsqueda de Roles "
	lstr_arg.arg_string[2] = "dw_bqd_roles_activas"
	lstr_arg.arg_string[3] = "n_codrol"
	lstr_arg.arg_string[4] = "c_desrol"
	lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
	lstr_arg.arg_long[1] 	= 0	// Indicador de parámetro de filtrado de datos
	openwithparm (w_bqd_general, lstr_arg )
	lstr_arg = Message.PowerObjectParm
	if lstr_arg.arg_string[1] = "C" then return
	this.object.n_codrol[this.GetRow()] = Long(lstr_arg.arg_string[1])
	this.SetFocus() 
	
CASE  'b_c_drecurso'
	lstr_arg.arg_string[1] = "Búsqueda de Recurso del Proyecto"
	lstr_arg.arg_string[2] = "dw_bqd_recursos_activos"
	lstr_arg.arg_string[3] = "n_codrecurso"
	lstr_arg.arg_string[4] = "c_drecurso"
	lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
	lstr_arg.arg_long[1] 	= 0	// Indicador de parámetro de filtrado de datos
	openwithparm (w_bqd_general, lstr_arg )
	lstr_arg = Message.PowerObjectParm
	if lstr_arg.arg_string[1] = "C" then return
	this.object.n_codrecurso[this.GetRow()] = Long(lstr_arg.arg_string[1])
     this.SetFocus()
	  
Case 'b_insert' 
	ib_insert = true
	This.object.n_estado[rowcount()] = 1
	This.ScrollToRow(rowcount())
	This.selectrow( 0, false)
	This.selectrow( rowcount(), true)
	This.SetFocus()
	
Case 'b_delete' 
	ib_insert = true
	This.DeleteRow(This.GetRow())
	
End Choose

end event

event editchanged;//Date	ld_ini_proy, ld_fin_proy
//Date  ld_ini_asig, ld_fin_asig
//Date	ld_ini_old, ld_fin_old
//
//ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
//ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')
//
//ld_ini_old 	= Date(GetItemDateTime(GetRow(), 'd_finiasigna', Primary!, TRUE ))
//ld_fin_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinasigna', Primary!, TRUE ))
//AcceptText()
//ld_ini_asig	= Date(Object.d_finiasigna[row])
//ld_fin_asig	= Date(Object.d_ffinasigna[row])
//ib_insert = true
//Choose Case dwo.Name		
//	Case 'n_pctjededic'
//		object.n_pctjededic[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Dedicación no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_pctjededic', GetItemDecimal(GetRow(), 'n_pctjededic', primary!, TRUE ))	
//			SetColumn('n_pctjededic')
//			return
//		end if
//// FECHA ASIGNACIÓN
//	Case 'd_finiasigna'
//			if date(data) > ld_fin_asig then
//				Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser mayor a la Fecha Fin Asignación." )
//				This.SetItem( row, 'd_finiasigna', ld_ini_old)
//				SetColumn('d_finiasigna')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_finiasigna', ld_ini_old)
//				SetColumn('d_finiasigna')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_finiasigna', ld_ini_old)
//				SetColumn('d_finiasigna')
//				return
//			end if
//	Case 'd_ffinasigna'
//			if date(data) < ld_ini_asig then
//				Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser menor a la Fecha Inicio Asignación." )
//				This.SetItem( row, 'd_ffinasigna', ld_fin_old)
//				SetColumn('d_ffinasigna')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_ffinasigna', ld_fin_old)
//				SetColumn('d_ffinasigna')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_ffinasigna', ld_fin_old)
//				SetColumn('d_ffinasigna')
//				return
//			end if
//End Choose

end event

event retrieveend;//this.Modify('d_finicioe.Color=' + string(RGB(250,100,100)))
//this.Modify('d_ffine.Color=' + string(RGB(250,100,100)))
//this.Modify('n_avanceesti.Color=' + string(RGB(250,100,100)))
//this.Modify('n_duracionr.Color=' + string(RGB(250,100,100)))
//this.Modify('d_finicior.Color=' + string(RGB(250,100,100)))
//this.Modify('d_ffinr.Color=' + string(RGB(250,100,100)))
//this.Modify('n_avancereal.Color=' + string(RGB(250,100,100)))
//this.Modify('n_codestado.Color=' + string(RGB(250,100,100)))
//
//this.Modify('d_finicioe.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('d_ffine.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_avanceesti.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_duracionr.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('d_finicior.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('d_ffinr.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_avancereal.BackGround.Color=' + string(RGB(209,242,235)))
This.ResetUpdate()


this.Modify('n_pctjededic.Color=' + string(RGB(250,100,100)))
this.Modify('d_finiasigna.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffinasigna.Color=' + string(RGB(250,100,100)))
this.Modify('c_dobs.Color=' + string(RGB(250,100,100)))

this.Modify('n_pctjededic.BackGround.Color=' +  string(RGB(209,242,235)))
this.Modify('d_finiasigna.BackGround.Color=' +  string(RGB(209,242,235)))
this.Modify('d_ffinasigna.BackGround.Color=' +  string(RGB(209,242,235)))
this.Modify('c_dobs.BackGround.Color=' +  string(RGB(209,242,235)))



end event

event itemchanged;Date	ld_ini_proy, ld_fin_proy
Date  ld_ini_asig, ld_fin_asig
Date	ld_ini_old, ld_fin_old

ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')

ld_ini_old 	= Date(GetItemDateTime(GetRow(), 'd_finiasigna', Primary!, TRUE ))
ld_fin_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinasigna', Primary!, TRUE ))
AcceptText()
ld_ini_asig	= Date(Object.d_finiasigna[row])
ld_fin_asig	= Date(Object.d_ffinasigna[row])
ib_insert = true
Choose Case dwo.Name		
	Case 'n_pctjededic'
		object.n_pctjededic[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Dedicación no puede ser mayor al 100%." )
			This.SetItem( row, 'n_pctjededic', GetItemDecimal(GetRow(), 'n_pctjededic', primary!, TRUE ))	
			SetColumn('n_pctjededic')
			return
		end if
		
// FECHA ASIGNACIÓN
	Case 'd_finiasigna'
			if date(data) > ld_fin_asig then
				Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser mayor a la Fecha Fin Asignación." )
			//	This.SetItem( row, 'd_finiasigna', ld_ini_old)
				SetColumn('d_finiasigna')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser menor a la Fecha Inicio del Proyecto." )
			//	This.SetItem( row, 'd_finiasigna', ld_ini_old)
				SetColumn('d_finiasigna')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio Asignación no puede ser mayor a la Fecha Fin del Proyecto." )
			//	This.SetItem( row, 'd_finiasigna', ld_ini_old)
				SetColumn('d_finiasigna')
				return
			end if
	Case 'd_ffinasigna'
			if date(data) < ld_ini_asig then
				Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser menor a la Fecha Inicio Asignación." )
			//	This.SetItem( row, 'd_ffinasigna', ld_fin_old)
				SetColumn('d_ffinasigna')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser menor a la Fecha Inicio del Proyecto." )
			//	This.SetItem( row, 'd_ffinasigna', ld_fin_old)
				SetColumn('d_ffinasigna')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha Fin Asignación no puede ser mayor a la Fecha Fin del Proyecto." )
		//		This.SetItem( row, 'd_ffinasigna', ld_fin_old)
				SetColumn('d_ffinasigna')
				return
			end if
End Choose

end event

event losefocus;This.accepttext( )
end event

type cb_recurso from commandbutton within tabpage_8
boolean visible = false
integer x = 55
integer y = 752
integer width = 494
integer height = 96
integer taborder = 190
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Recursos.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[4] = 'w_edt_detrecursos' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[4] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_detrecursos_response, lstr_arg)
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_8.dw_detalle_recursos.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF


end event

type tabpage_10 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Financiamientos"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_financiamiento dw_detalle_financiamiento
cb_financiamiento cb_financiamiento
end type

on tabpage_10.create
this.dw_detalle_financiamiento=create dw_detalle_financiamiento
this.cb_financiamiento=create cb_financiamiento
this.Control[]={this.dw_detalle_financiamiento,&
this.cb_financiamiento}
end on

on tabpage_10.destroy
destroy(this.dw_detalle_financiamiento)
destroy(this.cb_financiamiento)
end on

type dw_detalle_financiamiento from datawindow within tabpage_10
event type boolean ue_grabar ( )
event type boolean ue_pregrabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 80
string title = "none"
string dataobject = "dw_mnto_detfinancmto_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_grabar();String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_c_dobs, ls_pi_a_nomprg, ls_usuario
String		ls_error, ls_spbd
Integer	li_pi_n_estado
Boolean	lb_result = false
Long		ll_fila, ll_n_cproyecto, ll_fila_dws, ll_nulo, ll_codigo
Long		ll_n_citemdetp, ll_n_codfasepr, ll_n_codprocpr
Long		ll_n_codtipofnc, ll_n_centfncmto, ll_n_codmoneda
Double	ldou_n_tasacambio, ldou_n_tasaintere, ldou_n_importefin
DwItemStatus	ldwis_object
DataStore	ldws_store

setnull(ll_nulo)
This.accepttext( )
//IF This.ModifiedCount() = 0 AND This.DeletedCount() = 0 THEN RETURN FALSE

ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
//ls_pi_a_nomprg 	= Upper(parent.ClassName())
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
			
 	ll_n_citemdetp 			= This.object.N_CITEMDETP[ll_fila]
	ll_n_codfasepr 			= This.object.N_CODFASEPR[ll_fila]
    ll_n_codprocpr 			= This.object.N_CODPROCPR [ll_fila]
	ll_n_codtipofnc			= This.object.N_CODTIPOFNC[ll_fila]
	ll_n_centfncmto			= This.object.N_CENTFNCMTO[ll_fila]
	ll_n_codmoneda		= This.object.N_CODMONEDA[ll_fila]
	ldou_n_tasacambio	= This.object.N_TASACAMBIO[ll_fila]
	ldou_n_tasaintere		= This.object.N_TASAINTERE[ll_fila]
	ldou_n_importefin		= This.object.N_IMPORTEFIN[ll_fila]	 
	li_pi_n_estado 			= This.GetItemNumber(ll_fila,'n_estado')
	
	if isnull(ldou_n_tasacambio)  then ldou_n_tasacambio	= 0
	if isnull(ldou_n_tasaintere) then ldou_n_tasaintere		= 0
	if isnull(ldou_n_importefin) then ldou_n_importefin		= 0
	
	ll_codigo = ll_n_citemdetp
		
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETFINANCMTO_PROYECTO"	
		SQLCA.PKG_USP_INS_DETFINANCMTO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_codtipofnc, ll_n_centfncmto, ll_n_codmoneda, ldou_n_tasacambio, ldou_n_tasaintere, ldou_n_importefin, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno)
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETFINANCMTO_PROYECTO"
		SQLCA.PKG_USP_UPD_DETFINANCMTO_PROYECTO( ls_usuario, ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_codigo, ll_n_codfasepr, ll_n_codprocpr, ll_n_codtipofnc, ll_n_centfncmto, ll_n_codmoneda, ldou_n_tasacambio, ldou_n_tasaintere, ldou_n_importefin, ls_po_valor_retorno, ls_po_msg_retorno)
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	END IF

NEXT

// Actualizamos los registros eliminados
ldws_store	= Create DataStore
ldws_store.DataObject = This.DataOBject
ldws_store.SetTransObject(SQLCA)

This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
ldws_store.accepttext( )
for ll_fila_dws = 1 to ldws_store.RowCount()
	ll_n_citemdetp		= ldws_store.object.N_CITEMDETP[ll_fila_dws]
	
	ls_spbd = "USP_DEL_DETFINANCMTO_PROYECTO"
	SQLCA.PKG_USP_DEL_DETFINANCMTO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
	if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
	if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
	
	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
		ROLLBACK USING SQLCA;
		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
		Destroy ldws_store
		Return FALSE
	END IF
next
Destroy ldws_store

RETURN TRUE

end event

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_codigo
DwItemStatus	ldwis_object

AcceptText()
FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN
		// Fase
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codfasepr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Fase en el detalle de Financiamiento.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Etapa
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codprocpr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Etapa en el detalle de  Financiamiento.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if		
		// Tipo Financiamiento
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codtipofnc')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar el Tipo de Financiamiento en el detalle de Financiamiento.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
		// Entidad de Financiamiento
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_centfncmto')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Entidad de Financiamiento en el detalle de Financiamiento.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if			
		// Moneda
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codmoneda')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Moneda en el detalle de Financiamiento.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
		// Tasa de Cambio
		if object.n_tasacambio[ll_fila] < 0 then
			messagebox(dw_datos.title, "La Tasa de Cambio en el detalle de Financiamiento no puede ser negativo.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn("n_tasacambio")
			SetFocus()
			RETURN FALSE
		end if	
		// Tasa de Interés
		if object.n_tasaintere[ll_fila] < 0 then
			messagebox(dw_datos.title, "La Tasa de Interés en el detalle de Financiamiento no puede ser negativo.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn("n_tasaintere")
			SetFocus()
			RETURN FALSE
		end if	
		// Monto de Financiamiento
		if object.n_importefin[ll_fila] < 0 then
			messagebox(dw_datos.title, "El Monto de Financiamiento en el detalle de Financiamiento no puede ser negativo.")
			Tab_2.SelectTab(6)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn("n_importefin")
			SetFocus()
			RETURN FALSE
		end if			
	END IF
NEXT

RETURN TRUE
end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if
end event

event buttonclicked;str_argumentos  lstr_arg
Long		ll_n_codclasepr, ll_codigo, ll_nulo

This.AcceptText()
This.ScrollToRow(row)
ll_n_codclasepr	= dw_datos.Object.n_codclasepr[dw_datos.GetRow()]	// Tipo de Inversión
setnull(ll_nulo)
Choose Case dwo.Name
	Case 'b_insert' 		
		ib_insert = true
		This.object.n_estado[rowcount()] = 1
		This.ScrollToRow(rowcount())
		This.selectrow( 0, false)
		This.selectrow( rowcount(), true)
		This.SetFocus()
		
		if isnull(dw_datos.Object.n_codprocpr[dw_datos.getrow()]) or dw_datos.Object.n_codprocpr[dw_datos.getrow()]=0 then
			this.deleterow( rowcount())
			Messagebox(dw_datos.Title,"No ha seleccionado la Etapa del proyecto", Exclamation!)
			return
		end if	
		This.Object.n_codfasepr[RowCount()] 	= dw_datos.Object.n_codfasepr[dw_datos.getrow()]
    	    	This.Object.fase[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codfasepr)',"+string(dw_datos.getrow())+")") //descripción de la fase
		This.Object.n_codprocpr[RowCount()] 	= dw_datos.Object.n_codprocpr[dw_datos.getrow()]
    	    	This.Object.etapa[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codprocpr)',"+string(dw_datos.getrow())+")") //descripción de la etapa				  
				  
	Case 'b_delete' 
		ib_insert = true
		This.DeleteRow(This.GetRow())
		
	Case 'b_fase'
		Tab_2.SetFocus()
		This.SetColumn('n_citemdetp')
		if isnull(ll_n_codclasepr) or ll_n_codclasepr = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Tipo de inversión", Exclamation!)
			dw_datos.SetColumn('n_codclasepr')
			dw_datos.SetFocus()	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Fase"
		lstr_arg.arg_string[2] = "dw_bqd_fase_x_tipoinversion"
		lstr_arg.arg_string[3] = "n_codfasepr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_codfasepr[This.GetRow()]) or (This.Object.n_codfasepr[This.GetRow()] <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.etapa[This.GetRow()]				= ""  
					  
			This.Object.n_codfasepr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.fase[This.GetRow()]			= lstr_arg.arg_string[2]		  
		end if
		
	Case 'b_etapa'
		ll_codigo	= This.Object.n_codfasepr[This.GetRow()] 
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Fase en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Etapa"
		lstr_arg.arg_string[2] = "dw_bqd_etapa_x_tipoinver_fase"
		lstr_arg.arg_string[3] = "n_codprocpr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 2	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		lstr_arg.arg_long[3]	= ll_codigo	// Fase del detalle de la actividad
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN

		if IsNull(This.Object.n_codprocpr[This.GetRow()]) or (This.Object.n_codprocpr[This.GetRow()] <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.etapa[This.GetRow()]				= lstr_arg.arg_string[2]  	  
		end if
		
	Case 'b_tipo_financiamiento'
	//	n_componente
		lstr_arg.arg_string[1] = "Buscar Tipo de Financiamiento"				
		lstr_arg.arg_string[2] = "dw_bqd_tipo_financiamiento"
		lstr_arg.arg_string[3] = "n_codtipofnc"
		lstr_arg.arg_string[4] = "c_destipofnc"
		lstr_arg.arg_integer[1]  = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	  = 0	// Indicador de parámetro de filtrado de datos
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_codtipofnc[This.GetRow()] ) or (This.Object.n_codtipofnc[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 					  
			This.Object.n_codtipofnc[This.GetRow()] 			= long(lstr_arg.arg_string[1])
    	    		This.Object.tipo_financiamiento[This.GetRow()]		= lstr_arg.arg_string[2]  		  
		end if
	
	Case 'b_entidad_financiamiento'
	//	n_componente
		lstr_arg.arg_string[1] = "Buscar Entidad de Financiamiento"				
		lstr_arg.arg_string[2] = "dw_bqd_entidad_financiamiento"
		lstr_arg.arg_string[3] = "n_centfncmto"
		lstr_arg.arg_string[4] = "c_dentfncmto"
		lstr_arg.arg_integer[1]  = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	  = 0	// Indicador de parámetro de filtrado de datos
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_centfncmto[This.GetRow()] ) or (This.Object.n_centfncmto[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 					  
			This.Object.n_centfncmto[This.GetRow()] 				= long(lstr_arg.arg_string[1])
    	    		This.Object.entidad_financiamiento[This.GetRow()]	= lstr_arg.arg_string[2]  		  
		end if
	
End Choose
end event

event editchanged;This.accepttext( )
ib_insert = true
end event

event retrieveend;this.Modify('n_importefin.Color=' + string(RGB(250,100,100)))
this.Modify('n_tasaintere.Color=' + string(RGB(250,100,100)))
this.Modify('n_tasacambio.Color=' + string(RGB(250,100,100)))
this.Modify('n_codmoneda.Color=' + string(RGB(250,100,100)))

this.Modify('n_importefin.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_tasaintere.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_tasacambio.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_codmoneda.BackGround.Color=' + string(RGB(209,242,235)))
This.ResetUpdate()
end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_fase'
		This.SetColumn('fase')
	Case 'b_etapa'
		This.SetColumn('etapa')
	Case 'b_tipo_financiamiento'
		This.SetColumn('tipo_financiamiento')	
	Case 'b_entidad_financiamiento'
		This.SetColumn('entidad_financiamiento')	
End Choose
end event

type cb_financiamiento from commandbutton within tabpage_10
boolean visible = false
integer x = 55
integer y = 752
integer width = 631
integer height = 96
integer taborder = 190
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Financiamiento.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[5] = 'w_edt_detfinancmto' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[5] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_detfinancmto_response, lstr_arg)
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_10.dw_detalle_financiamiento.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF


end event

type tabpage_11 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Convenios"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_convenio dw_detalle_convenio
cb_convenio cb_convenio
end type

on tabpage_11.create
this.dw_detalle_convenio=create dw_detalle_convenio
this.cb_convenio=create cb_convenio
this.Control[]={this.dw_detalle_convenio,&
this.cb_convenio}
end on

on tabpage_11.destroy
destroy(this.dw_detalle_convenio)
destroy(this.cb_convenio)
end on

type dw_detalle_convenio from datawindow within tabpage_11
event type boolean ue_pregrabar ( )
event type boolean ue_grabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 80
string title = "none"
string dataobject = "dw_mnto_detconvenio_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_codigo
String		ls_codigo
Datetime	ldt_fecha
Date		ld_fin_proy, ld_ini_proy
DwItemStatus	ldwis_object

AcceptText()
FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN
		// Fase
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codfasepr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Fase en el detalle de convenios.")
			Tab_2.SelectTab(7)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Etapa
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codprocpr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Etapa en el detalle de convenios.")
			Tab_2.SelectTab(7)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if		
		// Entidad de Financiamiento
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_centfncmto')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Entidad de Financiamiento en el detalle de convenios.")
			Tab_2.SelectTab(7)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
		// N° de Convenio
		ls_codigo	= This.GetItemString(ll_fila, 'c_nconvenio')
		if isnull(ls_codigo) or trim(ls_codigo) = "" then
			messagebox(dw_datos.title, "Debe de ingresar el N° de Convenio en el detalle de convenios.")
			Tab_2.SelectTab(7)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn('c_nconvenio')
			SetFocus()
			RETURN FALSE
		end if	
		
//		// Fecha Firma de Convenio
//		ldt_fecha 	= object.D_FFIRMACONV[ll_fila]
//		ld_ini_proy 	= dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
//		ld_fin_proy 	= dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')
//		
//		IF date(ldt_fecha) < ld_ini_proy THEN	
//			MessageBox(dw_datos.title,'La Fecha Firma de Convenio no pueder ser menor a la fecha inicio del proyecto.', Exclamation!)
//			Tab_2.SelectTab(7)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('D_FFIRMACONV')
//			SetFocus()
//			Return false
//		END IF	 
//		IF date(ldt_fecha) > ld_fin_proy THEN	
//			MessageBox(dw_datos.title,'La Fecha Firma de Convenio no pueder ser mayor a la fecha fin del proyecto.', Exclamation!)
//			Tab_2.SelectTab(7)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('D_FFIRMACONV')
//			SetFocus()
//			Return false
//		END IF
		// Monto de Convenio
		if object.n_montoconve[ll_fila] < 0 then
			messagebox(dw_datos.title, "El Monto de Convenio en el detalle de convenios no puede ser negativo.")
			Tab_2.SelectTab(7)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if	
	END IF
NEXT

RETURN TRUE
end event

event type boolean ue_grabar();String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_pi_a_nomprg, ls_usuario
String		ls_c_pcontratac, ls_c_nconvenio, ls_c_referencia, ls_c_objetivo
String		ls_error, ls_spbd
Integer	li_pi_n_estado
Boolean	lb_result = false
Long		ll_fila, ll_n_cproyecto, ll_fila_dws, ll_nulo, ll_codigo
Long		ll_n_citemdetp, ll_n_codfasepr, ll_n_codprocpr, ll_n_estadoconv
Long		ll_n_centfncmto
Double	ldou_n_montoconve
Datetime	ldt_d_ffirmaconv
DwItemStatus	ldwis_object
DataStore	ldws_store

setnull(ll_nulo)
This.accepttext( )

ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
			
	ll_n_citemdetp			= this.object.n_citemdetp[ll_fila]
	ll_n_codfasepr			= this.object.n_codfasepr[ll_fila]
	ll_n_codprocpr			= this.object.n_codprocpr[ll_fila]
	ll_n_centfncmto 		= This.object.n_centfncmto[ll_fila]
    ls_c_pcontratac 		= trim(This.object.c_pcontratac[ll_fila])
	ls_c_nconvenio 			= trim(This.object.c_nconvenio[ll_fila])
	ldou_n_montoconve 	= This.object.n_montoconve[ll_fila]
	ls_c_referencia 			= trim(This.object.c_referencia[ll_fila])
    ls_c_objetivo 			= trim(This.object.c_objetivo[ll_fila])
	ldt_d_ffirmaconv		= This.object.d_ffirmaconv[ll_fila]
	ll_n_estadoconv		= This.object.n_estadoconv[ll_fila]
	li_pi_n_estado 		=  This.GetItemNumber(ll_fila,'n_estado')
	
	if isnull(ll_n_centfncmto)  then ll_n_centfncmto	= 0	
	if isnull(ls_c_pcontratac) then ls_c_pcontratac	= ' '
	if isnull(ls_c_nconvenio) then ls_c_nconvenio	= ' '
	if isnull(ls_c_referencia) then ls_c_referencia	= ' '
	if isnull(ls_c_objetivo) then ls_c_objetivo	= ' '
	
	ll_codigo = ll_n_citemdetp
	
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETCONVENIO_PROYECTO"	
		SQLCA.PKG_USP_INS_DETCONVENIO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_centfncmto, ls_c_pcontratac, ls_c_nconvenio, ldou_n_montoconve, ls_c_referencia, ls_c_objetivo, ldt_d_ffirmaconv, ll_n_estadoconv, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno ) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETCONVENIO_PROYECTO"
		SQLCA.PKG_USP_UPD_DETCONVENIO_PROYECTO( ls_usuario, ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_codigo, ll_n_codfasepr, ll_n_codprocpr, ll_n_centfncmto, ls_c_pcontratac, ls_c_nconvenio, ldou_n_montoconve, ls_c_referencia, ls_c_objetivo, ldt_d_ffirmaconv, ll_n_estadoconv, ls_po_valor_retorno, ls_po_msg_retorno ) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	END IF
		
NEXT

// Actualizamos los registros eliminados
ldws_store	= Create DataStore
ldws_store.DataObject = This.DataOBject
ldws_store.SetTransObject(SQLCA)

This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
ldws_store.accepttext( )
for ll_fila_dws = 1 to ldws_store.RowCount()
	ll_n_citemdetp		= ldws_store.object.N_CITEMDETP[ll_fila_dws]
	
	ls_spbd = "USP_DEL_DETCONVENIO_PROYECTO"
	SQLCA.PKG_USP_DEL_DETCONVENIO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
	if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
	if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
	
	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
		ROLLBACK USING SQLCA;
		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
		Destroy ldws_store
		Return FALSE
	END IF
next
Destroy ldws_store

RETURN TRUE

end event

event doubleclicked;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento para invocar la ventana de edición
Fecha		    					: 21-11-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
egasparv		21-11-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
//Long  		ll_codigo
//Integer	li_estado, li_count
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//if This.RowCount() <= 0 then Return
//if row >0 and row <= RowCount() then
//	ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//	IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//		if UpperBound(gs_window[] ) > 0 then
//			if gs_window[6] = 'w_edt_deconvenio' then
//				Messagebox("Aviso", "La ventana: '"+ gs_window_title[6] + "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//		end if
//		lstr_arg.arg_string[1] =String(ll_codigo) //codigo del proyecto
//		lstr_arg.arg_string[2] =String(this.Object.n_citemdetp[this.GetRow()]) //numero de item
//		lstr_arg.arg_string[3] ='M' //tipo
//		lstr_arg.arg_string[4] ='M' //si esta anulado o borrado
//		lstr_arg.arg_string[5] =string(0) //numero de fila
//		lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] //nombre del proyecto
//		lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) //codigo de clase
//		lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//		li_estado = this.GetItemNumber(row,'n_estado')
//		IF li_estado <> 1 then
//			lstr_arg.arg_string[4] ='C'
//		end if
//		Openwithparm(w_edt_deconvenio_response, lstr_arg)
//		
//		ls_actualizar_dw	= Message.stringparm
//		if ls_actualizar_dw = 'SI' then
//			this.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//		end if
//	END IF
//end if
//
end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if
end event

event buttonclicked;str_argumentos  lstr_arg
Long		ll_n_codclasepr, ll_codigo, ll_nulo

This.AcceptText()
This.ScrollToRow(row)
ll_n_codclasepr	= dw_datos.Object.n_codclasepr[dw_datos.GetRow()]	// Tipo de Inversión
setnull(ll_nulo)
Choose Case dwo.Name
	Case 'b_insert' 		
		ib_insert = true
		This.object.n_estado[rowcount()] = 1
		This.ScrollToRow(rowcount())
		This.selectrow( 0, false)
		This.selectrow( rowcount(), true)
		//This.SetFocus()
		SetColumn('fase')
		
		if isnull(dw_datos.Object.n_codprocpr[dw_datos.getrow()]) or dw_datos.Object.n_codprocpr[dw_datos.getrow()]=0 then
			this.deleterow( rowcount())
			Messagebox(dw_datos.Title,"No ha seleccionado la Etapa del proyecto", Exclamation!)
			return
		end if	
		This.Object.n_codfasepr[RowCount()] 	= dw_datos.Object.n_codfasepr[dw_datos.getrow()]
    	    	This.Object.fase[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codfasepr)',"+string(dw_datos.getrow())+")") //descripción de la fase
		This.Object.n_codprocpr[RowCount()] 	= dw_datos.Object.n_codprocpr[dw_datos.getrow()]
    	    	This.Object.etapa[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codprocpr)',"+string(dw_datos.getrow())+")") //descripción de la etapa				  
				  
	Case 'b_delete' 
		ib_insert = true
		This.DeleteRow(This.GetRow())
		
	Case 'b_fase'		
		if isnull(ll_n_codclasepr) or ll_n_codclasepr = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Tipo de inversión", Exclamation!)
			dw_datos.SetColumn('n_codclasepr')
			dw_datos.SetFocus()	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Fase"
		lstr_arg.arg_string[2] = "dw_bqd_fase_x_tipoinversion"
		lstr_arg.arg_string[3] = "n_codfasepr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if Isnull(This.Object.n_codfasepr[This.GetRow()]) or (This.Object.n_codfasepr[This.GetRow()]  <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.etapa[This.GetRow()]				= ""  
					  
			This.Object.n_codfasepr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.fase[This.GetRow()]			= lstr_arg.arg_string[2] 
		end if    	    
         dw_datos.SetFocus()
			
	Case 'b_etapa'
		ll_codigo	= This.Object.n_codfasepr[This.GetRow()] // Fase del detalle de la actividad
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Fase en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Etapa"
		lstr_arg.arg_string[2] = "dw_bqd_etapa_x_tipoinver_fase"
		lstr_arg.arg_string[3] = "n_codprocpr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 2	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		lstr_arg.arg_long[3]	= ll_codigo	// Fase del detalle de la actividad
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if Isnull(This.Object.n_codprocpr[This.GetRow()]) or (This.Object.n_codprocpr[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 			
			This.Object.n_codprocpr[This.GetRow()] = long(lstr_arg.arg_string[1])
    	   		This.Object.etapa[This.GetRow()]			= lstr_arg.arg_string[2] 		  					  
		end if		    	     
         dw_datos.SetFocus()
			
	Case 'b_entidad_financiamiento'		
		lstr_arg.arg_string[1] = "Buscar Entidad de Financiamiento"
		lstr_arg.arg_string[2] = "dw_bqd_entidad_financiamiento"
		lstr_arg.arg_string[3] = "n_centfncmto"
		lstr_arg.arg_string[4] = "c_dentfncmto"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 0	// Indicador de parámetro de filtrado de datos
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		if Isnull(This.Object.n_centfncmto[This.GetRow()]) or (This.Object.n_centfncmto[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 
			 This.Object.n_centfncmto[This.GetRow()] 				= long(lstr_arg.arg_string[1])
			 This.Object.entidad_financiamiento[This.GetRow()]	= lstr_arg.arg_string[2]  
		end if
         dw_datos.SetFocus()	
End Choose
end event

event retrieveend;this.Modify('n_montoconve.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffirmaconv.Color=' + string(RGB(250,100,100)))
this.Modify('c_objetivo.Color=' + string(RGB(250,100,100)))
this.Modify('c_referencia.Color=' + string(RGB(250,100,100)))
this.Modify('c_nconvenio.Color=' + string(RGB(250,100,100)))
this.Modify('c_pcontratac.Color=' + string(RGB(250,100,100)))

this.Modify('n_montoconve.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffirmaconv.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_objetivo.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_referencia.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_nconvenio.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_pcontratac.BackGround.Color=' + string(RGB(209,242,235)))
This.ResetUpdate()
end event

event editchanged;ib_insert = true
end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_fase'
		This.SetColumn('fase')
	Case 'b_etapa'
		This.SetColumn('etapa')
	Case 'b_entidad_financiamiento'
		This.SetColumn('entidad_financiamiento')	
End Choose
end event

type cb_convenio from commandbutton within tabpage_11
boolean visible = false
integer x = 55
integer y = 752
integer width = 489
integer height = 96
integer taborder = 190
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Convenio.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[6] = 'w_edt_deconvenio' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[6] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_deconvenio_response, lstr_arg)
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_11.dw_detalle_convenio.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF


end event

type tabpage_5 from userobject within tab_2
event create ( )
event destroy ( )
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Contrato"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
cb_contrato cb_contrato
dw_contratos dw_contratos
end type

on tabpage_5.create
this.cb_contrato=create cb_contrato
this.dw_contratos=create dw_contratos
this.Control[]={this.cb_contrato,&
this.dw_contratos}
end on

on tabpage_5.destroy
destroy(this.cb_contrato)
destroy(this.dw_contratos)
end on

type cb_contrato from commandbutton within tabpage_5
boolean visible = false
integer x = 55
integer y = 752
integer width = 471
integer height = 96
integer taborder = 190
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Contrato.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana Response de Edición
//Fecha		    					: 21-11-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		21-11-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw, ls_n_cproyecto
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[10] = 'w_edt_detcontrata' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[10] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//
//	ls_n_cproyecto = Right('0000000000'+trim(string(ll_codigo)),10)
//	If isnull(ls_n_cproyecto) then ls_n_cproyecto = ''
//
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_detcontrata_response, lstr_arg)
//	
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_5.dw_contratos.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF
//
//
/////*
////Autor		    					: Edson Gaspar Vargas
////Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
////Fecha		    					: 25-10-2017
////--------------------------------------------------------------------------------------------------------------
////Modificaciones:
////Id.	Persona 	Fecha		         Descripción
////--------------------------------------------------------------------------------------------------------------
////egasparv		25-10-2017		Versión inicial
////--------------------------------------------------------------------------------------------------------------
////*/
////Long  		ll_codigo_act
////str_argumentos  lstr_arg_act
////
////ll_codigo_act	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
////IF not isnull(ll_codigo_act) or ll_codigo_act > 0 THEN
////	lstr_arg_act.arg_string[1] =	'VCP' 						// VENTANA CONVOCADA DESDE EL PROYECTO
////	lstr_arg_act.arg_string[2] =	String(ll_codigo_act) 	//codigo del proyecto
////	lstr_arg_act.arg_string[3] =	dw_cabecera.object.nombre_corto[dw_cabecera.getrow()]
////
////	if isvalid(w_mnto_detcontrata) then 
////		messagebox("Aviso", "La ventana que está tratando de abrir ya se encuentra abierta")
////		return
////	end if
////	Openwithparm(w_mnto_detcontrata, lstr_arg_act)
////END IF
end event

type dw_contratos from datawindow within tabpage_5
event type boolean ue_grabar ( )
event type boolean ue_pregrabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 160
string title = "none"
string dataobject = "dw_mnto_detcontrata_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_grabar();String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_pi_a_nomprg, ls_usuario
String		ls_c_ncontrato
String		ls_error, ls_spbd, ls_c_dresolcont
Integer	li_pi_n_estado, li_n_codmoneda
Boolean	lb_result = false
Long		ll_fila, ll_n_cproyecto, ll_fila_dws, ll_nulo, ll_codigo
Long		ll_n_citemdetp, ll_n_codfasepr, ll_n_codprocpr, ll_maxitem
Long		ll_n_plazoejecu, ll_n_plazoadic1, ll_n_cconvenio
Double	ldo_n_avancepf	,ldo_n_avanceef, ldo_n_avancepi,	ldo_n_avanceei	
Double	ldo_n_montototal, ldo_n_costopsis, ldo_n_costoadic
Datetime	ldt_d_ffirmacont, ldt_d_finicontra, ldt_d_ffincontra, ldt_d_ffinestim, ldt_d_ffinreal
Datetime ldt_d_ffincontr2, ldt_d_fresolcont
DwItemStatus	ldwis_object
DataStore	ldws_store

setnull(ll_nulo)
This.accepttext( )

ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
			
	ll_n_citemdetp		= This.object.N_CITEMDETP[ll_fila]
	ll_n_codfasepr		= This.object.N_CODFASEPR[ll_fila]
	ll_n_codprocpr		= This.object.N_CODPROCPR[ll_fila]
	li_n_codmoneda	=This.object.n_codmoneda[ll_fila]
	ldt_d_ffirmacont	=This.object.d_ffirmacont[ll_fila]
	ll_n_plazoejecu		=This.object.n_plazoejecu[ll_fila]
	ldt_d_finicontra		=This.object.d_finicontra[ll_fila]
	ldt_d_ffincontra		=This.object.d_ffincontra[ll_fila]
	ls_c_ncontrato		=trim(This.object.c_ncontrato[ll_fila])
	ldo_n_montototal	=This.object.n_montototal[ll_fila]
	ldt_d_ffinestim		=This.object.d_ffinestim[ll_fila]
	ldt_d_ffinreal		=This.object.d_ffinreal[ll_fila]
	ldo_n_costopsis	=This.object.costo_segun_informe_servicio[ll_fila]	
	ll_n_plazoadic1		=This.object.n_plazoadic1[ll_fila]
	ldt_d_ffincontr2	=This.object.d_ffincontr2[ll_fila]
	ldo_n_costoadic	=This.object.n_costoadic[ll_fila]
	ls_c_dresolcont		=trim(This.object.c_dresolcont[ll_fila])
	ldt_d_fresolcont	=This.object.d_fresolcont[ll_fila]
	ldo_n_avancepf		= GetItemDecimal( ll_fila, 'n_avancepf')	
	ldo_n_avanceef		= GetItemDecimal( ll_fila, 'n_avanceef')	
	ldo_n_avancepi		= GetItemDecimal( ll_fila, 'n_avancepi')	
	ldo_n_avanceei		= GetItemDecimal( ll_fila, 'n_avanceei')	
	li_pi_n_estado 		=This.GetItemNumber(ll_fila,'n_estado')
	ll_n_cconvenio		=This.GetItemNumber(ll_fila,'n_cconvenio')
//	n_plazoejecu	
	if isnull(li_n_codmoneda)  	then li_n_codmoneda		= 0
	if isnull(ll_n_plazoejecu) 		then ll_n_plazoejecu		= 0
	if isnull(ldo_n_montototal) 	then ldo_n_montototal	= 0	
	if isnull(ldo_n_costopsis) 		then ldo_n_costopsis		= 0	
	if isnull(ll_n_plazoadic1) 		then ll_n_plazoadic1		= 0
	if isnull(ldo_n_costoadic) 		then ldo_n_costoadic		= 0
	if isnull(ldo_n_avancepf) 		then ldo_n_avancepf = 0
	if isnull(ldo_n_avanceef) 		then ldo_n_avanceef = 0
	if isnull(ldo_n_avancepi) 		then ldo_n_avancepi = 0
	if isnull(ldo_n_avanceei) 		then ldo_n_avanceei = 0	
//	if isnull(ll_n_cconvenio) 		then ll_n_cconvenio = 0	
	if isnull(ls_c_dresolcont) 		then ls_c_dresolcont		= ' '	
	if isnull(ls_c_ncontrato) 		then ls_c_ncontrato		= ' '
	
	ll_codigo = ll_n_citemdetp
	
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETCONTRATA_PROYECTO"	
		SQLCA.PKG_USP_INS_DETCONTRATA_PROYECTO( ls_usuario, ls_pi_a_nomprg,  ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, li_n_codmoneda, ldt_d_ffirmacont, ll_n_plazoejecu, ldt_d_finicontra, ldt_d_ffincontra, ls_c_ncontrato, ldo_n_montototal, ldt_d_ffinestim, ldt_d_ffinreal, ldo_n_costopsis, ll_n_plazoadic1, ldt_d_ffincontr2, ldo_n_costoadic, ls_c_dresolcont, ldt_d_fresolcont, ldo_n_avancepf,ldo_n_avanceef,ldo_n_avancepi,ldo_n_avanceei, ll_n_cconvenio, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno ) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		ELSE
			
			SELECT MAX(N_CITEMDETP) INTO :ll_maxitem FROM GPO_DCONTRATACIO
			WHERE N_CPROYECTO = :ll_n_cproyecto;
			
			UPDATE GPO_DCONTRATACIO
			SET N_MONTOTOTAL = NVL((N_VALORADJUD + N_COSTOADIC) - N_DEDUCTIVOV,0)
			WHERE N_CPROYECTO = :ll_n_cproyecto AND
			N_CITEMDETP = :ll_maxitem;
			
			COMMIT;
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETCONTRATA_PROYECTO"
		SQLCA.PKG_USP_UPD_DETCONTRATA_PROYECTO( ls_usuario, ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_codigo, ll_n_codfasepr, ll_n_codprocpr, li_n_codmoneda, ldt_d_ffirmacont, ll_n_plazoejecu, ldt_d_finicontra, ldt_d_ffincontra, ls_c_ncontrato, ldo_n_montototal, ldt_d_ffinestim, ldt_d_ffinreal, ldo_n_costopsis, ll_n_plazoadic1, ldt_d_ffincontr2, ldo_n_costoadic, ls_c_dresolcont, ldt_d_fresolcont, ldo_n_avancepf,ldo_n_avanceef,ldo_n_avancepi,ldo_n_avanceei, ll_n_cconvenio, ls_po_valor_retorno, ls_po_msg_retorno ) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		ELSE
			UPDATE GPO_DCONTRATACIO
			SET N_MONTOTOTAL = NVL((N_VALORADJUD + N_COSTOADIC) - N_DEDUCTIVOV,0)
			WHERE N_CPROYECTO = :ll_n_cproyecto AND
			N_CITEMDETP = :ll_n_citemdetp;
			
			COMMIT;
		END IF
	END IF
		
NEXT
	
// Actualizamos los registros eliminados
ldws_store	= Create DataStore
ldws_store.DataObject = This.DataOBject
ldws_store.SetTransObject(SQLCA)

This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
ldws_store.accepttext( )
for ll_fila_dws = 1 to ldws_store.RowCount()
	ll_n_citemdetp		= ldws_store.object.N_CITEMDETP[ll_fila_dws]
	
	ls_spbd = "USP_DEL_DETACTIV_PROYECTO"
	SQLCA.PKG_USP_DEL_DETCONTRATA_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
	if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
	if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
	
	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
		ROLLBACK USING SQLCA;
		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
		Destroy ldws_store
		Return FALSE
	END IF
next
Destroy ldws_store

RETURN TRUE

end event

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_codigo
Datetime	ld_codigo
String		ls_dato
DwItemStatus	ldwis_object

This.accepttext( )

FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN
		// Fase
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codfasepr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Fase en el detalle de Contrato.")
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Etapa
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codprocpr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Etapa en el detalle de Contrato.")
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetFocus()
			RETURN FALSE
		end if		
		// Fecha de contrato MCZ 07.05.19
//		ld_codigo	= This.GetItemDateTime(ll_fila, 'd_ffirmacont')
//		if isnull(ld_codigo) then
//			messagebox(dw_datos.title, "Debe de seleccionar la Fecha de contrato en el detalle de Contrato.")
//			Tab_2.SelectTab(8)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('d_ffirmacont')
//			SetFocus()
//			RETURN FALSE
//		end if	
		
		// Fecha de Inicio (Contractual) MCZ 07.05.19
//		ld_codigo	= This.GetItemDateTime(ll_fila, 'd_finicontra')
//		if isnull(ld_codigo) then
//			messagebox(dw_datos.title, "Debe de seleccionar la Fecha de Inicio Contractual en el detalle de Contrato.")
//			Tab_2.SelectTab(8)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('d_finicontra')
//			SetFocus()
//			RETURN FALSE
//		end if	
		// Fecha de Término (Contractual) MCZ 07.05.19
//		ld_codigo	= This.GetItemDateTime(ll_fila, 'd_ffincontra')
//		if isnull(ld_codigo) then
//			messagebox(dw_datos.title, "Debe de seleccionar la Fecha de Fin Contractual en el detalle de Contrato.")
//			Tab_2.SelectTab(8)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('d_ffincontra')
//			SetFocus()
//			RETURN FALSE
//		end if	
		// Fecha Fin Estimada MCZ 07.05.19
//		ld_codigo	= This.GetItemDateTime(ll_fila, 'd_ffinestim')
//		if isnull(ld_codigo) then
//			messagebox(dw_datos.title, "Debe de seleccionar la Fecha fin estimada en el detalle de Contrato.")
//			Tab_2.SelectTab(8)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('d_ffinestim')
//			SetFocus()
//			RETURN FALSE
//		end if	
		// Fecha Fin Real MCZ 07.05.19
//		ld_codigo	= This.GetItemDateTime(ll_fila, 'd_ffinreal')
//		if isnull(ld_codigo) then
//			messagebox(dw_datos.title, "Debe de seleccionar la Fecha fin real en el detalle de Contrato.")
//			Tab_2.SelectTab(8)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('d_ffinreal')
//			SetFocus()
//			RETURN FALSE
//		end if	
		// Fecha Fin Contractual (Ampliación) MCZ 07.05.19
//		ld_codigo	= This.GetItemDateTime(ll_fila, 'd_ffincontr2')
//		if isnull(ld_codigo) then
//			messagebox(dw_datos.title, "Debe de seleccionar la Fecha Fin Contractual (Ampliación) en el detalle de Contrato.")
//			Tab_2.SelectTab(8)
//			This.selectrow( 0, false)
//			This.selectrow( ll_fila, true)	
//			SetColumn('d_ffincontr2')
//			SetFocus()
//			RETURN FALSE
//		end if	
		
		//  % de Avance Físico (Programado) 
		if object.n_avancepf[ll_fila] > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Físico (Programado) no puede ser mayor al 100%." )
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn('n_avancepf')	
			SetFocus()
			RETURN FALSE
		end if
		//  % de Avance Físico (Ejecutado)
		if object.n_avanceef[ll_fila] > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Físico (Ejecutado) no puede ser mayor al 100%." )
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn('n_avanceef')									
			SetFocus()
			RETURN FALSE
		end if
		// % de Avance Financiero (Programado)
		if object.n_avancepi[ll_fila] > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Financiero (Programado) no puede ser mayor al 100%." )
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)
			SetColumn('n_avancepi')									
			SetFocus()
			RETURN FALSE
		end if
		// % de Avance Financiero (Ejecutado)
		if object.n_avanceei[ll_fila] > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Financiero (Ejecutado) no puede ser mayor al 100%." )
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)
			SetColumn('n_avanceei')									
			SetFocus()
			RETURN FALSE
		end if
		// Monto Contrato
		if object.n_montototal[ll_fila] < 0 then			
			Messagebox(dw_datos.title, "El Monto Contrato en el detalle de contrato no puede ser negativo." )
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn("n_montototal")
			SetFocus()
			RETURN FALSE
		end if
		// Plazo Adicional Ejecución
		if object.n_plazoadic1[ll_fila] < 0 then			
			Messagebox(dw_datos.title, "El Plazo Adicional Ejecución en el detalle de contrato no puede ser negativo." )
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)	
			SetColumn("n_plazoadic1")
			SetFocus()
			RETURN FALSE
		end if
		// Presupuesto Adicional (Inc. IGV)
		if object.n_costoadic[ll_fila] < 0 then			
			Messagebox(dw_datos.title, "El Presupuesto Adicional (Inc. IGV) en el detalle de contrato no puede ser negativo." )
			Tab_2.SelectTab(8)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)
			SetColumn("n_costoadic")
			SetFocus()
			RETURN FALSE
		end if		
	END IF
NEXT

RETURN TRUE
end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if
end event

event doubleclicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana Response de edición
//Fecha		    					: 21-11-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		21-11-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo, ll_pi_n_citemdetp
//String		ls_actualizar_dw, ls_fila, ls_n_cproyecto
//str_argumentos  lstr_arg
//
//if This.RowCount() <= 0 then Return
//if row >0 and row <= RowCount() then
//	ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//	IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//		if UpperBound(gs_window[] ) > 0 then
//			if gs_window[10] = 'w_edt_detcontrata' then
//				Messagebox("Aviso", "La ventana: '"+ gs_window_title[10] + "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//		end if
//
//		ll_pi_n_citemdetp 	= This.GetItemNumber(Row,'n_citemdetp')
//
//		lstr_arg.arg_string[1] =String(ll_codigo) //codigo del proyecto
//		lstr_arg.arg_string[2] =String(ll_pi_n_citemdetp) //numero de item
//		lstr_arg.arg_string[3] ='M' //tipo
//		lstr_arg.arg_string[4] ='M' //si esta anulado o borrado
//		lstr_arg.arg_string[5] =string(0) //numero de fila
//		lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] //nombre del proyecto
//		lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) //codigo de clase
//		lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//		Openwithparm(w_edt_detcontrata_response, lstr_arg)
//		
//		ls_actualizar_dw	= Message.stringparm
//		if ls_actualizar_dw = 'SI' then
//			this.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//		end if
//	END IF
//end if
end event

event buttonclicked;str_argumentos  lstr_arg
Long		ll_n_codclasepr, ll_codigo, ll_nulo

This.AcceptText()
This.ScrollToRow(row)
ll_n_codclasepr	= dw_datos.Object.n_codclasepr[dw_datos.GetRow()]	// Tipo de Inversión
setnull(ll_nulo)
Choose Case dwo.Name
	Case 'b_insert' 		
		ib_insert = true
		This.object.n_estado[rowcount()] = 1
		object.n_avancepf[rowcount()] = 0
		object.n_avanceef[rowcount()] = 0
		object.n_avancepi[rowcount()] = 0
		object.n_avanceei[rowcount()] = 0
		This.ScrollToRow(rowcount())
		This.selectrow( 0, false)
		This.selectrow( rowcount(), true)
		This.SetFocus()
		
		if isnull(dw_datos.Object.n_codprocpr[dw_datos.getrow()]) or dw_datos.Object.n_codprocpr[dw_datos.getrow()]=0 then
			this.deleterow( rowcount())
			Messagebox(dw_datos.Title,"No ha seleccionado la Etapa del proyecto", Exclamation!)
			return
		end if	
		This.Object.n_codfasepr[RowCount()] 	= dw_datos.Object.n_codfasepr[dw_datos.getrow()]
    	    	This.Object.fase[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codfasepr)',"+string(dw_datos.getrow())+")") //descripción de la fase
		This.Object.n_codprocpr[RowCount()] 	= dw_datos.Object.n_codprocpr[dw_datos.getrow()]
    	    	This.Object.etapa[RowCount()]				= dw_datos.describe( "Evaluate('LookUpDisplay(n_codprocpr)',"+string(dw_datos.getrow())+")") //descripción de la etapa				  
				  
	Case 'b_delete' 
		ib_insert = true
		This.DeleteRow(This.GetRow())
		
	Case 'b_fase'		
		if isnull(ll_n_codclasepr) or ll_n_codclasepr = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado el Tipo de inversión", Exclamation!)
			dw_datos.SetColumn('n_codclasepr')
			dw_datos.SetFocus()	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Fase"
		lstr_arg.arg_string[2] = "dw_bqd_fase_x_tipoinversion"
		lstr_arg.arg_string[3] = "n_codfasepr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 1	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if Isnull(This.Object.n_codfasepr[This.GetRow()]) or (This.Object.n_codfasepr[This.GetRow()]  <> long(lstr_arg.arg_string[1])) then
			This.Object.n_codprocpr[This.GetRow()] 	= ll_nulo
    	    		This.Object.etapa[This.GetRow()]	= ""  
					  
			This.Object.n_codfasepr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.fase[This.GetRow()]	= lstr_arg.arg_string[2] 
		end if    	    
         dw_datos.SetFocus()
			
	Case 'b_etapa'
		ll_codigo	= This.Object.n_codfasepr[This.GetRow()] // Fase del detalle de la actividad
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title,"No ha seleccionado la Fase en el registro seleccionado", Exclamation!)	
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Etapa"
		lstr_arg.arg_string[2] = "dw_bqd_etapa_x_tipoinver_fase"
		lstr_arg.arg_string[3] = "n_codprocpr"
		lstr_arg.arg_string[4] = "vdescripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 2	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2]	= ll_n_codclasepr	
		lstr_arg.arg_long[3]	= ll_codigo	// Fase del detalle de la actividad
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if Isnull(This.Object.n_codprocpr[This.GetRow()]) or (This.Object.n_codprocpr[This.GetRow()] <> long(lstr_arg.arg_string[1])) then 			
			This.Object.n_codprocpr[This.GetRow()] 	= long(lstr_arg.arg_string[1])
    	   		This.Object.etapa[This.GetRow()]	= lstr_arg.arg_string[2] 		  					  
		end if		    	     
         dw_datos.SetFocus()			
End Choose
This.AcceptText()
end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_fase'
		This.SetColumn('fase')
	Case 'b_etapa'
		This.SetColumn('etapa')
End Choose
end event

event editchanged;//Date	ld_ini_proy, ld_fin_proy
//Date  ld_ini_con, ld_fin_con, ld_ini_esti, ld_fin_esti
//Date	ld_ini_con_old, ld_fin_con_old, ld_ini_esti_old, ld_fin_esti_old, ld_contrato_old
//Long	ll_plazo_jecucion
//
//ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
//ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')
//
//ld_contrato_old	= Date(GetItemDateTime(GetRow(), 'd_ffirmacont', Primary!, TRUE ))
//ld_ini_con_old 	= Date(GetItemDateTime(GetRow(), 'd_finicontra', Primary!, TRUE ))
//ld_fin_con_old 	= Date(GetItemDateTime(GetRow(), 'd_ffincontra', Primary!, TRUE ))
//ld_ini_esti_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinestim', Primary!, TRUE ))
//ld_fin_esti_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinreal', Primary!, TRUE ))
//AcceptText()
//ld_ini_con		= Date(Object.d_finicontra[row])
//ld_fin_con		= Date(Object.d_ffincontra[row])
//ld_ini_esti		= Date(Object.d_ffinestim[row])
//ld_fin_esti		= Date(Object.d_ffinreal[row])
//ib_insert = true
//Choose Case dwo.Name			
//	Case 'n_avancepf'
//		object.n_avancepf[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Avance Físico (Programado) no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_avancepf', GetItemDecimal(GetRow(), 'n_avancepf', primary!, TRUE ))	
//			SetColumn('n_avancepf')									
//			return
//		end if
//	Case 'n_avanceef'
//		object.n_avanceef[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Avance Físico (Ejecutado) no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_avanceef', GetItemDecimal(GetRow(), 'n_avanceef', primary!, TRUE ))	
//			SetColumn('n_avanceef')									
//			return
//		end if
//	Case 'n_avancepi'
//		object.n_avancepi[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Avance Financiero (Programado) no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_avancepi', GetItemDecimal(GetRow(), 'n_avancepi', primary!, TRUE ))	
//			SetColumn('n_avancepi')									
//			return
//		end if
//	Case 'n_avanceei'
//		object.n_avanceei[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Avance Financiero (Ejecutado) no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_avanceei', GetItemDecimal(GetRow(), 'n_avanceei', primary!, TRUE ))	
//			SetColumn('n_avanceei')									
//			return
//		end if

//	// FECHA CONTRATO
//	Case 'd_ffirmacont'
//		if date(data) < ld_ini_proy then
//			Messagebox(dw_datos.title, "La Fecha de Contrato no puede ser menor a la Fecha Inicio del Proyecto." )
//			This.SetItem( row, 'd_ffirmacont', ld_contrato_old)
//			SetColumn('d_ffirmacont')
//			return
//		elseif date(data) > ld_fin_proy then
//			Messagebox(dw_datos.title, "La Fecha de Contrato no puede ser mayor a la Fecha Fin del Proyecto." )
//			This.SetItem( row, 'd_ffirmacont', ld_contrato_old)
//			SetColumn('d_ffirmacont')
//			return
//		end if
		
//// FECHA CONTRACTUAL
//	Case 'd_finicontra'
//		if date(data) > ld_fin_con then
//			Messagebox(dw_datos.title, "La Fecha Inicio Contractual no puede ser mayor a la Fecha Término (Contractual)." )
//			This.SetItem( row, 'd_finicontra', ld_ini_con_old)
//			SetColumn('d_finicontra')
//			return
//		elseif date(data) < ld_ini_proy then
//			Messagebox(dw_datos.title, "La Fecha Inicio Contractual no puede ser menor a la Fecha Inicio del Proyecto." )
//			This.SetItem( row, 'd_finicontra', ld_ini_con_old)
//			SetColumn('d_finicontra')
//			return
//		elseif date(data) > ld_fin_proy then
//			Messagebox(dw_datos.title, "La Fecha Inicio Contractual no puede ser mayor a la Fecha Fin del Proyecto." )
//			This.SetItem( row, 'd_finicontra', ld_ini_con_old)
//			SetColumn('d_finicontra')
//			return
//		end if
//		ll_plazo_jecucion = DaysAfter( ld_ini_con, ld_fin_con)
//		Object.n_plazoejecu[row] = ll_plazo_jecucion
//		
//	Case 'd_ffincontra'
//		if date(data) < ld_ini_con then
//			Messagebox(dw_datos.title, "La Fecha Término Contractual no puede ser menor a la Fecha Inicio Estimada." )
//			This.SetItem( row, 'd_ffincontra', ld_fin_con_old)
//			SetColumn('d_ffincontra')
//			return
//		elseif date(data) < ld_ini_proy then
//			Messagebox(dw_datos.title, "La Fecha Término Contractual no puede ser menor a la Fecha Inicio del Proyecto." )
//			This.SetItem( row, 'd_ffincontra', ld_fin_con_old)
//			SetColumn('d_ffincontra')
//			return
//		elseif date(data) > ld_fin_proy then
//			Messagebox(dw_datos.title, "La Fecha Término Contractual no puede ser mayor a la Fecha Fin del Proyecto." )
//			This.SetItem( row, 'd_ffincontra', ld_fin_con_old)
//			SetColumn('d_ffincontra')
//			return
//		end if
//		ll_plazo_jecucion = DaysAfter( ld_ini_con, ld_fin_con)
//		Object.n_plazoejecu[row] = ll_plazo_jecucion

//// FECHA ESTIMADA / REAL
//	Case 'd_ffinestim'
//		if date(data) > ld_fin_esti then
//			Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser mayor a la Fecha Fin Real." )
//			This.SetItem( row, 'd_ffinestim', ld_ini_esti_old)
//			SetColumn('d_ffinestim')
//			return
//		elseif date(data) < ld_ini_proy then
//			Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
//			This.SetItem( row, 'd_ffinestim', ld_ini_esti_old)
//			SetColumn('d_ffinestim')
//			return
//		elseif date(data) > ld_fin_proy then
//			Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
//			This.SetItem( row, 'd_ffinestim', ld_ini_esti_old)
//			SetColumn('d_ffinestim')
//			return
//		end if
//		
//	Case 'd_ffinreal'
//		if date(data) < ld_ini_esti then
//			Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Fin Estimada." )
//			This.SetItem( row, 'd_ffinreal', ld_fin_esti_old)
//			SetColumn('d_ffinreal')
//			return
//		elseif date(data) < ld_ini_proy then
//			Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio del Proyecto." )
//			This.SetItem( row, 'd_ffinreal', ld_fin_esti_old)
//			SetColumn('d_ffinreal')
//			return
//		elseif date(data) > ld_fin_proy then
//			Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser mayor a la Fecha Fin del Proyecto." )
//			This.SetItem( row, 'd_ffinreal', ld_fin_esti_old)
//			SetColumn('d_ffinreal')
//			return
//		end if
//End Choose

end event

event retrieveend;this.Modify('costo_segun_informe_servicio.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffirmacont.Color=' + string(RGB(250,100,100)))
this.Modify('n_codmoneda.Color=' + string(RGB(250,100,100)))
this.Modify('n_montototal.Color=' + string(RGB(250,100,100)))
this.Modify('d_finicontra.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffincontra.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffinestim.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffinreal.Color=' + string(RGB(250,100,100)))
this.Modify('c_ncontrato.Color=' + string(RGB(250,100,100)))
this.Modify('n_plazoadic1.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffincontr2.Color=' + string(RGB(250,100,100)))
this.Modify('n_costoadic.Color=' + string(RGB(250,100,100)))
this.Modify('c_dresolcont.Color=' + string(RGB(250,100,100)))
this.Modify('d_fresolcont.Color=' + string(RGB(250,100,100)))
this.Modify('n_avancepf.Color=' + string(RGB(250,100,100)))
this.Modify('n_avanceef.Color=' + string(RGB(250,100,100)))
this.Modify('n_avancepi.Color=' + string(RGB(250,100,100)))
this.Modify('n_avanceei.Color=' + string(RGB(250,100,100)))

this.Modify('costo_segun_informe_servicio.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffirmacont.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_codmoneda.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_montototal.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_finicontra.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffincontra.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffinestim.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffinreal.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_ncontrato.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_plazoadic1.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffincontr2.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_costoadic.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_dresolcont.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_fresolcont.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_avancepf.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_avanceef.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_avancepi.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('n_avanceei.BackGround.Color=' + string(RGB(209,242,235)))
This.ResetUpdate()

DataWindowChild ldwc_convenio

This.getchild('n_cconvenio', ldwc_convenio)
ldwc_convenio.Retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )


end event

event itemchanged;Date	ld_ini_proy, ld_fin_proy
Date  ld_ini_con, ld_fin_con, ld_ini_esti, ld_fin_esti
Date	ld_ini_con_old, ld_fin_con_old, ld_ini_esti_old, ld_fin_esti_old, ld_contrato_old
Long	ll_plazo_jecucion

ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')

ld_contrato_old	= Date(GetItemDateTime(GetRow(), 'd_ffirmacont', Primary!, TRUE ))
ld_ini_con_old 	= Date(GetItemDateTime(GetRow(), 'd_finicontra', Primary!, TRUE ))
ld_fin_con_old 	= Date(GetItemDateTime(GetRow(), 'd_ffincontra', Primary!, TRUE ))
ld_ini_esti_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinestim', Primary!, TRUE ))
ld_fin_esti_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinreal', Primary!, TRUE ))
AcceptText()
ld_ini_con		= Date(Object.d_finicontra[row])
ld_fin_con		= Date(Object.d_ffincontra[row])
ld_ini_esti		= Date(Object.d_ffinestim[row])
ld_fin_esti		= Date(Object.d_ffinreal[row])
ib_insert = true
Choose Case dwo.Name			
	Case 'n_avancepf'
		object.n_avancepf[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Físico (Programado) no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avancepf', GetItemDecimal(GetRow(), 'n_avancepf', primary!, TRUE ))	
			SetColumn('n_avancepf')									
			return
		end if
	Case 'n_avanceef'
		object.n_avanceef[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Físico (Ejecutado) no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avanceef', GetItemDecimal(GetRow(), 'n_avanceef', primary!, TRUE ))	
			SetColumn('n_avanceef')									
			return
		end if
	Case 'n_avancepi'
		object.n_avancepi[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Financiero (Programado) no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avancepi', GetItemDecimal(GetRow(), 'n_avancepi', primary!, TRUE ))	
			SetColumn('n_avancepi')									
			return
		end if
	Case 'n_avanceei'
		object.n_avanceei[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Financiero (Ejecutado) no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avanceei', GetItemDecimal(GetRow(), 'n_avanceei', primary!, TRUE ))	
			SetColumn('n_avanceei')									
			return
		end if

	// FECHA CONTRATO
	Case 'd_ffirmacont'
		if date(data) < ld_ini_proy then
			Messagebox(dw_datos.title, "La Fecha de Contrato no puede ser menor a la Fecha Inicio del Proyecto." )
	//		This.SetItem( row, 'd_ffirmacont', ld_contrato_old)
			SetColumn('d_ffirmacont')
			return
		elseif date(data) > ld_fin_proy then
			Messagebox(dw_datos.title, "La Fecha de Contrato no puede ser mayor a la Fecha Fin del Proyecto." )
		//	This.SetItem( row, 'd_ffirmacont', ld_contrato_old)
			SetColumn('d_ffirmacont')
			return
		end if
		
// FECHA CONTRACTUAL
	Case 'd_finicontra'
		if date(data) > ld_fin_con then
			Messagebox(dw_datos.title, "La Fecha Inicio Contractual no puede ser mayor a la Fecha Término (Contractual)." )
		//	This.SetItem( row, 'd_finicontra', ld_ini_con_old)
			SetColumn('d_finicontra')
			return
		elseif date(data) < ld_ini_proy then
			Messagebox(dw_datos.title, "La Fecha Inicio Contractual no puede ser menor a la Fecha Inicio del Proyecto." )
	//		This.SetItem( row, 'd_finicontra', ld_ini_con_old)
			SetColumn('d_finicontra')
			return
		elseif date(data) > ld_fin_proy then
			Messagebox(dw_datos.title, "La Fecha Inicio Contractual no puede ser mayor a la Fecha Fin del Proyecto." )
		//	This.SetItem( row, 'd_finicontra', ld_ini_con_old)
			SetColumn('d_finicontra')
			return
		end if
		ll_plazo_jecucion = DaysAfter( ld_ini_con, ld_fin_con)
		Object.n_plazoejecu[row] = ll_plazo_jecucion
		
	Case 'd_ffincontra'
		if date(data) < ld_ini_con then
			Messagebox(dw_datos.title, "La Fecha Término Contractual no puede ser menor a la Fecha Inicio Estimada." )
	//		This.SetItem( row, 'd_ffincontra', ld_fin_con_old)
			SetColumn('d_ffincontra')
			return
		elseif date(data) < ld_ini_proy then
			Messagebox(dw_datos.title, "La Fecha Término Contractual no puede ser menor a la Fecha Inicio del Proyecto." )
		//	This.SetItem( row, 'd_ffincontra', ld_fin_con_old)
			SetColumn('d_ffincontra')
			return
		elseif date(data) > ld_fin_proy then
			Messagebox(dw_datos.title, "La Fecha Término Contractual no puede ser mayor a la Fecha Fin del Proyecto." )
	//		This.SetItem( row, 'd_ffincontra', ld_fin_con_old)
			SetColumn('d_ffincontra')
			return
		end if
		ll_plazo_jecucion = DaysAfter( ld_ini_con, ld_fin_con)
		Object.n_plazoejecu[row] = ll_plazo_jecucion

// FECHA ESTIMADA / REAL
	Case 'd_ffinestim'
		if date(data) > ld_fin_esti then
			Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser mayor a la Fecha Fin Real." )
	//		This.SetItem( row, 'd_ffinestim', ld_ini_esti_old)
			SetColumn('d_ffinestim')
			return
		elseif date(data) < ld_ini_proy then
			Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser menor a la Fecha Inicio del Proyecto." )
		//	This.SetItem( row, 'd_ffinestim', ld_ini_esti_old)
			SetColumn('d_ffinestim')
			return
		elseif date(data) > ld_fin_proy then
			Messagebox(dw_datos.title, "La Fecha Fin Estimada no puede ser mayor a la Fecha Fin del Proyecto." )
	//		This.SetItem( row, 'd_ffinestim', ld_ini_esti_old)
			SetColumn('d_ffinestim')
			return
		end if
		
	Case 'd_ffinreal'
		if date(data) < ld_ini_esti then
			Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Fin Estimada." )
		//	This.SetItem( row, 'd_ffinreal', ld_fin_esti_old)
			SetColumn('d_ffinreal')
			return
		elseif date(data) < ld_ini_proy then
			Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser menor a la Fecha Inicio del Proyecto." )
	//		This.SetItem( row, 'd_ffinreal', ld_fin_esti_old)
			SetColumn('d_ffinreal')
			return
		elseif date(data) > ld_fin_proy then
			Messagebox(dw_datos.title, "La Fecha Fin Real no puede ser mayor a la Fecha Fin del Proyecto." )
	//		This.SetItem( row, 'd_ffinreal', ld_fin_esti_old)
			SetColumn('d_ffinreal')
			return
		end if
End Choose

end event

event losefocus;This.accepttext( )
end event

type tabpage_13 from userobject within tab_2
boolean visible = false
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Estados"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
cb_detalle_estado cb_detalle_estado
dw_detalle_estado dw_detalle_estado
end type

on tabpage_13.create
this.cb_detalle_estado=create cb_detalle_estado
this.dw_detalle_estado=create dw_detalle_estado
this.Control[]={this.cb_detalle_estado,&
this.dw_detalle_estado}
end on

on tabpage_13.destroy
destroy(this.cb_detalle_estado)
destroy(this.dw_detalle_estado)
end on

type cb_detalle_estado from commandbutton within tabpage_13
integer x = 55
integer y = 752
integer width = 530
integer height = 96
integer taborder = 200
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Det. Estado.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw, ls_n_cproyecto
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[8] = 'w_edt_detestado' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[8] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//
//	ls_n_cproyecto = Right('0000000000'+trim(string(ll_codigo)),10)
//	If isnull(ls_n_cproyecto) then ls_n_cproyecto = ''
//
//	Openwithparm(w_edt_detestado_response, 'A'+'M'+ls_n_cproyecto)
//	
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_13.dw_detalle_estado.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF
//



end event

type dw_detalle_estado from datawindow within tabpage_13
integer x = 55
integer y = 56
integer width = 4169
integer height = 768
integer taborder = 80
string title = "none"
string dataobject = "dw_mto_detestado"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if
end event

event doubleclicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de edición
//Fecha		    					: 21-11-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		21-11-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo, ll_pi_n_citemdetp
//Integer	li_estado, li_estadopry
//String		ls_actualizar_dw, ls_fila, ls_n_cproyecto, ls_n_citemdetp, ls_estadopry, ls_cadena
//
//if This.RowCount() <= 0 then Return
//if row >0 and row <= RowCount() then
//	ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//	IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//		if UpperBound(gs_window[] ) > 0 then
//			if gs_window[8] = 'w_edt_detestado' then
//				Messagebox("Aviso", "La ventana: '"+ gs_window_title[8] + "' que está tratando de abrir ya se encuentra abierta")
//				Return
//			end if
//		end if
//		ls_fila 				= Right('000000'+trim(string(Row)),6)
//		ls_n_cproyecto 		= Right('0000000000'+trim(string(ll_codigo)),10)
//		ll_pi_n_citemdetp 	= This.GetItemNumber(Row,'n_citemdetp')
//		ls_n_citemdetp 	= Right('00000000'+trim(string(ll_pi_n_citemdetp)),8)
//		li_estadopry 		= This.GetItemNumber(Row,'n_cestadopry')
//		ls_estadopry 		= Right('0'+trim(string(li_estadopry)),1)		
//		li_estado 			= This.GetItemNumber(Row,'n_estado')
//
//		IF li_estado <> 1 then
//			ls_cadena = 'MC'+ls_fila+ls_n_cproyecto+ls_n_citemdetp
//		else
//			ls_cadena = 'M'+'M'+ls_fila+ls_n_cproyecto+ls_n_citemdetp+ls_estadopry
//		end if
//		Openwithparm(w_edt_detestado_response, ls_cadena)
//		
//		ls_actualizar_dw	= Message.stringparm
//		if ls_actualizar_dw = 'SI' then
//			this.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//		end if
//	END IF
//end if
//
end event

event retrieveend;This.ResetUpdate()
end event

type tabpage_14 from userobject within tab_2
boolean visible = false
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Documentos Adj."
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
cb_documentos cb_documentos
dw_documentos_adj dw_documentos_adj
end type

on tabpage_14.create
this.cb_documentos=create cb_documentos
this.dw_documentos_adj=create dw_documentos_adj
this.Control[]={this.cb_documentos,&
this.dw_documentos_adj}
end on

on tabpage_14.destroy
destroy(this.cb_documentos)
destroy(this.dw_documentos_adj)
end on

type cb_documentos from commandbutton within tabpage_14
integer x = 55
integer y = 752
integer width = 549
integer height = 96
integer taborder = 200
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Editar Documentos.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 25-10-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		25-10-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo_act
//str_argumentos  lstr_arg_act
//
//ll_codigo_act	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo_act) or ll_codigo_act > 0 THEN
//	lstr_arg_act.arg_string[1] =	'VCP' 						// VENTANA CONVOCADA DESDE EL PROYECTO
//	lstr_arg_act.arg_string[2] =	String(ll_codigo_act) 	//codigo del proyecto
//	lstr_arg_act.arg_string[3] =	dw_cabecera.object.nombre_corto[dw_cabecera.getrow()]
//	lstr_arg_act.arg_string[4] =	String(dw_datos.object.n_codclasepr[dw_datos.getrow()])
//
//	if isvalid(w_mnto_dctrldocs) then 
//		messagebox("Aviso", "La ventana que está tratando de abrir ya se encuentra abierta")
//		return
//	end if
//	Openwithparm(w_mnto_dctrldocs, lstr_arg_act)
//END IF
end event

type dw_documentos_adj from datawindow within tabpage_14
integer x = 55
integer y = 56
integer width = 3474
integer height = 768
integer taborder = 20
string title = "none"
string dataobject = "dw_mto_dctrldocs"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event retrieveend;This.ResetUpdate()
end event

type tabpage_15 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. Situación"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
cb_situacion cb_situacion
dw_detalle_situacion dw_detalle_situacion
end type

on tabpage_15.create
this.cb_situacion=create cb_situacion
this.dw_detalle_situacion=create dw_detalle_situacion
this.Control[]={this.cb_situacion,&
this.dw_detalle_situacion}
end on

on tabpage_15.destroy
destroy(this.cb_situacion)
destroy(this.dw_detalle_situacion)
end on

type cb_situacion from commandbutton within tabpage_15
boolean visible = false
integer x = 55
integer y = 752
integer width = 480
integer height = 96
integer taborder = 200
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Añadir Situación.."
end type

event clicked;///*
//Autor		    					: Edson Gaspar Vargas
//Descripción / Objetivo 	: Evento para invocar la ventana de mantenimiento
//Fecha		    					: 21-11-2017
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 	Fecha		         Descripción
//--------------------------------------------------------------------------------------------------------------
//egasparv		21-11-2017		Versión inicial
//--------------------------------------------------------------------------------------------------------------
//*/
//Long  		ll_codigo
//String		ls_actualizar_dw, ls_n_cproyecto
//str_argumentos  lstr_arg
//
//ll_codigo	= dw_cabecera.object.n_cproyecto[dw_cabecera.getrow()]
//IF not isnull(ll_codigo) or ll_codigo > 0 THEN
//	if UpperBound(gs_window[] ) > 0 then
//		if gs_window[9] = 'w_edt_detsituacion' then
//			Messagebox("Aviso", "La ventana: '"+ gs_window_title[9] +  "' que está tratando de abrir ya se encuentra abierta")
//			Return
//		end if
//	end if
//
//	ls_n_cproyecto = Right('0000000000'+trim(string(ll_codigo)),10)
//	If isnull(ls_n_cproyecto) then ls_n_cproyecto = ''
//
//	lstr_arg.arg_string[1] =string(ll_codigo) 	//codigo del proyecto
//	lstr_arg.arg_string[2] =String(0) 			//numero de item
//	lstr_arg.arg_string[3] ='A' 					//tipo
//	lstr_arg.arg_string[4] ='A' 					//si esta anulado o borrado
//	lstr_arg.arg_string[5] =string(0) 			//numero de fila
//	lstr_arg.arg_string[6] =dw_cabecera.object.nombre_corto[dw_cabecera.getrow()] 	//descripcion del proyecto
//	lstr_arg.arg_string[7] =String(dw_datos.object.n_codclasepr[dw_datos.getrow()]) 		//codigo de clase
//	lstr_arg.arg_string[8] =dw_datos.Describe("evaluate('LookUpDisplay(n_codclasepr)', " + string(dw_datos.getrow()) +" )") //descripcion de tipo de inversion
//
//	Openwithparm(w_edt_detsituacion_response, lstr_arg)
//	
//	ls_actualizar_dw	= Message.stringparm
//	if ls_actualizar_dw = 'SI' then
//		tab_2.tabpage_15.dw_detalle_situacion.retrieve(dw_cabecera.object.n_cproyecto[dw_cabecera.GetRow()] )
//	end if
//END IF

end event

type dw_detalle_situacion from datawindow within tabpage_15
event type boolean ue_pregrabar ( )
event type boolean ue_grabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 80
string title = "none"
string dataobject = "dw_mnto_detsituacion_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_codigo
DateTime	ldt_codigo
DwItemStatus	ldwis_object

AcceptText()
FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = DataModified! THEN
		// Estado de la Situación
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_codestado')
		if isnull(ll_codigo) then
			messagebox(dw_datos.title, "Debe de seleccionar el Estado de la Situación en el detalle de Situación.")
			Tab_2.SelectTab(11)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Fecha Aprobación Cambio Situación
		ldt_codigo	= This.GetItemDateTime(ll_fila, 'd_faprueba')
		if isnull(ldt_codigo) then
			messagebox(dw_datos.title, "Debe de seleccionar la Fecha Aprobación Cambio Situación.")
			Tab_2.SelectTab(11)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		//  Fecha Supervisión Cambio Situación
		ldt_codigo	= This.GetItemDateTime(ll_fila, 'd_fsupervisa')
		if isnull(ldt_codigo) then
			messagebox(dw_datos.title, "Debe de seleccionar la Fecha Supervisión Cambio Situación.")
			Tab_2.SelectTab(11)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
	END IF
NEXT

RETURN TRUE
end event

event type boolean ue_grabar();String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_pi_a_nomprg, ls_usuario
String		ls_error, ls_spbd
String		ls_c_dobs, ls_c_dobs2
Long		ll_fila, ll_n_cproyecto, ll_codigo
Long		ll_n_citemdetp, ll_pi_n_codestado
Datetime ldt_d_faprueba, ldt_d_fsupervisa
DwItemStatus	ldwis_object
//DataStore	ldws_store

This.accepttext( )
ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object			= This.GetItemStatus(ll_fila, 0, Primary!)			
 	ll_n_citemdetp 		= This.object.N_CITEMDETP[ll_fila]
	ll_pi_n_codestado 	= This.object.n_codestado[ll_fila]
	ls_c_dobs			= trim(This.object.c_dobs[ll_fila])
	ls_c_dobs2			= trim(This.object.c_dobs2[ll_fila])
	ldt_d_faprueba		= This.object.d_faprueba[ll_fila]
	ldt_d_fsupervisa	= This.object.d_fsupervisa[ll_fila]
	
	if isnull(ll_pi_n_codestado)  then ll_pi_n_codestado	= 0
	if isnull(ls_c_dobs) or ls_c_dobs 	= "" 	then ls_c_dobs 		= ' '
	if isnull(ls_c_dobs2) or ls_c_dobs2 = "" 	then ls_c_dobs2 	= ' '
	ll_codigo = ll_n_citemdetp
		
	IF ldwis_object = NewModified! THEN
//		ll_codigo = 0
//		ls_spbd = "USP_INS_DETFINANCMTO_PROYECTO"	
//		SQLCA.PKG_USP_INS_DETFINANCMTO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_codtipofnc, ll_n_centfncmto, ll_n_codmoneda, ldou_n_tasacambio, ldou_n_tasaintere, ldou_n_importefin, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno)
//		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
//		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
//		
//		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
//			ROLLBACK USING SQLCA;
//			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
//			Return FALSE
//		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETSITUA_PROY_ESTAD_SI"
	    SQLCA.PKG_USP_UPD_DETSITUA_PROY_ESTAD_SI( ls_usuario, ls_pi_a_nomprg,ll_n_cproyecto,ll_codigo,ll_pi_n_codestado,ls_c_dobs,ls_c_dobs2,ldt_d_faprueba,ldt_d_fsupervisa, ls_po_valor_retorno, ls_po_msg_retorno) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	END IF

NEXT

//// Actualizamos los registros eliminados
//ldws_store	= Create DataStore
//ldws_store.DataObject = This.DataOBject
//ldws_store.SetTransObject(SQLCA)
//
//This.RowsMove( 1, This.deletedcount( ) , Delete!, ldws_store, 1, Primary!)
//ldws_store.accepttext( )
//for ll_fila_dws = 1 to ldws_store.RowCount()
//	ll_n_citemdetp		= ldws_store.object.N_CITEMDETP[ll_fila_dws]
//	
//	ls_spbd = "USP_DEL_DETFINANCMTO_PROYECTO"
//	SQLCA.PKG_USP_DEL_DETFINANCMTO_PROYECTO( ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno) 
//	if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
//	if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
//	
//	IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
//		ROLLBACK USING SQLCA;
//		MessageBox(dw_datos.title, "Error al Actualizar la Eliminación: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
//		Destroy ldws_store
//		Return FALSE
//	END IF
//next
//Destroy ldws_store

RETURN TRUE

end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
end if
end event

event buttonclicked;str_argumentos  lstr_arg

This.AcceptText()
This.ScrollToRow(row)
Choose Case dwo.Name
	Case 'b_estado_situacion'
		lstr_arg.arg_string[1] = "Buscar Estados de la Situación"
		lstr_arg.arg_string[2] = "dw_bqd_estados_situacion"
		lstr_arg.arg_string[3] = "codigo"
		lstr_arg.arg_string[4] = "descripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 0	// Indicador de parámetro de filtrado de datos
		lstr_arg.arg_nombremenu = "ABR" // INDICADOR DE OBTENER DESCRIPCION ABREVIADA
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_codestado[This.GetRow()]) or (This.Object.n_codestado[This.GetRow()] <> long(lstr_arg.arg_string[1])) then					  
			This.Object.n_codestado[This.GetRow()] 		= long(lstr_arg.arg_string[1])
    	    		This.Object.estado_situacion[This.GetRow()]	= lstr_arg.arg_string[2]	
			ib_insert = TRUE
		end if
End Choose
end event

event retrieveend;this.Modify('estado_situacion.Color=' + string(RGB(250,100,100)))
this.Modify('c_dobs.Color=' + string(RGB(250,100,100)))
this.Modify('c_dobs2.Color=' + string(RGB(250,100,100)))
this.Modify('d_faprueba.Color=' + string(RGB(250,100,100)))
this.Modify('d_fsupervisa.Color=' + string(RGB(250,100,100)))

this.Modify('estado_situacion.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_dobs.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_dobs2.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_faprueba.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_fsupervisa.BackGround.Color=' + string(RGB(209,242,235)))
This.ResetUpdate()
end event

event editchanged;//Date	ld_ini_proy, ld_fin_proy
//Date  ld_ini, ld_fin
//Date	ld_ini_old, ld_fin_old
//
//ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
//ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')
//
//ld_ini_old 	= Date(GetItemDateTime(GetRow(), 'd_faprueba', Primary!, TRUE ))
//ld_fin_old 	= Date(GetItemDateTime(GetRow(), 'd_fsupervisa', Primary!, TRUE ))
//AcceptText()
//ld_ini	= Date(Object.d_faprueba[row])
//ld_fin	= Date(Object.d_fsupervisa[row])
//ib_insert = true
//Choose Case dwo.Name		
//	Case 'n_avanceesti'
//		object.n_avanceesti[row] = abs(dec(data)) // decimal
//	Case 'n_avancereal'
//		object.n_avancereal[row] = abs(dec(data)) // decimal
//		
//// FECHAS
//	Case 'd_faprueba'
//			if date(data) > ld_fin then
//				Messagebox(dw_datos.title, "La Fecha de Aprobación no puede ser mayor a la Fecha de Supervisión." )
//				This.SetItem( row, 'd_faprueba', ld_ini_old)
//				SetColumn('d_faprueba')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha de Aprobación no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_faprueba', ld_ini_old)
//				SetColumn('d_faprueba')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha de Aprobación no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_faprueba', ld_ini_old)
//				SetColumn('d_faprueba')
//				return
//			end if
//	Case 'd_fsupervisa'
//			if date(data) < ld_ini then
//				Messagebox(dw_datos.title, "La Fecha de Supervisión no puede ser menor a la Fecha de Aprobación." )
//				This.SetItem( row, 'd_fsupervisa', ld_fin_old)
//				SetColumn('d_fsupervisa')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha de Supervisión no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_fsupervisa', ld_fin_old)
//				SetColumn('d_fsupervisa')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha de Supervisión no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_fsupervisa', ld_fin_old)
//				SetColumn('d_fsupervisa')
//				return
//			end if
//End Choose
//
end event

event itemchanged;Date	ld_ini_proy, ld_fin_proy
Date  ld_ini, ld_fin
Date	ld_ini_old, ld_fin_old

ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')

ld_ini_old 	= Date(GetItemDateTime(GetRow(), 'd_faprueba', Primary!, TRUE ))
ld_fin_old 	= Date(GetItemDateTime(GetRow(), 'd_fsupervisa', Primary!, TRUE ))
AcceptText()
ld_ini	= Date(Object.d_faprueba[row])
ld_fin	= Date(Object.d_fsupervisa[row])
ib_insert = true
Choose Case dwo.Name		
	Case 'n_avanceesti'
		object.n_avanceesti[row] = abs(dec(data)) // decimal
	Case 'n_avancereal'
		object.n_avancereal[row] = abs(dec(data)) // decimal
		
// FECHAS
	Case 'd_faprueba'
			if date(data) > ld_fin then
				Messagebox(dw_datos.title, "La Fecha de Aprobación no puede ser mayor a la Fecha de Supervisión." )
			//	This.SetItem( row, 'd_faprueba', ld_ini_old)
				SetColumn('d_faprueba')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha de Aprobación no puede ser menor a la Fecha Inicio del Proyecto." )
			//	This.SetItem( row, 'd_faprueba', ld_ini_old)
				SetColumn('d_faprueba')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha de Aprobación no puede ser mayor a la Fecha Fin del Proyecto." )
			//	This.SetItem( row, 'd_faprueba', ld_ini_old)
				SetColumn('d_faprueba')
				return
			end if
	Case 'd_fsupervisa'
			if date(data) < ld_ini then
				Messagebox(dw_datos.title, "La Fecha de Supervisión no puede ser menor a la Fecha de Aprobación." )
			//	This.SetItem( row, 'd_fsupervisa', ld_fin_old)
				SetColumn('d_fsupervisa')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha de Supervisión no puede ser menor a la Fecha Inicio del Proyecto." )
			//	This.SetItem( row, 'd_fsupervisa', ld_fin_old)
				SetColumn('d_fsupervisa')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha de Supervisión no puede ser mayor a la Fecha Fin del Proyecto." )
			//	This.SetItem( row, 'd_fsupervisa', ld_fin_old)
				SetColumn('d_fsupervisa')
				return
			end if
End Choose

end event

event losefocus;This.accepttext( )
end event

type tabpage_16 from userobject within tab_2
integer x = 18
integer y = 116
integer width = 5376
integer height = 892
long backcolor = 15780518
string text = "Det. de Equipo"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_equipo dw_detalle_equipo
end type

on tabpage_16.create
this.dw_detalle_equipo=create dw_detalle_equipo
this.Control[]={this.dw_detalle_equipo}
end on

on tabpage_16.destroy
destroy(this.dw_detalle_equipo)
end on

type dw_detalle_equipo from datawindow within tabpage_16
event type boolean ue_grabar ( )
event type boolean ue_pregrabar ( )
integer x = 55
integer y = 56
integer width = 5266
integer height = 768
integer taborder = 80
string title = "none"
string dataobject = "dw_mnto_detetapas_proy"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_grabar();String		ls_po_valor_retorno= Space(5), ls_po_msg_retorno= Space(250)
String		ls_pi_a_nomprg, ls_usuario
String		ls_error, ls_spbd
String		ls_c_dobs
Long		ll_fila, ll_n_cproyecto, ll_codigo
Long		ll_n_citemdetp, ll_pi_n_cestadoeta
Double	ldo_pi_n_avanceesti, ldo_pi_n_avancereal
Datetime	ldt_d_finiresp, ldt_d_ffinresp
DwItemStatus	ldwis_object

This.accepttext( )
ll_n_cproyecto		= dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg 	= 'W_EDT_PROYECTO'
ls_usuario 			= gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object				= This.GetItemStatus(ll_fila, 0, Primary!)
 	ll_n_citemdetp 			= This.object.N_CITEMDETP[ll_fila]
	ll_pi_n_cestadoeta 	= This.object.n_cestadoeta[ll_fila]
	ldo_pi_n_avanceesti 	= This.object.n_avanceesti[ll_fila]
	ldo_pi_n_avancereal 	= This.object.n_avancereal[ll_fila]	
	ldt_d_finiresp			= This.object.d_finiresp[ll_fila]
	ldt_d_ffinresp			= This.object.d_ffinresp[ll_fila]
	ls_c_dobs				= trim(This.object.c_dobs[ll_fila])

	if isnull(ll_pi_n_cestadoeta)    then ll_pi_n_cestadoeta	    = 0
	if isnull(ldo_pi_n_avanceesti)  then ldo_pi_n_avanceesti	= 0
	if isnull(ldo_pi_n_avancereal)  then ldo_pi_n_avancereal	= 0
	if isnull(ls_c_dobs) or ls_c_dobs = "" then ls_c_dobs = ' '
	ll_codigo = ll_n_citemdetp
		
	IF ldwis_object = NewModified! THEN
		
	ELSEIF ldwis_object = DataModified! THEN
		ls_spbd = "USP_UPD_DETETAPAS_PROYECTO"
	    SQLCA.PKG_USP_UPD_DETETAPAS_PROYECTO( ls_usuario,ls_pi_a_nomprg,ll_n_cproyecto,ll_codigo,ldo_pi_n_avanceesti,ldo_pi_n_avancereal,ll_pi_n_cestadoeta,ldt_d_finiresp,ldt_d_ffinresp,ls_c_dobs, ls_po_valor_retorno, ls_po_msg_retorno) 
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
	END IF

NEXT

RETURN TRUE

end event

event type boolean ue_pregrabar();Long		ll_fila
Long		ll_codigo
Datetime	ldt_codigo
DwItemStatus	ldwis_object

AcceptText()
FOR ll_fila = 1 TO rowcount()
	ldwis_object		= This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = DataModified! THEN
		// Estado de la Etapa
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_cestadoeta')
		if isnull(ll_codigo) then
			messagebox(dw_datos.title, "Debe de seleccionar el Estado en el detalle de Equipo.")
			Tab_2.SelectTab(16)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		// Fecha Aprobación Cambio Situación
		ldt_codigo	= This.GetItemDateTime(ll_fila, 'd_finiresp')
		if isnull(ldt_codigo) then
			messagebox(dw_datos.title, "Debe de seleccionar la Fecha Inicio.")
			Tab_2.SelectTab(16)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
		//  Fecha Supervisión Cambio Situación
		ldt_codigo	= This.GetItemDateTime(ll_fila, 'd_ffinresp')
		if isnull(ldt_codigo) then
			messagebox(dw_datos.title, "Debe de seleccionar la Fecha Fin.")
			Tab_2.SelectTab(16)
			This.selectrow( 0, false)
			This.selectrow( ll_fila, true)			
			SetFocus()
			RETURN FALSE
		end if	
	END IF
NEXT

RETURN TRUE
end event

event buttonclicked;str_argumentos  lstr_arg

This.AcceptText()
This.ScrollTorow( row)
Choose Case dwo.Name
	Case 'b_estado'
		lstr_arg.arg_string[1] = "Buscar Estados"
		lstr_arg.arg_string[2] = "dw_bqd_estados_etapa_equipo"
		lstr_arg.arg_string[3] = "codigo"
		lstr_arg.arg_string[4] = "descripcion"
		lstr_arg.arg_integer[1] = 2	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 0	// Indicador de parámetro de filtrado de datos
		
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_cestadoeta[Row]) or (This.Object.n_cestadoeta[Row] <> long(lstr_arg.arg_string[1])) then					  
			This.Object.n_cestadoeta[Row] 	= long(lstr_arg.arg_string[1])
    	    		This.Object.estado[Row]				= lstr_arg.arg_string[2]	
			ib_insert = TRUE
		end if
End Choose
end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_estado'
		This.SetColumn('estado')
End Choose
end event

event clicked;if row <= Rowcount() and row > 0 then
	this.selectrow( 0, false)
	this.SelectRow(row, true)
	This.ScrollTorow( row)
end if

end event

event editchanged;//Date	ld_ini_proy, ld_fin_proy
//Date  ld_ini, ld_fin
//Date	ld_ini_old, ld_fin_old
//
//ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
//ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')
//
//ld_ini_old 	= Date(GetItemDateTime(GetRow(), 'd_finiresp', Primary!, TRUE ))
//ld_fin_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinresp', Primary!, TRUE ))
//AcceptText()
//ld_ini	= Date(Object.d_finiresp[row])
//ld_fin	= Date(Object.d_ffinresp[row])
//ib_insert = true
//Choose Case dwo.Name		
//	Case 'n_avanceesti'
//		object.n_avanceesti[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Avance Estimado no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
//			SetColumn('n_avanceesti')
//			return
//		end if
//	Case 'n_avancereal'
//		object.n_avancereal[row] = abs(dec(data)) // decimal
//		if abs(dec(data)) > 100 then			
//			Messagebox(dw_datos.title, "El % de Avance Real no puede ser mayor al 100%." )
//			This.SetItem( row, 'n_avancereal', GetItemDecimal(GetRow(), 'n_avancereal', primary!, TRUE ))	
//			SetColumn('n_avancereal')
//			
////			if dec(data) > 0 and dec(data) < 100 then 
////			object.n_codestado[row] = 2
////		elseif dec(data) >= 100 then 
////			object.n_codestado[row] = 3
////		else
////			object.n_codestado[row] = 1
////		end if
////		// Recalculamos el Porcentajes del Proyecto
////		wf_calcular_porcentajes_proy()
////			
//			return
//		end if
//		
//// FECHAS
//	Case 'd_finiresp'
//			if date(data) > ld_fin then
//				Messagebox(dw_datos.title, "La Fecha Inicio del equipo no puede ser mayor a la Fecha Fin del equipo." )
//				This.SetItem( row, 'd_finiresp', ld_ini_old)
//				SetColumn('d_finiresp')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio del equipo no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_finiresp', ld_ini_old)
//				SetColumn('d_finiresp')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Inicio del equipo no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_finiresp', ld_ini_old)
//				SetColumn('d_finiresp')
//				return
//			end if
//	Case 'd_ffinresp'
//			if date(data) < ld_ini then
//				Messagebox(dw_datos.title, "La Fecha Fin del equipo no puede ser menor a la Fecha Inicio del equipo." )
//				This.SetItem( row, 'd_ffinresp', ld_fin_old)
//				SetColumn('d_ffinresp')
//				return
//			elseif date(data) < ld_ini_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin del equipo no puede ser menor a la Fecha Inicio del Proyecto." )
//				This.SetItem( row, 'd_ffinresp', ld_fin_old)
//				SetColumn('d_ffinresp')
//				return
//			elseif date(data) > ld_fin_proy then
//				Messagebox(dw_datos.title, "La Fecha Fin del equipo no puede ser mayor a la Fecha Fin del Proyecto." )
//				This.SetItem( row, 'd_ffinresp', ld_fin_old)
//				SetColumn('d_ffinresp')
//				return
//			end if
//End Choose
//
end event

event retrieveend;//this.Modify('n_avanceesti.Color=' + string(RGB(250,100,100)))
//this.Modify('n_avancereal.Color=' + string(RGB(250,100,100)))
this.Modify('d_finiresp.Color=' + string(RGB(250,100,100)))
this.Modify('d_ffinresp.Color=' + string(RGB(250,100,100)))
this.Modify('c_dobs.Color=' + string(RGB(250,100,100)))
this.Modify('estado.Color=' + string(RGB(250,100,100)))

//this.Modify('n_avanceesti.BackGround.Color=' + string(RGB(209,242,235)))
//this.Modify('n_avancereal.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_finiresp.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('d_ffinresp.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('c_dobs.BackGround.Color=' + string(RGB(209,242,235)))
this.Modify('estado.BackGround.Color=' + string(RGB(209,242,235)))
This.ResetUpdate()
end event

event itemchanged;Date	ld_ini_proy, ld_fin_proy
Date  ld_ini, ld_fin
Date	ld_ini_old, ld_fin_old

ld_ini_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_finicioest')
ld_fin_proy = dw_datos.GetItemDate(dw_datos.GetRow(), 'd_ffinest')

ld_ini_old 	= Date(GetItemDateTime(GetRow(), 'd_finiresp', Primary!, TRUE ))
ld_fin_old 	= Date(GetItemDateTime(GetRow(), 'd_ffinresp', Primary!, TRUE ))
AcceptText()
ld_ini	= Date(Object.d_finiresp[row])
ld_fin	= Date(Object.d_ffinresp[row])
ib_insert = true
Choose Case dwo.Name		
	Case 'n_avanceesti'
		object.n_avanceesti[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Estimado no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avanceesti', GetItemDecimal(GetRow(), 'n_avanceesti', primary!, TRUE ))	
			SetColumn('n_avanceesti')
			return
		end if
	Case 'n_avancereal'
		object.n_avancereal[row] = abs(dec(data)) // decimal
		if abs(dec(data)) > 100 then			
			Messagebox(dw_datos.title, "El % de Avance Real no puede ser mayor al 100%." )
			This.SetItem( row, 'n_avancereal', GetItemDecimal(GetRow(), 'n_avancereal', primary!, TRUE ))	
			SetColumn('n_avancereal')
			
//			if dec(data) > 0 and dec(data) < 100 then 
//			object.n_codestado[row] = 2
//		elseif dec(data) >= 100 then 
//			object.n_codestado[row] = 3
//		else
//			object.n_codestado[row] = 1
//		end if
//		// Recalculamos el Porcentajes del Proyecto
//		wf_calcular_porcentajes_proy()
//			
			return
		end if
		
// FECHAS
	Case 'd_finiresp'
			if date(data) > ld_fin then
				Messagebox(dw_datos.title, "La Fecha Inicio del equipo no puede ser mayor a la Fecha Fin del equipo." )
			//	This.SetItem( row, 'd_finiresp', ld_ini_old)
				SetColumn('d_finiresp')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio del equipo no puede ser menor a la Fecha Inicio del Proyecto." )
		//		This.SetItem( row, 'd_finiresp', ld_ini_old)
				SetColumn('d_finiresp')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha Inicio del equipo no puede ser mayor a la Fecha Fin del Proyecto." )
		//		This.SetItem( row, 'd_finiresp', ld_ini_old)
				SetColumn('d_finiresp')
				return
			end if
	Case 'd_ffinresp'
			if date(data) < ld_ini then
				Messagebox(dw_datos.title, "La Fecha Fin del equipo no puede ser menor a la Fecha Inicio del equipo." )
		//		This.SetItem( row, 'd_ffinresp', ld_fin_old)
				SetColumn('d_ffinresp')
				return
			elseif date(data) < ld_ini_proy then
				Messagebox(dw_datos.title, "La Fecha Fin del equipo no puede ser menor a la Fecha Inicio del Proyecto." )
		//		This.SetItem( row, 'd_ffinresp', ld_fin_old)
				SetColumn('d_ffinresp')
				return
			elseif date(data) > ld_fin_proy then
				Messagebox(dw_datos.title, "La Fecha Fin del equipo no puede ser mayor a la Fecha Fin del Proyecto." )
		//		This.SetItem( row, 'd_ffinresp', ld_fin_old)
				SetColumn('d_ffinresp')
				return
			end if
End Choose

end event

event losefocus;This.accepttext( )
end event

type dw_conexiones_domiciliaria from datawindow within w_edt_proyecto
integer x = 1573
integer y = 1076
integer width = 768
integer height = 180
integer taborder = 120
string title = "none"
string dataobject = "dw_edt_proyecto_conexionesdomici"
boolean border = false
boolean livescroll = true
end type

type dw_tot_poblacion from datawindow within w_edt_proyecto
integer x = 654
integer y = 1088
integer width = 805
integer height = 224
integer taborder = 170
string title = "none"
string dataobject = "dw_edt_proyecto_totalpoblacion"
boolean border = false
boolean livescroll = true
end type

event editchanged;Choose case dwo.Name
	case 'n_pdirectae'
		dw_datos.object.n_pdirectae[dw_datos.Getrow()] = dec(data)	
		This.Object.n_ptotalest[row] =  dec(data) + This.Object.n_pindirecte[row]
	case 'n_pindirecte'
		dw_datos.object.n_pindirecte[dw_datos.Getrow()] = dec(data)
		This.Object.n_ptotalest[row] =  This.Object.n_pdirectae[row] + dec(data)
End Choose

This.accepttext( )
//This.Object.n_ptotalest[row] =  This.Object.n_pdirectae[row] + This.Object.n_pindirecte[row]
dw_datos.object.n_ptotalest[dw_datos.Getrow()] = This.Object.n_ptotalest[row]
end event

type dw_check from datawindow within w_edt_proyecto
integer x = 73
integer y = 1044
integer width = 549
integer height = 288
integer taborder = 160
string title = "none"
string dataobject = "dw_ext_proyecto_check"
boolean border = false
boolean livescroll = true
end type

event itemchanged;//this.accepttext( )
DW_DATOS.ACcepttext( )
Choose case upper(GetColumnName())
	case 'PMO'
		dw_datos.object.N_IPPMO[dw_datos.GetRow()]	= integer(data)
	case 'PMI'
		dw_datos.object.N_IPPMI[dw_datos.GetRow()]	= integer(data)
	case 'MVC'
		dw_datos.object.N_ICONVEMVCS[dw_datos.GetRow()]= integer(data)
End Choose
end event

type tab_1 from tab within w_edt_proyecto
integer x = 73
integer y = 480
integer width = 2341
integer height = 520
integer taborder = 150
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long backcolor = 15780518
boolean raggedright = true
boolean focusonbuttondown = true
integer selectedtab = 1
tabpage_1 tabpage_1
tabpage_3 tabpage_3
tabpage_2 tabpage_2
tabpage_17 tabpage_17
tabpage_4 tabpage_4
end type

on tab_1.create
this.tabpage_1=create tabpage_1
this.tabpage_3=create tabpage_3
this.tabpage_2=create tabpage_2
this.tabpage_17=create tabpage_17
this.tabpage_4=create tabpage_4
this.Control[]={this.tabpage_1,&
this.tabpage_3,&
this.tabpage_2,&
this.tabpage_17,&
this.tabpage_4}
end on

on tab_1.destroy
destroy(this.tabpage_1)
destroy(this.tabpage_3)
destroy(this.tabpage_2)
destroy(this.tabpage_17)
destroy(this.tabpage_4)
end on

event clicked;if tab_1.selectedtab = 1 then
	tab_1.tabpage_1.dw_nombre.setfocus( ) 
elseif tab_1.selectedtab = 2 then
	tab_1.tabpage_3.dw_descripcion.setfocus( )
elseif tab_1.selectedtab = 3 then
	tab_1.tabpage_2.dw_justificacion.setfocus( )
elseif tab_1.selectedtab = 4 then
	tab_1.tabpage_17.dw_objetivo.setfocus( )	
elseif tab_1.selectedtab = 5 then
	tab_1.tabpage_4.dw_observacion.setfocus( )	
end if
end event

type tabpage_1 from userobject within tab_1
integer x = 18
integer y = 116
integer width = 2304
integer height = 388
long backcolor = 15780518
string text = "Descripción"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
st_2 st_2
dw_nombre dw_nombre
end type

on tabpage_1.create
this.st_2=create st_2
this.dw_nombre=create dw_nombre
this.Control[]={this.st_2,&
this.dw_nombre}
end on

on tabpage_1.destroy
destroy(this.st_2)
destroy(this.dw_nombre)
end on

type st_2 from statictext within tabpage_1
integer x = 2258
integer y = 24
integer width = 73
integer height = 64
integer textsize = -10
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 255
long backcolor = 553648127
string text = "*"
boolean focusrectangle = false
end type

type dw_nombre from datawindow within tabpage_1
integer x = 55
integer y = 24
integer width = 2194
integer height = 352
integer taborder = 40
string title = "none"
string dataobject = "dw_edt_proyecto_nombre"
borderstyle borderstyle = stylelowered!
end type

event editchanged;dw_datos.object.nombre_proyecto[1] = data
end event

type tabpage_3 from userobject within tab_1
boolean visible = false
integer x = 18
integer y = 116
integer width = 2304
integer height = 388
long backcolor = 15780518
string text = "Resumen"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_descripcion dw_descripcion
end type

on tabpage_3.create
this.dw_descripcion=create dw_descripcion
this.Control[]={this.dw_descripcion}
end on

on tabpage_3.destroy
destroy(this.dw_descripcion)
end on

type dw_descripcion from datawindow within tabpage_3
integer x = 55
integer y = 24
integer width = 2194
integer height = 352
integer taborder = 20
string title = "none"
string dataobject = "dw_edt_proyecto_descripcion"
borderstyle borderstyle = stylelowered!
end type

event editchanged;dw_datos.object.descripcion[1] = data
end event

type tabpage_2 from userobject within tab_1
boolean visible = false
integer x = 18
integer y = 116
integer width = 2304
integer height = 388
long backcolor = 15780518
string text = "Justificación"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_justificacion dw_justificacion
end type

on tabpage_2.create
this.dw_justificacion=create dw_justificacion
this.Control[]={this.dw_justificacion}
end on

on tabpage_2.destroy
destroy(this.dw_justificacion)
end on

type dw_justificacion from datawindow within tabpage_2
integer x = 55
integer y = 24
integer width = 2194
integer height = 352
integer taborder = 20
string title = "none"
string dataobject = "dw_edt_proyecto_justificacion"
borderstyle borderstyle = stylelowered!
end type

event editchanged;dw_datos.object.justificacion[1] = data
end event

type tabpage_17 from userobject within tab_1
integer x = 18
integer y = 116
integer width = 2304
integer height = 388
long backcolor = 15780518
string text = "Objetivos Proy."
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_objetivo dw_objetivo
end type

on tabpage_17.create
this.dw_objetivo=create dw_objetivo
this.Control[]={this.dw_objetivo}
end on

on tabpage_17.destroy
destroy(this.dw_objetivo)
end on

type dw_objetivo from datawindow within tabpage_17
integer x = 55
integer y = 24
integer width = 2194
integer height = 352
integer taborder = 10
string title = "none"
string dataobject = "dw_edt_proyecto_objetivo"
borderstyle borderstyle = stylelowered!
end type

event editchanged;dw_datos.object.objetivo[1] = data
end event

type tabpage_4 from userobject within tab_1
boolean visible = false
integer x = 18
integer y = 116
integer width = 2304
integer height = 388
long backcolor = 15780518
string text = "Observación"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_observacion dw_observacion
end type

on tabpage_4.create
this.dw_observacion=create dw_observacion
this.Control[]={this.dw_observacion}
end on

on tabpage_4.destroy
destroy(this.dw_observacion)
end on

type dw_observacion from datawindow within tabpage_4
integer x = 55
integer y = 24
integer width = 2194
integer height = 352
integer taborder = 50
string title = "none"
string dataobject = "dw_edt_proyecto_observacion"
borderstyle borderstyle = stylelowered!
end type

event editchanged;dw_datos.object.observacion[1] = data
end event

type pb_salir from picturebutton within w_edt_proyecto
integer x = 4864
integer y = 256
integer width = 366
integer height = 128
integer taborder = 30
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
boolean cancel = true
string picturename = "imagenes\cancelar.jpg"
alignment htextalign = right!
string powertiptext = "Salir sin grabar"
end type

event clicked;/*
Autor		    				  : Edson Gaspar Vargas
Descripción / Objetivo : Evento Cerrar - Cerrar la ventana y devolver el control a la ventana que lo referenció
Fecha		    				  : 25-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		25-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

//parent.event CloseQuery()
if not (ib_boton) then
	If wf_validar_cambios() = 1 then
		 ib_close = true	 
		close(Parent)
	End If
end if
end event

type pb_grabar from picturebutton within w_edt_proyecto
integer x = 4864
integer y = 32
integer width = 366
integer height = 128
integer taborder = 10
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string picturename = "imagenes\grabar.jpg"
string disabledname = "imagenes\grabar_disable.jpg"
alignment htextalign = right!
vtextalign vtextalign = vcenter!
string powertiptext = "Grabar Registro"
end type

event clicked;/*
Autor		    					: Edson Gaspar Vargas
Descripción / Objetivo 	: Evento Grabar - Grabar en base de datos los datos registrados
Fecha		    					: 25-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona		Fecha				Descripción
--------------------------------------------------------------------------------------------------------------
egaspar		25-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String  	ls_spbd, ls_carpetabase_proyecto
String		ls_usuario, ls_po_valor_retorno = space(5), ls_po_msg_retorno= space(250)
String		ls_pi_nombre_corto,  ls_pi_c_ruc, ls_pi_c_dcontacto, ls_pi_c_demailcont, ls_pi_c_cgpotarifa
Integer 	li_pi_n_fconvenio, li_pi_n_estado, li_return, li_nulo
Long 		ll_numrowsc, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion, ll_buscar_situacion
Long		ll_fila, ll_pi_n_cproyecto, ll_codigo, ll_pi_n_nprioridad, ll_pi_n_codclasepr
Long		ll_codproy_SAP, ll_anio_SAP, ll_total_dias, ll_cant_dias_transcurridas
Double	ldo_n_pppssanmto,ldo_n_pppsaguasu,ldo_n_pppsmonito,ldo_n_pppsgestio
Double	ld_pi_n_costoestim, ldo_n_avanceesti, ldo_n_avancereal, ldo_porcent
Double	ldo_n_avancepf	,ldo_n_avanceef, ldo_n_avancepi,	ldo_n_avanceei	
Double		ll_n_pdirectae, ll_n_pindirecte,ll_n_ptotalest
String		ls_pi_nombre_proyecto, ls_pi_justificacion, ls_pi_descripcion, ls_pi_observacion, ls_pi_centro_gestor
String		ls_pi_c_cproyecto2, ls_pi_objetivo, ls_c_codigopmo, ls_c_dalias, ls_c_ddesestima
Long		ll_pi_n_cestadopry, ll_pi_financiamiento, ll_pi_n_codarea, ll_pi_n_codtipopro, ll_pi_n_unidadform, ll_pi_n_unidadejec, ll_pi_n_igpotarifa, ll_pi_n_jornadaest
Long		ll_pi_n_cnormaprio, ll_pi_n_codtipobra, ll_pi_n_codtipprog, ll_pi_n_ippmo, ll_pi_n_ippmi, ll_pi_n_iconvemvcs, ll_pi_n_codequipo
Date		ldt_pi_d_finicioest, ldt_pi_d_ffinest
DwItemStatus	ldws_situacion, ldws_equipo, ldws_fase, ldws_etapa
long ll_ordensap //SED-FON-127 SE AGREGO LA VARIABLE ll_ordensap
long ll_docfasetec //SED-FON-127 SE AGREGO LA VARIABLE ll_docfasetec
dw_datos.AcceptText()

IF dw_datos.Rowcount() > 0 THEN
	
	//Para guardar debe haber modificado el registro
	ll_numrowsc 	    = dw_datos.ModifiedCount()
	IF is_adic_modif <> 'A' THEN
		// wf_object_modificados_tab : Verificamos si los DW del TAB han sido modificados
		IF (ll_numrowsc <= 0 OR ISNULL(ll_numrowsc)) AND wf_object_modificados_tab() = FALSE THEN			
			MessageBox(dw_datos.title,'Usuario no realizó ninguna modificación al registro.', Exclamation!)
			dw_cabecera.SetColumn('nombre_corto')
			dw_cabecera.SetFocus()
			Return
		END IF
	END IF
	
	If wf_validar_campos() <> 1 Then Return // Validar campos obligatorios
		
	ll_fila            	    			= dw_datos.getrow( )	
	
	ll_pi_n_cproyecto 			= dw_datos.GetItemNumber(ll_fila,'n_cproyecto')
	ls_pi_nombre_corto 		= Trim(dw_datos.GetItemString(ll_fila,'nombre_corto'))
	ls_pi_nombre_proyecto 	= Trim(dw_datos.GetItemString(ll_fila,'nombre_proyecto'))
	ls_pi_justificacion 			= Trim(dw_datos.GetItemString(ll_fila,'justificacion'))
	ls_pi_descripcion			= Trim(dw_datos.GetItemString(ll_fila,'descripcion'))
	ls_pi_observacion	 		= Trim(dw_datos.GetItemString(ll_fila,'observacion'))
	ls_pi_objetivo	 			= Trim(dw_datos.GetItemString(ll_fila,'objetivo'))
	ls_pi_centro_gestor 		= Trim(dw_datos.GetItemString(ll_fila,'centro_gestor'))
	ll_pi_n_nprioridad 			= dw_datos.GetItemNumber(ll_fila,'n_nprioridad')	
	ll_pi_n_codclasepr 		= dw_datos.GetItemNumber(ll_fila,'n_codclasepr')	
	ll_pi_n_codfasepr 			= dw_datos.GetItemNumber(ll_fila,'n_codfasepr')
	ll_pi_n_codprocpr 			= dw_datos.GetItemNumber(ll_fila,'n_codprocpr')
	ll_pi_n_csituacion 			= dw_datos.GetItemNumber(ll_fila,'n_csituacion')	
	ls_pi_c_cproyecto2		= Trim(dw_datos.GetItemString(ll_fila,'c_cproyecto2'))
	ld_pi_n_costoestim		= dw_datos.GetItemDecimal(ll_fila,'n_costoestim')
	ll_pi_n_cestadopry 		= dw_datos.GetItemNumber(ll_fila,'n_cestadopry')
	ll_pi_financiamiento 		= dw_datos.GetItemNumber(ll_fila,'financiamiento')
	ll_pi_n_codarea 			= dw_datos.GetItemNumber(ll_fila,'n_codarea')
	ll_pi_n_codtipprog			= dw_datos.GetItemNumber(ll_fila,'n_codtipprog')	
	ll_pi_n_unidadform 		= dw_datos.GetItemNumber(ll_fila,'n_unidadform')
	ll_pi_n_unidadejec 		= dw_datos.GetItemNumber(ll_fila,'n_unidadejec')
	ll_pi_n_codtipopro 		= dw_datos.GetItemNumber(ll_fila,'n_codtipopro')
	ll_pi_n_cnormaprio		= dw_datos.GetItemNumber(ll_fila,'n_cnormaprio')
	ll_pi_n_codtipobra			= dw_datos.GetItemNumber(ll_fila,'n_codtipobra')
	ll_pi_n_ippmo				= dw_datos.GetItemNumber(ll_fila,'N_IPPMO')
	ll_pi_n_ippmi				= dw_datos.GetItemNumber(ll_fila,'N_IPPMI')
	ll_pi_n_iconvemvcs			= dw_datos.GetItemNumber(ll_fila,'N_ICONVEMVCS')
	ll_pi_n_codequipo			= dw_datos.GetItemNumber(ll_fila,'n_codequipo')
	ll_pi_n_igpotarifa			= dw_datos.GetItemNumber(ll_fila,'n_igpotarifa')
	ls_pi_c_cgpotarifa 			= Trim(dw_datos.GetItemString(ll_fila,'c_cgpotarifa'))
	ldt_pi_d_finicioest 			= dw_datos.GetItemDate(ll_fila,'d_finicioest')
	ldt_pi_d_ffinest 			= dw_datos.GetItemDate(ll_fila,'d_ffinest')
	ll_pi_n_jornadaest			= dw_datos.GetItemNumber(ll_fila,'n_jornadaest')
	ldo_n_pppssanmto 		= dw_sunnas.GetItemDecimal( dw_sunnas.Getrow(), 'n_pppssanmto')
	ldo_n_pppsaguasu 		= dw_sunnas.GetItemDecimal( dw_sunnas.Getrow(), 'n_pppsaguasu')
	ldo_n_pppsmonito 		= dw_sunnas.GetItemDecimal( dw_sunnas.Getrow(), 'n_pppsmonito')
	ldo_n_pppsgestio 			= dw_sunnas.GetItemDecimal( dw_sunnas.Getrow(), 'n_pppsgestio')	
	ls_c_codigopmo			= Trim(dw_datos.GetItemString(ll_fila,'c_codigopmo'))
	ldt_pi_d_finicioest 			= dw_datos.GetItemDate(ll_fila,'d_finicioest')
	ldt_pi_d_ffinest 			= dw_datos.GetItemDate(ll_fila,'d_ffinest')
	ldo_n_avanceesti			= dw_datos.GetItemDecimal( ll_fila, 'n_avanceesti')	
	ldo_n_avancereal			= dw_datos.GetItemDecimal( ll_fila, 'n_avancereal')	
	ldo_n_avancepf				= dw_datos.GetItemDecimal( ll_fila, 'n_avancepf')	
	ldo_n_avanceef				= dw_datos.GetItemDecimal( ll_fila, 'n_avanceef')	
	ldo_n_avancepi				= dw_datos.GetItemDecimal( ll_fila, 'n_avancepi')	
	ldo_n_avanceei				= dw_datos.GetItemDecimal( ll_fila, 'n_avanceei')	
	li_pi_n_estado 				= dw_datos.GetItemNumber(ll_fila,'n_estado')	
	ls_c_dalias					= Trim(dw_datos.GetItemString(ll_fila, 'c_dalias'))
	ll_n_pdirectae				= dw_datos.GetItemNumber(ll_fila,'n_pdirectae')	
	ll_n_pindirecte				= dw_datos.GetItemNumber(ll_fila,'n_pindirecte')	
	ll_n_ptotalest				= dw_datos.GetItemNumber(ll_fila,'n_ptotalest')	
	ls_c_ddesestima			= Trim(dw_datos.GetItemString(ll_fila, 'c_ddesestima'))
	is_programa 				= Upper(PARENT.classname( ))
	ls_usuario 					= gs_cod_usuario
	ll_ordensap 					= dw_datos.GetItemNumber(ll_fila,'n_ordensap')	//SED-FON-127 
	ll_docfasetec				= dw_datos.GetItemNumber(ll_fila,'n_coddoctec')	//SED-FON-127 
	
	If isnull(ls_pi_nombre_corto) or ls_pi_nombre_corto = "" then ls_pi_nombre_corto = " "
	If isnull(ls_pi_nombre_proyecto) or ls_pi_nombre_proyecto = "" then ls_pi_nombre_proyecto = " "
	If isnull(ls_pi_justificacion) or ls_pi_justificacion = "" then ls_pi_justificacion = " "
	If isnull(ls_pi_descripcion) or ls_pi_descripcion = "" then ls_pi_descripcion = " "
	If isnull(ls_pi_observacion) or ls_pi_observacion = "" then ls_pi_observacion = " "
	If isnull(ls_pi_objetivo) or ls_pi_objetivo = "" then ls_pi_objetivo = " "	
	If isnull(ls_pi_centro_gestor) or ls_pi_centro_gestor = "" then ls_pi_centro_gestor = " "
	If isnull(ls_pi_c_cproyecto2) or ls_pi_c_cproyecto2 = "" then ls_pi_c_cproyecto2 = " "
	If isnull(ls_pi_c_cgpotarifa) or ls_pi_c_cgpotarifa = "" then ls_pi_c_cgpotarifa = " "
	If isnull(ls_c_codigopmo) or ls_c_codigopmo = "" then ls_c_codigopmo = " "
	If IsNull(ls_c_dalias)or ls_c_dalias = "" then ls_c_dalias = " "
	If IsNull(ls_c_ddesestima)or ls_c_ddesestima = "" then ls_c_ddesestima = " "
	If isnull(ll_pi_n_nprioridad) then ll_pi_n_nprioridad = 0
	If isnull(ll_pi_n_codclasepr) then ll_pi_n_codclasepr = 0
	If isnull(ll_pi_n_codfasepr) then ll_pi_n_codfasepr = 0
	If isnull(ll_pi_n_codprocpr) then ll_pi_n_codprocpr = 0
	If isnull(ll_pi_n_csituacion) then ll_pi_n_csituacion = 0
	If isnull(ll_pi_n_cestadopry) then ll_pi_n_cestadopry = 0
	If isnull(ll_pi_financiamiento) then ll_pi_financiamiento = 0
	If isnull(ll_pi_n_codarea) then ll_pi_n_codarea = 0
	If isnull(ll_pi_n_unidadform) then ll_pi_n_unidadform = 0
	If isnull(ll_pi_n_unidadejec) then ll_pi_n_unidadejec = 0
	If isnull(ll_pi_n_codtipprog) then ll_pi_n_codtipprog = 0
	If isnull(ll_pi_n_igpotarifa) then ll_pi_n_igpotarifa = 0
	If isnull(ll_pi_n_jornadaest) then ll_pi_n_jornadaest = 0
	if isnull(ldo_n_pppssanmto) then ldo_n_pppssanmto = 0
	if isnull(ldo_n_pppsaguasu) then ldo_n_pppsaguasu = 0
	if isnull(ldo_n_pppsmonito) then ldo_n_pppsmonito = 0
	if isnull(ldo_n_pppsgestio) then ldo_n_pppsgestio = 0	
	if isnull(ldo_n_avanceesti) then ldo_n_avanceesti = 0
	if isnull(ldo_n_avancereal) then ldo_n_avancereal = 0	
	if isnull(ldo_n_avancepf) then ldo_n_avancepf = 0
	if isnull(ldo_n_avanceef) then ldo_n_avanceef = 0
	if isnull(ldo_n_avancepi) then ldo_n_avancepi = 0
	if isnull(ldo_n_avanceei) then ldo_n_avanceei = 0	
	if isnull(ll_n_pdirectae) then ll_n_pdirectae = 0	
	if isnull(ll_n_pindirecte) then ll_n_pindirecte = 0	
	if isnull(ll_n_ptotalest) then ll_n_ptotalest = 0	
	
	ll_codigo = ll_pi_n_cproyecto
	IF is_adic_modif = 'A' THEN ll_codigo = 0
			
	//Validar Duplicidad de Registro
	li_return = wf_validar_duplicidad(ll_codigo, ls_pi_nombre_corto)
	
	If li_return >= 1 Then
		messagebox(dw_datos.Title, 'Validar Duplicidad: Los datos ingresados en el nombre ya se encuentran registrados.',Exclamation!)
		dw_cabecera.SetColumn('nombre_corto')
		dw_cabecera.setfocus()
		SetPointer(Arrow!)
		Return
	End If

//--- INICIO
//SED-FON-127 -- VALIDACION DE CENTRO DE GESTOR	
//	IF wf_actualizar_proyecto_nsgpo() <> 1 THEN
//		RETURN
//	END IF
//---- FIN1
		IF is_adic_modif = 'A' THEN		
			
				IF MessageBox(dw_datos.title,'¿Desea guardar los datos ingresados?',Question!,YesNo!) = 1 THEN
					// Cambiar el Picture del Puntero
					SetPointer(HourGlass!)
																
					// Calculo del procentaje estimado según las fechas del proyecto 				
							ll_total_dias	= ll_pi_n_jornadaest					// este es el 100%
							// Calculamos los dias transcurridos
							if today() >= date(ldt_pi_d_ffinest) then
								ll_cant_dias_transcurridas = 0
							elseif today() > date(ldt_pi_d_finicioest) and today() < date(ldt_pi_d_ffinest) then
								ll_cant_dias_transcurridas 	= DaysAfter( ldt_pi_d_finicioest, today())
								ll_cant_dias_transcurridas	= ll_cant_dias_transcurridas + 1	
							elseif today() = date(ldt_pi_d_finicioest) then
								ll_cant_dias_transcurridas 	= 1
							else
								ll_cant_dias_transcurridas = -1					
							end if
							// Asignamos el porcentaje
							if ll_cant_dias_transcurridas = 0 then
								ldo_porcent = 100
							elseif ll_cant_dias_transcurridas > 0 then
								ldo_porcent	= (ll_cant_dias_transcurridas * 100) / ll_total_dias			
							else
								ldo_porcent = 0
							end if
							//Asignamos el porcentaje estimado a la variable (solo se asigna cuando se hace inserta un nuevo proyecto)
							if ldo_porcent > 100 then
								ldo_n_avanceesti	= 100
							else
								ldo_n_avanceesti	= ldo_porcent
							end if	
					
					//Actualización de datos de proyectos en SAP - INI
					IF MessageBox(dw_datos.title,'¿Desea actualizar los datos del proyecto en SAP?',Question!,YesNo!,2) = 1 THEN
						IF wf_actualizar_proyecto_sap() = -1 THEN
							ROLLBACK USING SQLCA;
							SetPointer(Arrow!)
							MessageBox(dw_datos.title, "Error de actualización de datos de proyecto en SAP.", Stopsign!)		
							RETURN
						END IF
					END IF
					//Actualización de datos de proyectos en SAP - FIN	
					
					// Obtenemos los datos SAP generados en la función WF_ACTUALIZAR_PROYECTO_SAP
					dw_datos.accepttext( )
					ll_codproy_SAP = dw_datos.getitemnumber(dw_datos.GetRow(),"n_codproysap")
					ll_anio_SAP 		= dw_datos.getitemnumber(dw_datos.GetRow(),"n_aniosap")
					if isnull(ll_codproy_SAP) then 	ll_codproy_SAP = 0
					if isnull(ll_anio_SAP) then 		ll_anio_SAP = 0
		
		
					ls_spbd = "USP_INS_PROYECTO"
					messagebox(dw_datos.Title, 'Se procederá a realizar la asignación de las actividades del Proyecto.',Information!)
	
					SQLCA.PKG_USP_INS_PROYECTO(ls_usuario, is_programa, li_pi_n_estado, ls_pi_nombre_corto, ls_pi_nombre_proyecto, ls_pi_justificacion, ls_pi_descripcion, ls_pi_observacion, ls_pi_centro_gestor, ll_pi_n_nprioridad, ll_pi_n_codclasepr, ls_pi_c_cproyecto2, ld_pi_n_costoestim, ll_pi_n_cestadopry, ll_pi_financiamiento, ll_pi_n_codarea, ll_pi_n_codtipopro, ll_pi_n_unidadform, ll_pi_n_unidadejec, ll_pi_n_cnormaprio, ll_pi_n_codtipobra, ll_pi_n_codtipprog, ll_pi_n_ippmo, ll_pi_n_ippmi, ll_pi_n_iconvemvcs, ll_pi_n_codequipo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion, ll_pi_n_igpotarifa, ls_pi_c_cgpotarifa, ldt_pi_d_finicioest, ldt_pi_d_ffinest, ll_pi_n_jornadaest, ls_pi_objetivo, ll_codproy_SAP, ll_anio_SAP, ldo_n_pppssanmto,ldo_n_pppsaguasu,ldo_n_pppsmonito,ldo_n_pppsgestio, ls_c_codigopmo, ldo_n_avanceesti, ldo_n_avancereal, ldo_n_avancepf,ldo_n_avanceef,ldo_n_avancepi,ldo_n_avanceei, ls_c_dalias, ll_n_pdirectae, ll_n_pindirecte, ll_n_ptotalest, ls_c_ddesestima,ll_ordensap,ll_docfasetec,ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno) 			//SED-FON-127 SE AGREGO ll_ordensap,ll_docfasetec
					//****************************************************************************
					if ls_po_msg_retorno = "OK" or ls_po_valor_retorno = "1" then
						// Ejecuta store procedure de INSERCIÓN dentro del Detalle de Situación
						ls_spbd = "USP_INS_DETSITUACION_PROYECTO"
						SQLCA.PKG_USP_INS_DETSITUACION_PROYECTO(ls_usuario, is_programa, ll_codigo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion, ls_po_valor_retorno, ls_po_msg_retorno)
					end if			
				
					if ls_po_msg_retorno = "OK" or ls_po_valor_retorno = "1" then
						// Ejecuta store procedure de INSERCIÓN  dentro del Detalle de Equipo
						ls_spbd = "USP_INS_DETETAPAS_PROYECTO"
						SQLCA.PKG_USP_INS_DETETAPAS_PROYECTO(ls_usuario, is_programa, ll_codigo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_codarea, ll_pi_n_codequipo, ls_po_valor_retorno, ls_po_msg_retorno)
					end if	
					//*****************************************************************************
		
			ELSE
				dw_datos.SetFocus()
				Return
			END IF
				
		ELSE
			// Recalculamos el Porcentajes del Proyecto
			wf_calcular_porcentajes_proy()						
			
			// VALIDAR DATOS DE LOS DATAWINDOW
			IF NOT parent.tab_2.event ue_pregrabar() THEN 
				RETURN	// cuando sale un error en la VALIDACIÓN de los DW  hacemos RETURN
			END IF
			
			IF MessageBox(dw_datos.title,'¿Desea guardar los datos ingresados?',Question!,YesNo!) = 1 THEN
					// Cambiar el Picture del Puntero
					SetPointer(HourGlass!)
					
					//Actualización de datos de proyectos en SAP - INI
					IF MessageBox(dw_datos.title,'¿Desea actualizar los datos del proyecto en SAP?',Question!,YesNo!,2) = 1 THEN
						IF wf_actualizar_proyecto_sap() = -1 THEN
							ROLLBACK USING SQLCA;
							SetPointer(Arrow!)
							MessageBox(dw_datos.title, "Error de actualización de datos de proyecto en SAP.", Stopsign!)		
							RETURN
						END IF
					END IF
					//Actualización de datos de proyectos en SAP - FIN	
					
					// Obtenemos los datos SAP generados en la función WF_ACTUALIZAR_PROYECTO_SAP
					dw_datos.accepttext( )
					ll_codproy_SAP = dw_datos.getitemnumber(dw_datos.GetRow(),"n_codproysap")
					ll_anio_SAP 		= dw_datos.getitemnumber(dw_datos.GetRow(),"n_aniosap")
					if isnull(ll_codproy_SAP) then 	ll_codproy_SAP = 0
					if isnull(ll_anio_SAP) then 		ll_anio_SAP = 0						
			
					// Grabamos los DWs
					If not wf_dw_grabar() then RETURN // Cuando el UPDATE en el DW es erróneo, se hace ROLLBACK 
					
					//Para guardar debe haber modificado el registro
					ll_numrowsc 	    = dw_datos.ModifiedCount()
					
					if ll_numrowsc > 0 then
						ls_spbd = "USP_UPD_PROYECTO"
						//Validar Concurrencia
						If wf_validar_concurrencia(ll_codigo)  = 0 Then 
							SetPointer(Arrow!)
						//	dw_datos.SetRedraw(True)
							Return
						End If
	
						SQLCA.PKG_USP_UPD_PROYECTO(ls_usuario, is_programa, li_pi_n_estado, ll_codigo, ls_pi_nombre_corto, ls_pi_nombre_proyecto, ls_pi_justificacion, ls_pi_descripcion, ls_pi_observacion, ls_pi_centro_gestor, ll_pi_n_nprioridad, ll_pi_n_codclasepr, ls_pi_c_cproyecto2, ld_pi_n_costoestim, ll_pi_n_cestadopry, ll_pi_financiamiento, ll_pi_n_codarea, ll_pi_n_codtipopro, ll_pi_n_unidadform, ll_pi_n_unidadejec, ll_pi_n_cnormaprio, ll_pi_n_codtipobra, ll_pi_n_codtipprog, ll_pi_n_ippmo, ll_pi_n_ippmi, ll_pi_n_iconvemvcs, ll_pi_n_codequipo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion, ll_pi_n_igpotarifa, ls_pi_c_cgpotarifa, ldt_pi_d_finicioest, ldt_pi_d_ffinest, ll_pi_n_jornadaest, ls_pi_objetivo, ll_codproy_SAP, ll_anio_SAP, ldo_n_pppssanmto,ldo_n_pppsaguasu,ldo_n_pppsmonito,ldo_n_pppsgestio, ls_c_codigopmo, ldo_n_avanceesti, ldo_n_avancereal, ldo_n_avancepf,ldo_n_avanceef,ldo_n_avancepi,ldo_n_avanceei, ls_c_dalias, ll_n_pdirectae, ll_n_pindirecte, ll_n_ptotalest, ls_c_ddesestima,ll_ordensap,ll_docfasetec,ls_po_valor_retorno, ls_po_msg_retorno) //SED-FON-127 SE AGREGO ll_ordensap,ll_docfasetec
						//********************************************************************************************
						if ls_po_msg_retorno = "OK" or ls_po_valor_retorno = "1" then
							// Validar si la SITUACIÓN seleccionada ya ha sido modificada
							ldws_situacion = dw_datos.GetItemStatus(ll_fila, 'n_csituacion', Primary!)
							if ldws_situacion = DataModified! then
								// Ejecuta store procedure de INSERCIÓN dentro del Detalle de Situación
								ls_spbd = "USP_INS_DETSITUACION_PROYECTO"
								 SQLCA.PKG_USP_INS_DETSITUACION_PROYECTO(ls_usuario, is_programa, ll_codigo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion, ls_po_valor_retorno, ls_po_msg_retorno)
							end if
						end if
						
						if ls_po_msg_retorno = "OK" or ls_po_valor_retorno = "1" then
							// Validar si el EQUIPO RESPONSABLE seleccionado ha sido modificado
							ldws_equipo = dw_datos.GetItemStatus(ll_fila, 'n_codequipo', Primary!)
							ldws_fase	 = dw_datos.GetItemStatus(ll_fila, 'n_codfasepr', Primary!)
							ldws_etapa	 = dw_datos.GetItemStatus(ll_fila, 'n_codprocpr', Primary!)
							if ldws_equipo = DataModified! or ldws_fase = DataModified! or ldws_etapa = DataModified! then
								// Ejecuta store procedure de INSERCIÓN dentro del Detalle de Equipo
								ls_spbd = "USP_INS_DETETAPAS_PROYECTO"
								SQLCA.PKG_USP_INS_DETETAPAS_PROYECTO(ls_usuario, is_programa, ll_codigo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_codarea, ll_pi_n_codequipo, ls_po_valor_retorno, ls_po_msg_retorno)
							end if
						end if
						//************************************************************************************************
					end if
			ELSE
				dw_datos.SetFocus()
				Return
			END IF		
					
		END IF
		
		if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext
		
		dw_datos.SetRedraw(False)
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			IF is_adic_modif = 'A' THEN
				ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				dw_datos.SetRedraw(True)
				MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			ELSE
				ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				dw_datos.SetRedraw(True)
				MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			END IF
			dw_datos.SetFocus()			
			Return
		END IF	
		
		TAB_2.tabpage_5.dw_contratos.resetupdate( )
		TAB_2.tabpage_6.dw_detalle_actividad.resetupdate( )
		TAB_2.tabpage_7.dw_detalle_metafisicas.resetupdate( )
		TAB_2.tabpage_8.dw_detalle_recursos.resetupdate( )
		TAB_2.tabpage_9.dw_detalle_poblacion.resetupdate( )
		TAB_2.tabpage_10.dw_detalle_financiamiento.resetupdate( )		
		TAB_2.tabpage_11.dw_detalle_convenio.resetupdate( )
//		TAB_2.tabpage_12.dw_detalle_entregable.resetupdate( )

		//----------------------------------------------------------------------
		//--------------------------- SED-FON-127 15.02.2023 ------------
		//---------------------------NUEVO CONTROL DE CAMBIO 7 -----
	     date ld_finicior
		  
		IF	ll_pi_n_codfasepr  = 1 AND 	ll_pi_n_codprocpr = 2 THEN
		  //CONSULTAR FECHA DE VIABILIDAD.
			SELECT AC.D_FINICIOR
			INTO :ld_finicior
			  FROM GPO_DACTIVIDAD AC 
			  WHERE  AC.N_ESTADO = 1 
					 and  AC.N_CPROYECTO =:ll_pi_n_cproyecto
					 and ac.N_CODFASEPR = :ll_pi_n_codfasepr
					 and ac.N_CODPROCPR = :ll_pi_n_codprocpr
		  ORDER BY AC.N_CITEMDETP DESC OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;
				
			IF Not IsNull(ld_finicior) then 
			//	ld_finicior = date('31/12/2999')
			//ELSE
				UPDATE GPO_PROYECTO
					 SET D_FVIABILIDAD = :ld_finicior
				WHERE N_CPROYECTO = :ll_pi_n_cproyecto;
			END IF	
		END IF
		//----------------------------------------------------------------------
		
		
		COMMIT USING SQLCA;
		ib_boton = true
		ib_delete_pob = FALSE
		dw_delete_poblacion.Reset( )
		SetPointer(Arrow!)
		dw_datos.SetRedraw(True)
		MessageBox(dw_datos.title,'Se grabaron los datos correctamente.', Information!)	
		
		//Para crear carpeta base del proyecto en caso no exista
		ls_carpetabase_proyecto = f_crea_carpetabase_proyecto(ll_codigo)
		
		//Refresca la información en la ventana Seguimiento de Proyecto
//		IF IsValid(w_mnto_proyectoseguimiento) = TRUE THEN  
//			//w_mnto_proyectoseguimiento.tab_mnto.tp_mnto.dw_datos.Retrieve()
//			w_mnto_proyectoseguimiento.event ue_recuperar()
//		end if
		//Refresca la información en la ventana de Proyecto
		IF IsValid(w_mnto_proyecto) = TRUE THEN 			
			 w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.Retrieve()
			IF is_adic_modif = 'M' THEN
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.scrolltorow(long(is_fila))
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.SetRow(long(is_Fila))
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.SelectRow(0,false)
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.SelectRow(long(is_fila),true)
			ELSE
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.scrolltorow(1)
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.SetRow(1)
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.SelectRow(0,false)
				w_mnto_proyecto.tab_mnto.tp_mnto.dw_datos.SelectRow(1,true)
			 END IF
		END IF

		ii_return=1	
		IF is_tipo = 'V' THEN  //si el mnto es llamado de otra ventana que no sea la que corresponda
			Close(Parent)
			return
		END IF

		IF is_adic_modif = 'A' THEN
			dw_datos.Reset()
			dw_cabecera.Reset()
			dw_sunnas.Reset()
			dw_fisico_financiero.reset( )
			tab_1.tabpage_1.dw_nombre.Reset()
			tab_1.tabpage_2.dw_justificacion.Reset()
			tab_1.tabpage_3.dw_descripcion.Reset()
			tab_1.tabpage_4.dw_observacion.Reset()
			dw_datos.InsertRow(0)
			dw_cabecera.InsertRow(0)
			dw_sunnas.InsertRow(0)	
			dw_fisico_financiero.InsertRow(0)
			dw_tot_poblacion.InsertRow(0)
			tab_1.tabpage_1.dw_nombre.InsertRow(0)
			tab_1.tabpage_2.dw_justificacion.InsertRow(0)
			tab_1.tabpage_3.dw_descripcion.InsertRow(0)
			tab_1.tabpage_4.dw_observacion.InsertRow(0)
			tab_1.selectedtab = 1
			ll_fila=dw_datos.RowCount()
			dw_datos.ScrollToRow(ll_fila)
			dw_datos.SetFocus()
			dw_check.OBJect.PMO[dw_check.GETROW()] 	= 0
			dw_check.OBJect.PMI[dw_check.GETROW()] 	= 0
			dw_check.OBJect.MVC[dw_check.GETROW()] 	= 0
			ib_boton = false
			Return
		ELSE
			dw_datos.setredraw( false)
			DW_DATOS.RETRieve(ll_pi_n_cproyecto)
			setnull(li_nulo)
			if  dw_datos.object.n_nprioridad[dw_datos.getrow()]  	= 0 then dw_datos.object.n_nprioridad[dw_datos.getrow()] = li_nulo
			if  dw_datos.object.financiamiento[dw_datos.getrow()]  	= 0 then dw_datos.object.financiamiento[dw_datos.getrow()] = li_nulo
			dw_datos.setredraw( true)
			
			if ib_insert = TRUE then
				tab_2.tabpage_6.dw_detalle_actividad.Retrieve(ll_pi_n_cproyecto)
				tab_2.tabpage_9.dw_detalle_poblacion.Retrieve(ll_pi_n_cproyecto)
//				dw_tot_poblacion.RETRIEVE(ll_pi_n_cproyecto, ll_pi_n_codclasepr)
				tab_2.tabpage_7.dw_detalle_metafisicas.Retrieve(ll_pi_n_cproyecto)	
				dw_conexiones_domiciliaria.RETRIEVE(ll_pi_n_cproyecto, ll_pi_n_codclasepr )
				tab_2.tabpage_10.dw_detalle_financiamiento.Retrieve(ll_pi_n_cproyecto)	
				tab_2.tabpage_11.dw_detalle_convenio.Retrieve(ll_pi_n_cproyecto)
				tab_2.tabpage_5.dw_contratos.Retrieve(ll_pi_n_cproyecto)	
				tab_2.tabpage_8.dw_detalle_recursos.Retrieve(ll_pi_n_cproyecto)	
			end if
			tab_2.tabpage_15.dw_detalle_situacion.Retrieve(ll_pi_n_cproyecto)	
			tab_2.tabpage_16.dw_detalle_equipo.Retrieve(ll_pi_n_cproyecto)
			TAB_2.tabpage_12.dw_detalle_informativo.Retrieve(ll_pi_n_cproyecto)
			ib_boton = false 
		END IF
		dw_datos.SetItemStatus( dw_datos.Getrow(), 0, Primary!, NotModified!)	
		// Cuando se graban los datos seteamos la variable de instancia a su valor INICIAL
		ib_insert	= FALSE	
		ib_boton = false
ELSE
	Messagebox(dw_datos.title, 'No existe registros.',exclamation!)
	Return
END IF
ib_boton = false
end event

type dw_cabecera from datawindow within w_edt_proyecto
event ue_tecla pbm_dwnprocessenter
integer x = 73
integer y = 64
integer width = 2377
integer height = 384
integer taborder = 70
string title = "Proyectos"
string dataobject = "dw_edt_proyecto_codigo"
boolean border = false
boolean livescroll = true
end type

event ue_tecla;/*
Autor		    : Heber Atalaya R.
Descripción / Objetivo : Evento Procesar Enter - Procesar la ejecución de la tecla enter cuando ésta se ejecute 
de tal manera que se ejecute el dato editado se acepte asegurando que se ejecute el evento modified.
Fecha		    : 24-08-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
hatalayar		24-08-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
send (Handle (This) , 256, 9, Long (0,0))
end event

event editchanged;Choose Case dwo.Name
	Case 'nombre_corto'
		dw_datos.object.nombre_corto[1] = data
	Case 'c_dalias'
		dw_datos.object.c_dalias[1] = data
End Choose


end event

type gb_1 from groupbox within w_edt_proyecto
integer x = 617
integer y = 1012
integer width = 878
integer height = 352
integer taborder = 190
integer textsize = -9
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 33554432
long backcolor = 553648127
string text = "Población"
end type

type gb_2 from groupbox within w_edt_proyecto
integer x = 1499
integer y = 1012
integer width = 914
integer height = 272
integer taborder = 130
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 33554432
long backcolor = 553648127
string text = "Nuevas Conexiones Domiciliarias"
end type

type dw_datos from datawindow within w_edt_proyecto
event type integer ue_dddw ( string ps_columna,  datawindowchild pdwc_object )
integer x = 2450
integer width = 2373
integer height = 1588
integer taborder = 130
string title = "Proyectos"
string dataobject = "dw_edt_proyecto_datos"
boolean border = false
end type

event type integer ue_dddw(string ps_columna, datawindowchild pdwc_object);Long		li_return, ll_nulo, ll_codigo,ll_codigo2,ll_codigo3, ll_clase
DataWindowChild ldwc_clasti

Accepttext( )
pdwc_object.SetTransObject(SQLCA)
setnull(ll_nulo)

Choose Case lower(ps_columna)
	Case 'n_codclasepr'
		pdwc_object.Retrieve()
		//This.object.n_codclasepr[getrow()] = ll_nulo
//		this.getchild('n_codtipopro',ldwc_clasti)
//		ldwc_clasti.settransobject(sqlca)
//		ldwc_clasti.retrieve()
		pdwc_object.setfilter("mid(c_abrtipopr,1,1)='" + string(il_clase) + "'")
		pdwc_object.filter()
	Case 'n_codfasepr'
		if getrow() <= 0 then
			ll_codigo = 0
		else
			ll_codigo	=this.GetItemDecimal(getrow(),'n_codclasepr')
		end if
		if isnull(ll_codigo)  or ll_codigo = 0 then
			pdwc_object.reset()
		//	This.object.n_codfasepr[this.Getrow()] = ll_nulo			
		else
			pdwc_object.retrieve(ll_codigo)
		end if

	Case 'n_codprocpr' 
		if getrow() <= 0 then
			ll_codigo 	= 0
			ll_codigo2	= 0
		else
			ll_codigo	= this.GetItemDecimal(this.getrow(),'n_codfasepr')
			ll_codigo2	= this.GetItemDecimal(this.getrow(),'n_codclasepr')
		end if
//		ll_codigo	= this.GetItemDecimal(this.getrow(),'n_codfasepr')
//		ll_codigo2	= this.GetItemDecimal(this.getrow(),'n_codclasepr')
		if isnull(ll_codigo) or ll_codigo = 0 then
			pdwc_object.reset()
		//	This.object.n_codprocpr[this.Getrow()] = ll_nulo			
		else
			pdwc_object.retrieve(ll_codigo, ll_codigo2)
		end if

	Case 'n_csituacion'
		if getrow() <= 0 then
			ll_codigo 	= 0
			ll_codigo2	= 0
			ll_codigo3	= 0
		else
			ll_codigo		= this.GetItemDecimal(this.getrow(),'n_codclasepr')
			ll_codigo2	= this.GetItemDecimal(this.getrow(),'n_codfasepr')
			ll_codigo3	= this.GetItemDecimal(this.getrow(),'n_codprocpr')
		end if
//		ll_codigo		= this.GetItemDecimal(this.getrow(),'n_codclasepr')
//		ll_codigo2	= this.GetItemDecimal(this.getrow(),'n_codfasepr')
//		ll_codigo3	= this.GetItemDecimal(this.getrow(),'n_codprocpr')
		if isnull(ll_codigo3)  or ll_codigo3 = 0 then
			pdwc_object.reset()
		//	This.object.n_csituacion[this.Getrow()] = ll_nulo	
		else
			pdwc_object.retrieve(ll_codigo, ll_codigo2, ll_codigo3)
		end if
		
	Case lower('n_codarea')
		pdwc_object.retrieve()

	Case lower('c_cgpotarifa')
		pdwc_object.retrieve()
		
	case else
		
End Choose

Return 1

end event

event constructor;/*
Descripción	: Recorre los campos del dw y carga los datachild
Argumentos	: adw_requestor: dw referencia que se desea cargar los datachild
Retorno		: 
					: cantidad de DropDownDataWindow cargados
					: -1 Error
--------------------------------------------------------------------------------------------------------------
Modificaciones
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
*/

Long					ll_rc
Long 					ll_cnt, ll_nulo
Long					ll_dddwcount
String 				ls_colname[]
DataWindowChild	ldwc_obj

This.SetTransObject(SQLCA)

// Check required references.
If IsNull(This) or Not IsValid(This) Then Return -1

// Get the current column name.
	ls_colname[1] = 'n_codclasepr'
	ls_colname[2] = 'n_codfasepr'
	ls_colname[3] = 'n_codprocpr'
	ls_colname[4] = 'n_csituacion'	
	ls_colname[5] = 'n_codarea'	
	ls_colname[6] = 'c_cgpotarifa'	
	
// Loop around all columns.
FOR ll_cnt=1 TO 6
	IF ls_colname[ll_cnt] ='n_codclasepr' OR ls_colname[ll_cnt] ='n_codfasepr' OR ls_colname[ll_cnt] ='n_codprocpr' OR ls_colname[ll_cnt] ='n_csituacion' OR ls_colname[ll_cnt] = 'n_codarea'  OR ls_colname[ll_cnt] = 'c_cgpotarifa' THEN
		// Get the Child reference.
		ll_rc = This.GetChild (ls_colname[ll_cnt], ldwc_obj) 
		If ll_rc > 0 Then
			ll_rc = This.event ue_dddw (ls_colname[ll_cnt], ldwc_obj)
			if ll_rc < 0 then return -1
			
			// Increment the DropDownDataWindow count.
			ll_dddwcount++			
		End If
	//ELSEIF ls_colname[ll_cnt] ='n_codfasepr' OR ls_colname[ll_cnt] ='n_codprocpr' OR ls_colname[ll_cnt] ='n_csituacion' THEN
		
	END IF 
NEXT 

Return ll_dddwcount
end event

event itemchanged;DataWindowChild	ldwc_obj, ldwc_clasti
Boolean	lb_actualiza_avance = False
Long		ll_clase, ll_n_codfasepr, ll_n_codprocpr, ll_n_csituacion, ll_nulo, ll_buscar, ll_x, ll_total, ll_result
Double	ldou_n_avancereal
String		ls_fase, ls_etapa
setnull(ll_nulo)

long ll_fase //--- Nuevo Control de Cambio N° 5 / SED-FON-127

			
ls_fase   			= Describe("evaluate('LookUpDisplay(n_codfasepr)', " + string(getrow()) +" )")
ls_etapa 			= Describe("evaluate('LookUpDisplay(n_codprocpr)', " + string(getrow()) +" )")
				
// Actualizar el AVANCE DE PORCENTAJE REAL
IF is_adic_modif <> 'A' THEN
	if ib_actualizar_activ = true then
		ib_actualizar_activ = false
		Choose Case dwo.Name
			Case 'n_codfasepr', 'n_codprocpr'
				ll_n_codfasepr 	= GetItemNumber(GetRow(), 'n_codfasepr')
				ll_n_codprocpr = GetItemNumber(GetRow(), 'n_codprocpr')				
				if Messagebox(Title,"Desea actualizar el  " + UPPER(tab_2.tabpage_6.dw_detalle_actividad.describe( 'n_avancereal_t.text')) + "  al 100 % " + &
									" y el ESTADO a la opción de FINALIZADO, para las Actividades correspondientes" +&
									" a la FASE: " + upper(ls_fase) +"  y/o ETAPA: " + ls_etapa, Question!, OkCancel!) = 1 then
					tab_2.SelectTab(1)
					
					ll_total =	tab_2.tabpage_6.dw_detalle_actividad.RowCount( )	
					if ll_total > 0 then
						for ll_x = 1 to ll_total
							ll_buscar = tab_2.tabpage_6.dw_detalle_actividad.find( "n_codfasepr = " + string(ll_n_codfasepr) + " and n_codprocpr = " + string(ll_n_codprocpr), ll_x, ll_total )
							if ll_buscar > 0 then
								ldou_n_avancereal = tab_2.tabpage_6.dw_detalle_actividad.Object.n_avancereal[ll_buscar]
								if isnull(ldou_n_avancereal) or ldou_n_avancereal < 100 then
									tab_2.tabpage_6.dw_detalle_actividad.Object.n_avancereal[ll_buscar] = 100
									tab_2.tabpage_6.dw_detalle_actividad.Object.n_codestado[ll_buscar] = 3
									lb_actualiza_avance = true
									ib_insert	= true
								end if
								ll_x = ll_buscar
							else
								exit
							end if
						next
						if lb_actualiza_avance = False then
							Messagebox(Title,"No se encontrrón registros en el Detalle de Actividades para ACTUALIZAR.")
						else
							Messagebox(Title,"Se Modificarón registros en el Detalle de Actividades.")
						end if
					else
						Messagebox(Title,"No se encontrrón registros en el Detalle de Actividades para ACTUALIZAR.")
					end if				
				end if	
		End Choose
	end if
END IF

This.accepttext( )
Choose Case GetcolumnName()
	Case 'n_codclasepr'
		// Obtenemos la Fase y Etapa POR DEFAULT para el PROYECTO
		ll_clase = long(data)
		il_clase = ll_clase
		// Obtenemos la 1era Etapa registrada según EL TIPO DE INVERSIÓN (clase del proyecto)
		SELECT MIN(n_codprocpr) INTO :ll_n_codprocpr FROM GPO_PROCPROYECTO 
     	WHERE N_CODCLASEPR = :ll_clase 
       	   AND N_ESTADO = 1
		USING SQLCA;
		// Obtenemos la FASE correspondiente según la ETAPA y el TIPO DE INVERSIÓN (clase del proyecto)
    		SELECT n_codfasepr INTO :ll_n_codfasepr FROM GPO_PROCPROYECTO 
     	WHERE N_CODCLASEPR = :ll_clase 
		   AND n_codprocpr = :ll_n_codprocpr
       	   AND N_ESTADO = 1
		USING SQLCA;
		// Obtenemos la SITUACIÓN según el tipo de inversión, fase y etapa
		SELECT min(n_csituacion) INTO :ll_n_csituacion FROM GPO_SITUACIONPRY 
     	WHERE 	N_CODCLASEPR = :ll_clase and
				N_CODFASEPR	 = :ll_n_codfasepr	and
				N_CODPROCPR	 = :ll_n_codprocpr	and
       	         N_ESTADO = 1
		USING SQLCA;
		
		this.object.n_codfasepr[row] = ll_n_codfasepr
		this.object.n_codprocpr[row] = ll_n_codprocpr
		this.object.n_csituacion[row] = ll_n_csituacion

		This.GetChild('n_codtipopro', ldwc_obj)
		This.event ue_dddw('n_codclasepr', ldwc_obj)		
		
		This.GetChild('n_codfasepr', ldwc_obj)
		This.event ue_dddw('n_codfasepr', ldwc_obj)
		
		This.GetChild('n_codprocpr', ldwc_obj)
		this.event ue_dddw('n_codprocpr',ldwc_obj)
		
		This.GetChild('n_csituacion', ldwc_obj)
		this.event ue_dddw('n_csituacion',ldwc_obj)
		
			//------------------------------------------------------------------
		//----------- Nuevo Control de Cambio N° 5 / SED-FON-127
		ll_fase =	dw_datos.object.n_codfasepr[dw_datos.Getrow()]
		IF ll_fase = 1 then 
			f_protegecol(dw_datos,'n_coddoctec','N','S') 
			dw_datos.settaborder('n_coddoctec',240)
		else
			f_protegecol(dw_datos,'n_coddoctec','S','S') 
			dw_datos.settaborder('n_coddoctec',0)
		end if
		//-----------------------------------------------------------------
//		IF ll_clase = 3 THEN  //MCZ 29.08.18 Si es igual a IOARR
//			this.modify("n_codtipopro.background.color = 16777215")
//			this.modify("n_codtipopro.tabsequence='25'")
//			this.setcolumn('n_codtipopro')
//		ELSE
//			this.modify("n_codtipopro.background.color = 15780518")    //RGB(192,192,192)
//			this.object.n_codtipopro[row] = 0
//			this.modify("n_codtipopro.tabsequence='0'")
//		END IF		
		 
	Case 'n_codfasepr'
		This.GetChild('n_codprocpr', ldwc_obj)
		this.event ue_dddw('n_codprocpr', ldwc_obj)
		
		This.GetChild('n_csituacion', ldwc_obj)
		this.event ue_dddw('n_csituacion',ldwc_obj)
		
		This.object.n_codprocpr[row] = ll_nulo	
		This.object.n_csituacion[row] = ll_nulo	
		
		//------------------------------------------------------------------
		//----------- Nuevo Control de Cambio N° 5 / SED-FON-127
		ll_fase =	dw_datos.object.n_codfasepr[dw_datos.Getrow()]
		IF ll_fase = 1 then 
			f_protegecol(dw_datos,'n_coddoctec','N','S') 
			dw_datos.settaborder('n_coddoctec',240)
		else
			f_protegecol(dw_datos,'n_coddoctec','S','S') 
			dw_datos.settaborder('n_coddoctec',0)
		end if
		//-----------------------------------------------------------------
	Case 'n_codprocpr'
		This.GetChild('n_csituacion', ldwc_obj)
		this.event ue_dddw('n_csituacion',ldwc_obj)
		
		This.object.n_csituacion[row] = ll_nulo 
	Case 'n_igpotarifa'
		if long(data) = 0 then	// NO
			This.object.c_cgpotarifa[row] = "" 
		end if
/* MCZ 08.03.19		
	Case 'n_cestadopry'
		if long(data) = 4 then
			this.Modify('c_ddesestima.BackGround.Color=' + string(RGB(255,255,255)))
		else
			this.Modify('c_ddesestima.BackGround.Color=' + string(RGB(191,192,191)))
			This.Object.c_ddesestima[row] =""
		end if
*/		
End Choose

end event

event buttonclicked;str_argumentos  lstr_arg

This.accepttext( )
Choose Case dwo.Name
	Case 'b_equipo'
		lstr_arg.arg_string[1] = "Buscar Equipo"
		lstr_arg.arg_string[2] = "dw_edt_proyecto_busq_equipo"
		lstr_arg.arg_string[3] = "ncodarea"
		lstr_arg.arg_string[4] = "vdescripcion"	
		lstr_arg.arg_string[5] = "cod_unidad_area"			
		lstr_arg.arg_integer[1] = 3	// Indicador de datos a recuperar
		lstr_arg.arg_long[1] 	= 0	// Indicador de parámetro de filtrado de datos
	
		openwithparm (w_bqd_general, lstr_arg )
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		
		if Isnull(This.Object.n_codequipo[Row]) or (This.Object.n_codequipo[Row]  <> long(lstr_arg.arg_string[1])) then
			dw_datos.object.n_codequipo[row] 	= long(lstr_arg.arg_string[1])
			dw_datos.object.equipo[row] 			= lstr_arg.arg_string[2]
			dw_datos.object.n_codarea[row] 		= long(lstr_arg.arg_string[3]) 	// Código área sera igual al correspondiente código unidad de la tabla gpo_unidades
		end if
         dw_datos.SetFocus()
End Choose
end event

event editchanged;Date	ld_ini, ld_fin, ld_ini_old, ld_fn_old
Long	ll_plazo_jecucion

ld_ini_old = This.GetItemDate(GetRow(), 'd_finicioest', Primary!, TRUE )
ld_fn_old = This.GetItemDate(GetRow(), 'd_ffinest', Primary!, TRUE )
AcceptText()
ld_ini	= Object.d_finicioest[row]
ld_fin	= object.d_ffinest[row]

Choose Case dwo.name
	Case 'n_costoestim'
	//	object.n_costoestim[row] = abs(dec(data)) // decimal
	Case 'd_finicioest'
		if  date('2999-12-31') = date(ld_ini) and date('2999-12-31') = date(ld_fin) then 
				ll_plazo_jecucion = 0
		else
			if date(data) > ld_fin then
				Messagebox(dw_datos.title, "La Fecha Inicio del proyecto no puede ser mayor a la Fecha Fin del proyecto." )
				This.SetItem( row, 'd_finicioest', ld_ini_old)
				SetColumn('d_finicioest')
				return
			end if
			ll_plazo_jecucion = DaysAfter( ld_ini, ld_fin)
			ll_plazo_jecucion	=	ll_plazo_jecucion + 1
			
		end if	
		Object.n_jornadaest[row] = ll_plazo_jecucion
	Case 'd_ffinest'
		if  date('2999-12-31') = date(ld_ini) and date('2999-12-31') = date(ld_fin) then 
				ll_plazo_jecucion = 0
		else
			if date(data) < ld_ini then
				Messagebox(dw_datos.title, "La Fecha Fin del proyecto no puede ser menor a la Fecha Inicio del proyecto." )
				This.SetItem( row, 'd_ffinest', ld_fn_old)
				SetColumn('d_ffinest')
				return
			else				
				ll_plazo_jecucion = DaysAfter( ld_ini, ld_fin)
				ll_plazo_jecucion = ll_plazo_jecucion + 1
			end if
		end if		
		Object.n_jornadaest[row] = ll_plazo_jecucion
End Choose

end event

type gb_3 from groupbox within w_edt_proyecto
integer x = 1499
integer y = 1288
integer width = 914
integer height = 220
integer taborder = 180
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 33554432
long backcolor = 15780518
string text = "Fecha Viabilidad del Proyecto"
borderstyle borderstyle = styleraised!
end type

