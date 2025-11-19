$PBExportHeader$w_edt_proyecto_tercero.srw
$PBExportComments$Actualización de la tabla de SUCURSALES
forward
global type w_edt_proyecto_tercero from w_base_main
end type
type tab_1 from tab within w_edt_proyecto_tercero
end type
type tabpage_1 from userobject within tab_1
end type
type dw_detalle_poblacion from datawindow within tabpage_1
end type
type tabpage_1 from userobject within tab_1
dw_detalle_poblacion dw_detalle_poblacion
end type
type tabpage_3 from userobject within tab_1
end type
type dw_documentos_adj from datawindow within tabpage_3
end type
type tabpage_3 from userobject within tab_1
dw_documentos_adj dw_documentos_adj
end type
type tab_1 from tab within w_edt_proyecto_tercero
tabpage_1 tabpage_1
tabpage_3 tabpage_3
end type
type pb_salir from picturebutton within w_edt_proyecto_tercero
end type
type pb_grabar from picturebutton within w_edt_proyecto_tercero
end type
type dw_datos from datawindow within w_edt_proyecto_tercero
end type
end forward

global type w_edt_proyecto_tercero from w_base_main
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
tab_1 tab_1
pb_salir pb_salir
pb_grabar pb_grabar
dw_datos dw_datos
end type
global w_edt_proyecto_tercero w_edt_proyecto_tercero

type prototypes
//CLASE DE PROYECTO
//subroutine PKG_USP_INS_CLASEPROYECTO(string pi_a_usucre, date pi_a_feccre, string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref long po_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_CLASEPROYECTO"
//subroutine PKG_USP_UPD_CLASEPROYECTO(string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_CLASEPROYECTO"
//subroutine PKG_USP_DEL_CLASEPROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_CLASEPROYECTO"
//
end prototypes

type variables
Integer 	ii_return
String 	is_adic_modif, is_tipo, is_fila, is_programa, is_c_depto, is_c_provincia, is_ruta, is_ruta_prop
Long		il_codigo_proyecto, il_n_depto, il_n_provincia
Long		il_tamaño_tab, il_tamaño_win
Boolean	ib_insert = false	//	indicador de registro insertado
Boolean	ib_close = false
Boolean	ib_actualizar_activ = true, ib_boton = false //controlar el cerrar (X) de la ventana

datastore ids_proyecto, ids_poblac, ids_adj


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
public function integer wf_habilitar_campos ()
public function integer wf_obtener_datosaprobador (integer an_codigo, ref string as_usua_aprobador, ref date ad_fech_aprobador)
end prototypes

public function integer wf_validar_cambios ();integer           li_rpta
dwitemstatus ldws_status

dw_datos.accepttext()
ldws_status = dw_datos.getitemstatus(1 , 0, primary!)
If ldws_status = newmodified! Then
	li_rpta = Messagebox(dw_datos.title, 'Esta ingresando un nuevo registro.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
	If li_rpta = 1 then
		return 1
	End If
ElseIf ldws_status = datamodified! Then
	li_rpta = Messagebox(dw_datos.title, 'El registro ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
	If li_rpta = 1 then
		return 1
	End If
elseif wf_object_modificados_tab() = true THEN
	li_rpta = Messagebox(dw_datos.title, 'El registro ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
	If li_rpta = 1 then
		return 1
	End If
Elseif ldws_status = new! or ldws_status = notmodified! Then
	return 1
End If

return 0
end function

public function integer wf_validar_campos ();//*SED-FON-127 19.01.2023*

String   ls_valor, ls_dato
Long	  ll_registro, ll_dato, ll_i
Date	  ld_rec_obra, ld_rec_exp
dec	  ldc_dato

dw_datos.accepttext()
tab_1.tabpage_1.dw_detalle_poblacion.accepttext()
tab_1.tabpage_3.dw_documentos_adj.accepttext()
ll_registro = dw_datos.getrow()

if dw_datos.object.v_proc_obra[1] = 'T' then
	//Nombre de Obra
	ls_dato = dw_datos.GetItemString(ll_registro, 'c_abreviatur')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar un Nombre de Obra.', Exclamation!)
		dw_datos.SetFocus()
		dw_datos.SetColumn('c_abreviatur')
		Return 0
	END IF
	//Validar Caracter Especial
	ls_valor = f_val_caracter_mnto(ls_dato)
	If len(trim(ls_valor)) > 0 or isnull(ls_valor) then
		dw_datos.Object.c_abreviatur[ll_registro] = ls_valor
		ls_dato = ls_valor
	ElseIf ls_valor = '' then
		dw_datos.SetFocus()
		dw_datos.setcolumn("c_abreviatur")
		Return 0
	End If

	//Descripción
	ls_dato = dw_datos.GetItemString(ll_registro, 'c_dproyecto')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar la Descripción de la Obra.', Exclamation!)
		dw_datos.setfocus()
		dw_datos.SetColumn('c_dproyecto')
		Return 0
	END IF
	//Validar Caracter Especial
	ls_valor = f_val_caracter_mnto(ls_dato)
	If len(trim(ls_valor)) > 0 or isnull(ls_valor) then
		dw_datos.Object.c_dproyecto[ll_registro] = ls_valor
		ls_dato = ls_valor
	ElseIf ls_valor = '' then
		dw_datos.SetFocus()
		dw_datos.setcolumn("c_dproyecto")
		Return 0
	End If
end if	

//Tipo de Habilitación
ls_dato = dw_datos.GetItemString(ll_registro, 'v_cod_habilit')
IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
	MessageBox(dw_datos.title, 'Debe ingresar Tipo de Habilitación.', Exclamation!)
	dw_datos.setfocus()
	dw_datos.SetColumn('v_cod_habilit')
	Return 0
END IF

//Tipo de Obra
ll_dato = dw_datos.GetItemNumber(ll_registro, 'n_cod_tobraterc')
IF IsNull(ll_dato) or ll_dato = 0 THEN
	MessageBox(dw_datos.title, 'Debe ingresar Tipo de Obra.', Exclamation!)
	dw_datos.SetFocus()
	dw_datos.SetColumn('n_cod_tobraterc')
	Return 0
END IF
		
//Fecha de recepcion de obra
ld_rec_obra = Date(dw_datos.Object.d_frecobra[ll_registro])
IF ld_rec_obra = Date('01-01-1900') or  ld_rec_obra = Date('1900-01-01') or ld_rec_obra = date('31-12-2999') or ld_rec_obra = date('2999-12-31') or isnull(ld_rec_obra) THEN
	Messagebox(dw_datos.title, "La Fecha de recepción de obra es inválida." )
	dw_datos.SetFocus()
	dw_datos.SetColumn('d_frecobra')
	return 0
END IF

//Fecha de recepcion de expediente
ld_rec_exp = Date(dw_datos.object.d_frecexp[ll_registro])
IF ld_rec_exp = Date('01-01-1900') or  ld_rec_exp = Date('1900-01-01') or ld_rec_exp = date('31-12-2999') or ld_rec_exp = date('2999-12-31') or isnull(ld_rec_exp) THEN
	Messagebox(dw_datos.title, "La Fecha de recepción de expediente es inválida." )
	dw_datos.SetFocus()
	dw_datos.SetColumn('d_frecexp')
	return 0
END IF

//Tipo Servicio
ll_dato = dw_datos.GetItemNumber(ll_registro, 'n_tipored')
IF IsNull(ll_dato) or ll_dato = 0 THEN
	MessageBox(dw_datos.title, 'Debe ingresar Tipo de Servicio.', Exclamation!)
	dw_datos.SetFocus()
	dw_datos.SetColumn('n_tipored')	
	Return 0
END IF

if dw_datos.object.v_proc_obra[1] = 'T' then
	//Equipo
	ls_dato = dw_datos.GetItemString(ll_registro, 'equipo')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar Equipo.', Exclamation!)
		dw_datos.setfocus()
		dw_datos.SetColumn('equipo')
		Return 0
	end if
	//Inspector
		ls_dato = dw_datos.GetItemString(ll_registro, 'inspector')
		IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
			MessageBox(dw_datos.title, 'Debe ingresar Inspector.', Exclamation!)
			dw_datos.setfocus()
			dw_datos.SetColumn('inspector')
			Return 0
		END IF
	
else	
////	Contratista
//		ls_dato = dw_datos.GetItemString(ll_registro, 'contratista')
//		IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
//			MessageBox(dw_datos.title, 'Debe ingresar Contratista.', Exclamation!)
//			dw_datos.setfocus()
//			dw_datos.SetColumn('contratista')
//			Return 0
//		END IF
	
	
end if	

if dw_datos.GetItemString(ll_registro, 'v_proc_obra') = 'P' then
	//Contrato
	ls_dato = dw_datos.GetItemString(ll_registro, 'v_nro_cont_obra')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar N° Contrato.', Exclamation!)
		dw_datos.setfocus()
		dw_datos.SetColumn('v_nro_cont_obra')
		Return 0
	END IF

	//Proceso Selección
	ls_dato = dw_datos.GetItemString(ll_registro, 'v_nro_proc_sel')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar N° Proceso Selección.', Exclamation!)
		dw_datos.setfocus()
		dw_datos.SetColumn('v_nro_proc_sel')
		Return 0
	END IF
end if

//Proyecto GIS
ls_dato = dw_datos.GetItemString(ll_registro, 'v_cod_gis')
IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
	MessageBox(dw_datos.title, 'Debe ingresar N° Proyecto GIS.', Exclamation!)
	dw_datos.setfocus()
	dw_datos.SetColumn('v_cod_gis')
	Return 0
END IF

for ll_i = 1 to tab_1.tabpage_1.dw_detalle_poblacion.rowcount()
	//Distritos
	ls_dato = tab_1.tabpage_1.dw_detalle_poblacion.GetItemString(ll_i, 'distrito')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar Distrito.', Exclamation!)
		tab_1.setfocus()
		tab_1.selectedtab = 1
		tab_1.tabpage_1.dw_detalle_poblacion.setfocus()
		tab_1.tabpage_1.dw_detalle_poblacion.SetColumn('distrito')
		tab_1.tabpage_1.dw_detalle_poblacion.SetRow(ll_i)
		Return 0
	END IF
	
	//Habilitación Urbana
	ls_dato = tab_1.tabpage_1.dw_detalle_poblacion.GetItemString(ll_i, 'c_lochaburba')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar Habilitación Urbana para el distrito seleccionado.', Exclamation!)
		tab_1.setfocus()
		tab_1.selectedtab = 1
		tab_1.tabpage_1.dw_detalle_poblacion.setfocus()
		tab_1.tabpage_1.dw_detalle_poblacion.SetColumn('c_lochaburba')
		tab_1.tabpage_1.dw_detalle_poblacion.SetRow(ll_i)
		Return 0
	END IF
	
	//N° lote
	ll_dato =  tab_1.tabpage_1.dw_detalle_poblacion.GetItemNumber(ll_i, 'n_loteurba')
	IF IsNull(ll_dato) or ll_dato = 0 THEN
		MessageBox(dw_datos.title, 'Debe ingresar Lotes para el distrito seleccionado.', Exclamation!)
		tab_1.setfocus()
		tab_1.selectedtab = 1
		tab_1.tabpage_1.dw_detalle_poblacion.setfocus()
		tab_1.tabpage_1.dw_detalle_poblacion.SetColumn('n_loteurba')
		tab_1.tabpage_1.dw_detalle_poblacion.SetRow(ll_i)
		Return 0
	END IF
next

for ll_i = 1 to tab_1.tabpage_3.dw_documentos_adj.rowcount()
	//tipo de documento adjunto
	ll_dato =  tab_1.tabpage_3.dw_documentos_adj.GetItemNumber(ll_i, 'n_ctipodocco')
	IF IsNull(ll_dato) or ll_dato = 0 THEN
		MessageBox(dw_datos.title, 'Debe ingresar Tipo Documento Adjunto.', Exclamation!)
		tab_1.setfocus()
		tab_1.selectedtab = 3
		tab_1.tabpage_3.dw_documentos_adj.setfocus()
		tab_1.tabpage_3.dw_documentos_adj.SetColumn('n_ctipodocco')
		tab_1.tabpage_3.dw_documentos_adj.SetRow(ll_i)
		Return 0
	END IF
	
	ls_dato = tab_1.tabpage_3.dw_documentos_adj.GetItemString(ll_i, 'c_desfileadj')
	IF IsNull(ls_dato) or trim(ls_dato) = "" THEN
		MessageBox(dw_datos.title, 'Debe ingresar Nombre Adjunto.', Exclamation!)
		tab_1.setfocus()
		tab_1.selectedtab = 3
		tab_1.tabpage_3.dw_documentos_adj.setfocus()
		tab_1.tabpage_3.dw_documentos_adj.SetColumn('c_desfileadj')
		tab_1.tabpage_3.dw_documentos_adj.SetRow(ll_i)
		Return 0
	END IF
next

Return 1
end function

public function integer wf_validar_duplicidad (long pl_codigo, string ps_descripcion);integer indicador

SELECT count(*)
INTO      :indicador
FROM    gpo_proyecto_terc
WHERE c_abreviatur = :ps_descripcion
AND       n_estado in (0, 1)
AND       N_CODEXP <> :pl_codigo
USING SQLCA;

IF NOT ISNULL(indicador) THEN
	RETURN indicador;
ELSE
	RETURN 0;
END IF
end function

public function integer wf_validar_concurrencia (long pl_codigo);Datetime ldt_fecmod
Integer 	li_indicador
String		ls_programa

SELECT a_fecmod, A_NOMPRG
INTO      :ldt_fecmod, :ls_programa
FROM    GPO_PROYECTO_TERC
WHERE n_codexp = :pl_codigo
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

public function boolean wf_object_modificados_tab ();//Long			 ll_fila_tab, ll_fila_tabpage
//UserObject	 luo_obj
//DataWindow	 ldw_object
//
//if UpperBound(tab_1.Control) > 0  then
//	for ll_fila_tab = 1 to UpperBound(tab_1.Control)
//		luo_obj = tab_1.Control[ll_fila_tab]
//		if luo_obj.visible = FALSE then continue
//		for ll_fila_tabpage = 1 to UpperBound(luo_obj.control)
//			IF luo_obj.control[ll_fila_tabpage].TypeOf() = DataWindow! THEN
//				if luo_obj.Control[ll_fila_tabpage].ClassName() <> 'dw_detalle_informativo' then
//					ldw_object = luo_obj.control[ll_fila_tabpage]
//					ldw_object.accepttext()
//					IF ldw_object.ModifiedCount() > 0 or ib_insert THEN
//						return true
//					END IF
//				end if
//			END IF
//		next
//	next
//end if

RETURN FALSE
end function

public function boolean wf_dw_grabar ();//integer		li_i, li_i2
//UserObject   luo_tabpage, luo_object
//DataWindow ldw_objec
//
//FOR li_i = 1 TO UPPERBOUND(tab_1.control)	
//	luo_tabpage	= tab_1.control[li_i]
//	IF NOT (luo_tabpage.visible) THEN CONTINUE
//	for li_i2 = 1 to UpperBound(luo_tabpage.Control)
//		if luo_tabpage.Control[li_i2].TypeOf() = DataWindow! then			
//			if luo_tabpage.Control[li_i2].ClassName() <> 'dw_detalle_informativo' then
//				IF luo_tabpage.Control[li_i2].ClassName() = 'dw_detalle_poblacion' then // Se adiciona esta opción ya que el DW DE POBLACION es un DW AGRUPADO
//			ELSE
//					ldw_objec = luo_tabpage.Control[li_i2]
//					ldw_objec.accepttext()
//					if ldw_objec.modifiedCount() = 0 and ldw_objec.DeletedCount() = 0 then CONTINUE
//					if NOT ldw_objec. Dynamic event ue_grabar() then
//						RETURN FALSE
//					end if
//				END IF
//			end if
//		end if
//	next
//NEXT

RETURN TRUE
end function

public function integer wf_actualizar_proyecto_sap ();//Long ll_anio, ll_maxcodproy, ll_newcodproy, ll_maxcodproydb, ll_row1, ll_codproy, ll_codarea
//Integer li_cantconfperiodo, li_rsw1, li_rsw2, li_rsw3 
//String ls_mandante, ls_nomproyecto, ls_nomproyecto1, ls_nomproyectosap, ls_nomproyecto2, ls_desproyecto, ls_desproyecto1, ls_desproyecto2, ls_desproyecto3
//String ls_objproyecto, ls_objproyecto1, ls_objproyecto2
//String ls_codarea, ls_coddeptmto, ls_codprov, ls_coddist, ls_region, ls_zona, ls_sector
//Decimal lde_importeinvsoles
//Long ll_coddeptmto, ll_codprov, ll_coddist, ll_mandante, ll_codproySAP, ll_anioSAP, ll_version
//
//dw_datos.accepttext( )
//
//ll_anio = integer(String(Today(), "yyyy"))
//ls_mandante = ProfileString('ngspo.ini','Database','Mandante','')
//ls_codarea = String(dw_datos.getitemnumber(1, "n_codequipo"))
//ls_nomproyecto = TRIM(dw_datos.getitemstring(1, "c_abreviatur"))
//ls_desproyecto = TRIM(dw_datos.getitemstring(1, "c_dproyecto"))
//ls_objproyecto = ''
//lde_importeinvsoles = 0
//ll_mandante = long(ls_mandante)
//
//ll_codproySAP = dw_datos.getitemnumber(1, "n_codproysap")
//ll_anioSAP = dw_datos.getitemnumber(1, "n_aniosap")
//IF ISNULL(ll_codproySAP) THEN ll_codproySAP = 0
//IF ISNULL(ll_anioSAP) THEN ll_anioSAP = 0
//
//IF tab_1.tabpage_1.dw_detalle_poblacion.rowcount() > 0 THEN
//	ll_coddeptmto = tab_1.tabpage_1.dw_detalle_poblacion.getitemnumber(1, "n_depto")
//	ll_codprov = tab_1.tabpage_1.dw_detalle_poblacion.getitemnumber(1, "n_provincia")
//	ll_coddist = tab_1.tabpage_1.dw_detalle_poblacion.getitemnumber(1, "n_distrito")
//	ls_region = " "
//	ls_zona = " "
//	ls_sector = " "	
//	SELECT DEP.c_deptocus INTO :ls_coddeptmto FROM GPO_DEPARTAMENTO DEP WHERE DEP.N_DEPTO = :ll_coddeptmto USING SQLCA;
//	SELECT SUBSTR(PRO.c_provcus,3,2) INTO :ls_codprov FROM GPO_PROVINCIA PRO WHERE PRO.N_PROVINCIA = :ll_codprov USING SQLCA;
//     SELECT SUBSTR(D.c_distcus,5,2) INTO :ls_coddist FROM GPO_DISTRITO D WHERE D.N_DISTRITO = :ll_coddist USING SQLCA;
//	IF ISNULL(ls_coddeptmto) OR LEN(ls_coddeptmto) = 0 THEN ls_coddeptmto = " "
//	IF ISNULL(ls_codprov) OR LEN(ls_codprov) = 0 THEN ls_codprov = " "
//	IF ISNULL(ls_coddist) OR LEN(ls_coddist) = 0 THEN ls_coddist = " "
//ELSE
//	ls_coddeptmto = " "
//	ls_codprov = " "
//	ls_coddist = " "
//	ls_region = " "
//	ls_zona = " "
//	ls_sector = 	" "
//END IF
//
//IF LEN(ls_nomproyecto) > 70 THEN
//	ls_nomproyecto1 = LEFT(ls_nomproyecto, 70)
//	ls_nomproyecto2 = LEFT(RIGHT(ls_nomproyecto,LEN(ls_nomproyecto) - 70), 70)
//ELSE
//	ls_nomproyecto1 = ls_nomproyecto
//	ls_nomproyecto2 = " "
//END IF
//IF ISNULL(ls_nomproyecto1) OR LEN(ls_nomproyecto1) = 0 THEN ls_nomproyecto1 = " " 
//IF ISNULL(ls_nomproyecto2) OR LEN(ls_nomproyecto2) = 0 THEN ls_nomproyecto2 = " " 
//
//IF LEN(ls_desproyecto) > 70 THEN
//	ls_desproyecto1 = LEFT(ls_desproyecto, 70)
//	ls_desproyecto2 = RIGHT(ls_desproyecto, LEN(ls_desproyecto) - 70)
//	IF LEN(ls_desproyecto2) > 70 THEN
//		ls_desproyecto3 = LEFT(RIGHT(ls_desproyecto2, LEN(ls_desproyecto2) - 70), 70)
//		ls_desproyecto2 = LEFT(ls_desproyecto2, 70)
//	ELSE
//		ls_desproyecto3 = " "
//	END IF
//ELSE
//	ls_desproyecto1 = ls_desproyecto
//	ls_desproyecto2 = " "
//	ls_desproyecto3 = " "
//END IF
//IF ISNULL(ls_desproyecto1) OR LEN(ls_desproyecto1) = 0 THEN ls_desproyecto1 = " "
//IF ISNULL(ls_desproyecto2) OR LEN(ls_desproyecto2) = 0 THEN ls_desproyecto2 = " "
//IF ISNULL(ls_desproyecto3) OR LEN(ls_desproyecto3) = 0 THEN ls_desproyecto3 = " "
//
//IF LEN(ls_objproyecto) > 70 THEN
//	ls_objproyecto1 = LEFT(ls_objproyecto, 70)
//	ls_objproyecto2 = LEFT(RIGHT(ls_objproyecto,LEN(ls_objproyecto) - 70), 70)
//ELSE
//	ls_objproyecto1 = ls_objproyecto
//	ls_objproyecto2 = " "
//END IF
//IF ISNULL(ls_objproyecto1) OR LEN(ls_objproyecto1) = 0 THEN ls_objproyecto1 = " "
//IF ISNULL(ls_objproyecto2) OR LEN(ls_objproyecto2) = 0 THEN ls_objproyecto2 = " "
//
//IF is_adic_modif = 'A' OR (ll_codproySAP = 0 AND ll_anioSAP = 0) THEN
//	ls_nomproyectosap = LEFT(ls_nomproyecto, 140)
//	//Verificando x nombre de proyecto que no exista en SAP.
//	SELECT COUNT(NROPROY)
//	INTO :li_rsw3
//	FROM Z4FICNAM@sini
//	WHERE TRIM(NOMPROY || NOMPROY2) = :ls_nomproyectosap
//	USING SQLCA;
//	
//	IF li_rsw3 > 0 THEN
//		RETURN 1
//	END IF
//	
//	SELECT COUNT(NROPROY)
//	INTO :li_cantconfperiodo
//	FROM Z4INVVERS@sini
//	WHERE PERIODO = :ll_anio
//	//AND VERSION = 1
//	AND SELVERS = 'X'
//	USING SQLCA;
//	
//	IF ISNULL(li_cantconfperiodo) THEN li_cantconfperiodo = 0
//	
//	IF (li_cantconfperiodo = 0) THEN
//		MessageBox(dw_datos.title, 'No existe configuración de periodo para el año que intenta utilizar.', Exclamation!)
//		RETURN -1
//	END IF
//
//	//Obteniendo el periodo actual activo
//	SELECT VERSION
//	INTO :ll_version
//	FROM Z4INVVERS@sini
//	WHERE MANDT = :ls_mandante
//	AND PERIODO = :ll_anio
//	AND SELVERS = 'X'
//	USING SQLCA;
//	
//	//Obteniendo el último codigo actualizado según el contador
//	SELECT NROPROY
//	INTO :ll_maxcodproy
//	FROM Z4INVVERS@sini
//	WHERE PERIODO = :ll_anio
//	AND VERSION = :ll_version
//	USING SQLCA;
//	
//	ll_newcodproy = ll_maxcodproy + 1
//	
//	//Verificando que el nuevo código no se haya usado ya.
//	SELECT COUNT(NROPROY)
//	INTO :li_rsw1
//	FROM Z4FICNAM@sini
//	WHERE ANOPROY = :ll_anio
//	AND NROPROY = :ll_newcodproy
//	USING SQLCA;
//	
//	IF ISNULL(li_rsw1) THEN li_rsw1 = 0
//	
//	IF li_rsw1 > 0 THEN //En caso el nuevo código ya esté siendo usado se debe de buscar un código siguiente sin utilizar
//	
//		SELECT MAX(NROPROY)
//		INTO :ll_maxcodproydb
//		FROM Z4FICNAM@sini
//		WHERE ANOPROY = :ll_anio
//		USING SQLCA;
//		
//		ll_newcodproy = 0
//		FOR ll_row1 = 1 TO ll_maxcodproydb
//			
//			SELECT COUNT(NROPROY)
//			INTO :li_rsw2
//			FROM Z4FICNAM@sini
//			WHERE ANOPROY = :ll_anio
//			AND NROPROY = :ll_row1
//			USING SQLCA;
//			
//			IF ISNULL(li_rsw2) THEN li_rsw2 = 0
//			IF li_rsw2 = 0 THEN
//				ll_newcodproy = ll_row1
//				EXIT
//			END IF
//		NEXT
//		IF (ISNULL(ll_newcodproy) OR ll_newcodproy = 0) THEN
//			ll_newcodproy = ll_maxcodproydb + 1
//		END IF
//	END IF
//	
//	IF (ISNULL(ll_newcodproy) OR ll_newcodproy = 0) THEN
//		MessageBox(dw_datos.title, 'No fue posible generar el código SAP para el proyecto.', Exclamation!)
//		RETURN -1
//	END IF
//
//	INSERT INTO Z4FICNAM@SINI
//	(MANDT,
//	ANOPROY,
//	NROPROY,
//	VERSION,
//	FICTR,
//	NOMPROY,
//	NOMPROY2,
//	DESPROY,
//	DESPROY2,
//	DESPROY3,
//	OBJFINA,
//	OBJSOCA,
//	OBJSOCA2,
//	OBJSOCO,
//	OBJSOPOB,
//	INVSOLS,
//	DPTO,
//	PROV,
//	DIST,
//	REGION,
//	ZONA,
//	SECTOR)
//	VALUES
//	(:ll_mandante,
//	:ll_anio,
//	:ll_newcodproy,
//	0,
//	:ls_codarea,
//	:ls_nomproyecto1,
//	:ls_nomproyecto2,
//	:ls_desproyecto1,
//	:ls_desproyecto2,
//	:ls_desproyecto3,
//	' ',
//	:ls_objproyecto1,
//	:ls_objproyecto2,
//	' ',
//	0,
//	:lde_importeinvsoles,
//	:ls_coddeptmto,
//	:ls_codprov,
//	:ls_coddist,
//	:ls_region,
//	:ls_zona,
//	:ls_sector
//	)
//	USING SQLCA;
//	
//	IF SQLCA.SQLCode <> 0 THEN RETURN -1
//	
//	dw_datos.setitem(1, "n_codproysap", ll_newcodproy)
//	dw_datos.setitem(1, "n_aniosap", ll_anio)
//	
//	UPDATE Z4FICNAM@SINI
//	SET NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY, '0000')))
//	WHERE MANDT = :ll_mandante
//	AND ANOPROY = :ll_anio
//	AND NROPROY = :ll_newcodproy
//	AND VERSION = 0
//	USING SQLCA;
//	
//	IF SQLCA.SQLCode <> 0 THEN RETURN -1
//		UPDATE Z4INVVERS@sini
//		SET NROPROY = :ll_newcodproy
//		WHERE PERIODO = :ll_anio
//		AND VERSION = :ll_version
//		USING SQLCA;
//		
//		IF SQLCA.SQLCode <> 0 THEN RETURN -1
//		
//		UPDATE Z4INVVERS@sini
//		SET NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY,'0000')))
//		WHERE PERIODO = :ll_anio
//		AND VERSION = :ll_version
//		USING SQLCA;
//	
//	IF SQLCA.SQLCode <> 0 THEN RETURN -1
//ELSE
//	ll_codproy = dw_datos.getitemnumber(1, "n_codproysap")
//	ll_anio = dw_datos.getitemnumber(1, "n_aniosap")
//	
//	//Obteniendo el periodo actual activo
//	SELECT VERSION
//	INTO :ll_version
//	FROM Z4INVVERS@sini
//	WHERE MANDT = :ls_mandante
//	AND PERIODO = :ll_anio
//	AND SELVERS = 'X'
//	USING SQLCA;
//	
//	UPDATE Z4FICNAM@sini
//	SET
//	NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY, '0000'))),
//	FICTR = :ls_codarea,
//	NOMPROY = :ls_nomproyecto1,
//	NOMPROY2 = :ls_nomproyecto2,
//	DESPROY = :ls_desproyecto1,
//	DESPROY2 = :ls_desproyecto2,
//	DESPROY3 = :ls_desproyecto3,
//	OBJSOCA = :ls_objproyecto1,
//	OBJSOCA2 = :ls_objproyecto2,
//	INVSOLS = :lde_importeinvsoles,
//	DPTO = :ls_coddeptmto,
//	PROV = :ls_codprov,
//	DIST = :ls_coddist,
//	REGION = :ls_region,
//	ZONA = :ls_zona,
//	SECTOR 	= :ls_sector
//	WHERE MANDT = :ll_mandante
//	AND ANOPROY = :ll_anio
//	AND NROPROY = :ll_codproy
//	AND VERSION = 0
//	USING SQLCA;	
//	IF SQLCA.SQLCode <> 0 THEN RETURN -1
//	
//	UPDATE Z4INVVERS@sini
//	SET NROPROY = RTRIM(LTRIM(TO_CHAR(NROPROY, '0000')))
//	WHERE PERIODO = :ll_anio
//	AND VERSION = :ll_version
//	USING SQLCA;
//	
//	IF SQLCA.SQLCode <> 0 THEN RETURN -1
//END IF

RETURN 1
end function

public function integer wf_actualizar_proyecto_nsgpo ();//Long 		ll_anio, ll_maxcodproy, ll_newcodproy, ll_maxcodproydb, ll_row1, ll_codproy, ll_codarea
//Integer 	li_cantconfperiodo, li_rsw1, li_rsw2
//String 	ls_mandante, ls_nomproyecto, ls_nomproyecto1, ls_nomproyecto2, ls_desproyecto, ls_desproyecto1, ls_desproyecto2, ls_desproyecto3
//String 	ls_objproyecto, ls_objproyecto1, ls_objproyecto2, ls_centrogestor
//String 	ls_codarea, ls_coddeptmto, ls_codprov, ls_coddist, ls_region, ls_zona, ls_sector
//Decimal 	lde_importeinvsoles
//Long 		ll_coddeptmto, ll_codprov, ll_coddist, ll_countp, ll_periodo, ll_version
//
//ls_mandante = ProfileString('ngspo.ini', 'Database', 'Mandante', '')
////ls_centrogestor = TRIM(dw_datos.getitemstring(1, "centro_gestor"))
//ls_centrogestor = TRIM(dw_datos.getitemstring(1, "c_cproyecto"))
//ll_anio = integer(String(Today(), "yyyy"))
//ll_codproy = dw_datos.getitemnumber(1, "n_cproyecto")
//
//IF ISNULL(ls_centrogestor) OR LEN(ls_centrogestor) = 0 THEN
//	dw_datos.setitem(1, "n_codproysap", 0)
//	dw_datos.setitem(1, "n_aniosap", 0)	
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
//	 MessageBox(dw_datos.title, 'Ya existe un proyecto con el centro gestor indicado. Por favor verificar no pueden existir dos o más proyectos con el mismo código de centro gestor SAP.', Exclamation!)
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

RETURN 1
end function

public function integer wf_habilitar_campos ();return 1
end function

public function integer wf_obtener_datosaprobador (integer an_codigo, ref string as_usua_aprobador, ref date ad_fech_aprobador);date ld_dfecaprobacion
string ls_vusuaprobador
int ln_count

select count(*)
into :ln_count
from gpo_proyecto_terc 
where n_codexp = :an_codigo;

if ln_count = 1  then 
	select vusuaprobador, dfecaprobacion 
	into :ls_vusuaprobador, :ld_dfecaprobacion
	from gpo_proyecto_terc 
	where n_codexp = :an_codigo;
	
	as_usua_aprobador = ls_vusuaprobador
	ad_fech_aprobador  = ld_dfecaprobacion

	return 1
else
	return 0

end if
end function

on w_edt_proyecto_tercero.create
int iCurrent
call super::create
this.tab_1=create tab_1
this.pb_salir=create pb_salir
this.pb_grabar=create pb_grabar
this.dw_datos=create dw_datos
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.tab_1
this.Control[iCurrent+2]=this.pb_salir
this.Control[iCurrent+3]=this.pb_grabar
this.Control[iCurrent+4]=this.dw_datos
end on

on w_edt_proyecto_tercero.destroy
call super::destroy
destroy(this.tab_1)
destroy(this.pb_salir)
destroy(this.pb_grabar)
destroy(this.dw_datos)
end on

event open;/*-----------------------------------------------------------------------------------------------------------
Autor		    				: Canvia
Descripción / Objetivo : Permitir registrar obras de terceros
Fecha		    				: 16.01.19
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
canvia          16.01.19		    Versión inicial
cayauja		 20.03.23			SED-FON-127 (RSIS01,RSIS02,RSIS03,RSIS08,,RSIS11,RSIS12,RSIS16,RSIS20)
--------------------------------------------------------------------------------------------------------------*/

Long  ll_row, ll_Height, ll_Width, ll_tot, ll_ins
string ls_proced , ls_cod_area , ls_flg_aprob
string ls_equipo

string ls_usuarioaprob, ls_desc_usuarioaprob
long ln_valor

long ln_cod_area,ln_cod_unidad_area

This.Settoolbar(1, false)

ll_Height = w_principal.WorkSpaceHeight()
ll_Width = w_principal.WorkSpaceWidth()

This.width = ll_Width - 20
This.height = ll_Height - 250

il_tamaño_tab = tab_1.height

dw_datos.SetTransObject(SQLCA)
tab_1.tabpage_1.dw_detalle_poblacion.SetTransObject(SQLCA)
tab_1.tabpage_3.dw_documentos_adj.SetTransObject(SQLCA)

is_Adic_modif = Mid(message.StringParm, 1, 1)
is_Tipo = Mid(message.StringParm, 2, 1)
is_fila = mid(message.StringParm, 3, 6)
il_codigo_proyecto	= Long(Mid(message.StringParm, 9))

SELECT N_DEPTO, C_DEPTO into :il_n_depto , :is_c_depto
FROM GPO_DEPARTAMENTO
WHERE UPPER(C_DEPTO) LIKE'%LIMA%' AND ROWNUM = 1;

SELECT N_PROVINCIA, C_PROVINCIA into :il_n_provincia, :is_c_provincia
FROM GPO_PROVINCIA
WHERE n_depto = :il_n_depto
AND UPPER(C_PROVINCIA) LIKE'%LIMA%'
AND ROWNUM = 1;


is_programa = Upper(classname())

//definir como se obtendra ruta para adjuntos
is_ruta = f_parametro(45)  //CANVIA para pruebas
is_ruta_prop = f_parametro(6)  //CANVIA para pruebas

////activar boton  de Edicion
//ln_valor   = f_validar_perfil(116,string(gi_cod_perfil)) //MANTENIMIENTO
//
//IF ln_valor > 0 then 
//	m_base_mnto.m_registro.m_nuevo.Enabled	= TRUE
//ELSE
//	m_base_mnto.m_registro.m_nuevo.Enabled	= FALSE
//END IF

//A: Adicionar, M: Modificar
IF is_adic_modif = 'A' THEN
	This.Title = 'Registrar Expediente de Obra - Procedencia Tercero'

		dw_datos.InsertRow(0)
		ll_row	= tab_1.tabpage_1.dw_detalle_poblacion.InsertRow(0)
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_estado[ll_row] = 1
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_citemdetp[ll_row] = ll_row
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_localidad[ll_row] = 0
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_secturba[ll_row] = 0
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_depto[ll_row] = il_n_depto
		tab_1.tabpage_1.dw_detalle_poblacion.object.departamento[ll_row] 	= is_c_depto
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_provincia[ll_row] = il_n_provincia
		tab_1.tabpage_1.dw_detalle_poblacion.object.provincia[ll_row] = is_c_provincia
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_usucre[ll_row] = gs_cod_usuario
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_feccre[ll_row] = today()
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_usumod[ll_row] = gs_cod_usuario
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_fecmod[ll_row] = today()
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_nomprg[ll_row] = Upper(classname())
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = true
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = true
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = true
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = true
		tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = true
		tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = true
		
		// Habilitar Campos
		f_protegecol(dw_datos, 'c_dproyecto', 'N', 'S')
		f_protegecol(dw_datos, 'c_abreviatur', 'N', 'S')
		dw_datos.object.b_equipo.enabled = false//SED-FON-127 	dw_datos.object.b_equipo.enabled = true
		dw_datos.object.b_contrata.enabled = true
		dw_datos.object.b_inspector.enabled = true
		dw_datos.object.b_supervisor.enabled = false
		
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = true
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = true
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = true
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = true
		tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = true
		tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = true
		f_protegecol(dw_datos, 'v_cod_habilit', 'N', 'S')	
		f_protegecol(dw_datos, 'n_cod_tobraterc', 'N', 'S')
		f_protegecol(dw_datos, 'd_frecobra', 'N', 'S')
		f_protegecol(dw_datos, 'd_frecexp', 'N', 'S')
		f_protegecol(dw_datos, 'n_esquineros', 'N', 'S')
		f_protegecol(dw_datos, 'n_tipored', 'N', 'S')
		f_protegecol(dw_datos, 'n_nlotes', 'N', 'S')
		f_protegecol(dw_datos, 'n_conex_agua', 'N', 'S')
		f_protegecol(dw_datos, 'n_conex_desa', 'N', 'S')
		f_protegecol(dw_datos, 'v_nro_cont_obra', 'S', 'S')
		f_protegecol(dw_datos, 'v_nro_proc_sel', 'S', 'S')
		f_protegecol(dw_datos, 'v_cod_gis', 'N', 'S')
		f_protegecol(dw_datos, 'd_fec_conc_gis', 'N', 'S')
		f_protegecol(dw_datos, 'v_obs_obra', 'N', 'S')
		f_protegecol(dw_datos, 'equipo', 'S', 'S')
		f_protegecol(dw_datos, 'contratista', 'S', 'S')
		f_protegecol(dw_datos, 'supervisor', 'S', 'S')
		f_protegecol(dw_datos, 'inspector', 'N', 'S') //SED-FON-127 f_protegecol(dw_datos, 'inspector', 'S', 'S') 14.03.2023 
		f_protegecol(dw_datos, 'v_flg_apro', 'S', 'S')
		f_protegecol(dw_datos, 'v_obs_apro', 'S', 'S')//SED-FON-127  f_protegecol(dw_datos, 'v_obs_apro', 'N', 'S')
		f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')
		f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'departamento', 'S', 'S')
		f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'provincia', 'S', 'S')
		f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'distrito', 'S', 'S')
		f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_lochaburba', 'N', 'S')
		f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'n_loteurba', 'N', 'S')
		f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_dobs', 'N', 'S')
		f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_ctipodocco', 'N', 'S')
		f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_desfileadj', 'N', 'S')
		f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_dffileadj', 'S', 'S')
		f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_tipofile', 'S', 'S')
		
		dw_datos.object.n_estado[1] = 1
		dw_datos.object.d_frecobra[1] = today()
		dw_datos.object.d_frecexp[1] = today()
		dw_datos.object.v_proc_obra[1] = 'T'
		dw_datos.object.a_feccre[1] = today()
		//---inicio SED-FON-127 -------------------
		ls_cod_area = 	f_sel_descripcion_area(gi_cod_area)
		if isnull(ls_cod_area) or ls_cod_area = ''  then return
		
		SELECT DISTINCT NCODAREA, 
		 		( SELECT min(n_cunidad)  FROM gpo_unidades uni WHERE uni.n_codarea = s.NARESUPERIOR AND uni.n_estado =1 ) cod_unidad_area
		INTO :ln_cod_area,:ln_cod_unidad_area 		 
		 FROM S_GUIA.AREA s INNER JOIN gpo_unidades u 
                            ON u.n_codarea = s.NARESUPERIOR
                           AND u.n_estado = 1
		 WHERE s.CTIPAREA = 'E' AND s.nindicador = 0 AND s.NCODAREA = :gi_cod_area;
		
		dw_datos.setitem( 1,'equipo', ls_cod_area)
		dw_datos.object.N_CODEQUIPO[1] = gi_cod_area
		dw_datos.object.n_codarea[1] = ln_cod_unidad_area
		//---Fin
ELSEIF is_adic_modif = 'M' THEN
	This.Title = 'Actualizar Expediente de Obra'
	dw_datos.Retrieve(il_codigo_proyecto)
	tab_1.tabpage_1.dw_detalle_poblacion.Retrieve(il_codigo_proyecto)
	tab_1.tabpage_3.dw_documentos_adj.Retrieve(il_codigo_proyecto)
	
	IF dw_datos.object.n_estado[1] = 0 THEN
		f_protegedw(dw_datos, 'S', 'S')
		f_protegedw(tab_1.tabpage_1.dw_detalle_poblacion, 'S', 'S')
		f_protegedw(tab_1.tabpage_3.dw_documentos_adj, 'S', 'S')
		dw_datos.object.b_equipo.enabled = false
		dw_datos.object.b_contrata.enabled = false
		dw_datos.object.b_inspector.enabled = false
		dw_datos.object.b_supervisor.enabled = false		
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = false
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = false
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = false
		tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = false
		tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = false
		tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = false
		tab_1.tabpage_3.dw_documentos_adj.object.b_previo.enabled = false
	ELSE
		ls_equipo = dw_datos.getitemstring(1,'equipo')
		
		ln_valor = 0
		ln_valor   = f_validar_perfil(121,string(gi_cod_perfil)) //SUPERVISOR
		
		IF ln_valor > 0 THEN 
			ls_flg_aprob = dw_datos.object.v_flg_apro[1]
			ls_proced = dw_datos.object.v_proc_obra[1]
			ls_equipo = dw_datos.getitemstring(1,'equipo')
			
				if ls_proced = 'T' then
						
						//BLOQUEADOS
						f_protegecol(dw_datos, 'v_nro_cont_obra', 'S', 'S')
						dw_datos.setitem( 1, 'v_nro_cont_obra', '')
						dw_datos.object.b_supervisor.enabled = false
						f_protegecol(dw_datos, 'v_nro_proc_sel', 'S', 'S')
						dw_datos.setitem( 1, 'v_nro_proc_sel', '')
						f_protegecol(dw_datos, 'supervisor', 'S', 'S')
						dw_datos.object.b_contrata.enabled = false
						dw_datos.setitem( 1, 'supervisor', '')
						
						//DESBLOQUEADOS
						f_protegecol(dw_datos, 'c_dproyecto', 'N', 'S')
						f_protegecol(dw_datos, 'c_abreviatur', 'N', 'S')
						f_protegecol(dw_datos, 'inspector', 'N', 'S')
						dw_datos.object.b_inspector.enabled = true
						
						f_protegecol(dw_datos, 'equipo', 'N', 'S')
						dw_datos.object.b_equipo.enabled = true
					
					else

						//BLOQUEADOS
						f_protegecol(dw_datos, 'inspector', 'S', 'S')
						dw_datos.object.b_inspector.enabled = false
						dw_datos.setitem( 1, 'inspector', '')
						
						//DESBLOQUEADOS											
						f_protegecol(dw_datos, 'v_nro_cont_obra', 'N', 'S')
						f_protegecol(dw_datos, 'v_nro_proc_sel', 'N', 'S')
						f_protegecol(dw_datos, 'supervisor', 'N', 'S')
						dw_datos.object.b_supervisor.enabled = TRUE 
					end if
					dw_datos.object.b_equipo.enabled = true//Mod SED-FON-127 REV QA 11.04.2023
					If ls_equipo = 'SUB COMITE' then 
						dw_datos.setitem(1,'equipo','NO ASOCIADO')
						f_protegecol(dw_datos, 'vequipo_remitente', 'N', 'S')
						f_protegecol(dw_datos, 'equipo', 'S', 'S')
						//dw_datos.object.b_equipo.enabled = false //Mod SED-FON-127 REV QA 11.04.2023
					ELSE
						f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')
						f_protegecol(dw_datos, 'equipo', 'N', 'S')
					//	dw_datos.object.b_equipo.enabled = TRUE
					END IF

					tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = true
					tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = true
					tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = true
					tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = true
					tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = true
					tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = true
					
					f_protegecol(dw_datos, 'v_cod_habilit', 'N', 'S')
					f_protegecol(dw_datos, 'n_cod_tobraterc', 'N', 'S')
					f_protegecol(dw_datos, 'd_frecobra', 'N', 'S')
					f_protegecol(dw_datos, 'd_frecexp', 'N', 'S')
					f_protegecol(dw_datos, 'n_esquineros', 'N', 'S')
					f_protegecol(dw_datos, 'n_tipored', 'N', 'S')
					f_protegecol(dw_datos, 'n_nlotes', 'N', 'S')
					f_protegecol(dw_datos, 'n_conex_agua', 'N', 'S')
					f_protegecol(dw_datos, 'n_conex_desa', 'N', 'S')
					f_protegecol(dw_datos, 'v_cod_gis', 'N', 'S')
					f_protegecol(dw_datos, 'd_fec_conc_gis', 'N', 'S')
					f_protegecol(dw_datos, 'v_obs_obra', 'N', 'S')

					f_protegecol(dw_datos, 'contratista', 'S', 'S')
					f_protegecol(dw_datos, 'v_flg_apro', 'N', 'S')
					f_protegecol(dw_datos, 'v_obs_apro', 'N', 'S')
					f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'departamento', 'S', 'S')
					f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'provincia', 'S', 'S')
					f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'distrito', 'S', 'S')

					f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_lochaburba', 'N', 'S')
					f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'n_loteurba', 'N', 'S')
					f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_ctipodocco', 'N', 'S')
					f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_desfileadj', 'N', 'S')
					f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_dffileadj', 'S', 'S')
					f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_tipofile', 'S', 'S')	
			
		END IF
		
		ln_valor = 0
		ln_valor   = f_validar_perfil(116,string(gi_cod_perfil)) //MANTENIMIENTO
		IF ln_valor > 0 THEN 
			ls_equipo = dw_datos.getitemstring(1,'equipo')
			
			If ls_equipo = 'SUB COMITE' then 
				dw_datos.setitem(1,'equipo','NO ASOCIADO')
				f_protegecol(dw_datos, 'vequipo_remitente', 'N', 'S')
			ELSE
				f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')
			END IF
		
			ls_proced = dw_datos.object.v_proc_obra[1]
			ls_flg_aprob = dw_datos.object.v_flg_apro[1]
			
			if ls_flg_aprob = 'S' THEN 
				
				f_protegedw(dw_datos, 'S', 'S')
				f_protegedw(tab_1.tabpage_1.dw_detalle_poblacion, 'S', 'S')
				f_protegedw(tab_1.tabpage_3.dw_documentos_adj, 'S', 'S')
				dw_datos.object.b_equipo.enabled = false
				dw_datos.object.b_contrata.enabled = false
				dw_datos.object.b_inspector.enabled = false
				dw_datos.object.b_supervisor.enabled = false		
				tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = false
				tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = false
				tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = false
				tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = false
				tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = false
				tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = false
				tab_1.tabpage_3.dw_documentos_adj.object.b_previo.enabled = false
			ELSE
			if ls_proced = 'T' then
						//BLOQUEADOS
						f_protegecol(dw_datos, 'v_nro_cont_obra', 'S', 'S')
						dw_datos.setitem( 1, 'v_nro_cont_obra', '')
						dw_datos.object.b_supervisor.enabled = false
						f_protegecol(dw_datos, 'v_nro_proc_sel', 'S', 'S')
						dw_datos.setitem( 1, 'v_nro_proc_sel', '')
						f_protegecol(dw_datos, 'supervisor', 'S', 'S')
						dw_datos.object.b_contrata.enabled = false
						dw_datos.setitem( 1, 'supervisor', '')
						
						//DESBLOQUEADOS
						f_protegecol(dw_datos, 'c_dproyecto', 'N', 'S')
						f_protegecol(dw_datos, 'c_abreviatur', 'N', 'S')
						f_protegecol(dw_datos, 'inspector', 'N', 'S')
						dw_datos.object.b_inspector.enabled = true
						
						//f_protegecol(dw_datos, 'equipo', 'N', 'S') //Mod SED-FON-127 REV QA 11.04.2023
						//dw_datos.object.b_equipo.enabled = true //Mod SED-FON-127 REV QA 11.04.2023
					
					else

						//BLOQUEADOS
						f_protegecol(dw_datos, 'inspector', 'S', 'S')
						dw_datos.object.b_inspector.enabled = false
						dw_datos.setitem( 1, 'inspector', '')
						
						//DESBLOQUEADOS											
						f_protegecol(dw_datos, 'v_nro_cont_obra', 'N', 'S')
						f_protegecol(dw_datos, 'v_nro_proc_sel', 'N', 'S')
						f_protegecol(dw_datos, 'supervisor', 'N', 'S')
						dw_datos.object.b_supervisor.enabled = TRUE 
					end if

			tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = true
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = true
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = true
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = true
			tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = true
			tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = true
			dw_datos.object.b_equipo.enabled = false //add SED-FON-127 REV QA 11.04.2023
			f_protegecol(dw_datos, 'v_cod_habilit', 'N', 'S')
			f_protegecol(dw_datos, 'n_cod_tobraterc', 'N', 'S')
			f_protegecol(dw_datos, 'd_frecobra', 'N', 'S')
			f_protegecol(dw_datos, 'd_frecexp', 'N', 'S')
			f_protegecol(dw_datos, 'n_esquineros', 'N', 'S')
			f_protegecol(dw_datos, 'n_tipored', 'N', 'S')
			f_protegecol(dw_datos, 'n_nlotes', 'N', 'S')
			f_protegecol(dw_datos, 'n_conex_agua', 'N', 'S')
			f_protegecol(dw_datos, 'n_conex_desa', 'N', 'S')
			f_protegecol(dw_datos, 'v_cod_gis', 'N', 'S')
			f_protegecol(dw_datos, 'd_fec_conc_gis', 'N', 'S')
			f_protegecol(dw_datos, 'equipo', 'S', 'S') //add SED-FON-127 REV QA 11.04.2023
			f_protegecol(dw_datos, 'contratista', 'S', 'S')
			f_protegecol(dw_datos, 'v_flg_apro', 'S', 'S')
			f_protegecol(dw_datos, 'v_obs_apro', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'departamento', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'provincia', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'distrito', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_lochaburba', 'N', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'n_loteurba', 'N', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_ctipodocco', 'N', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_desfileadj', 'N', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_dffileadj', 'S', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_tipofile', 'S', 'S')
			END IF
		END IF
	END IF	

	
ELSEIF is_adic_modif = 'P' THEN
	This.Title='Registrar Expediente de Obra - Procedencia Sedapal'
	ids_proyecto = create datastore
	ids_proyecto.dataobject = 'dw_info_proy_propio'
	ids_proyecto.settransobject(sqlca)
	ll_tot = ids_proyecto.retrieve(il_codigo_proyecto)
	ll_row = dw_datos.insertrow(0)
	dw_datos.object.n_cproyecto[ll_row] = ids_proyecto.GetItemNumber(1, 'n_cproyecto')
	dw_datos.object.n_codclasepr[ll_row] = ids_proyecto.GetItemNumber(1, 'n_codclasepr')
	dw_datos.object.c_cproyecto[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_cproyecto'))
	dw_datos.object.c_cproyecto2[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_cproyecto2'))
	dw_datos.object.c_cordeninve[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_cordeninve'))
	dw_datos.object.c_dproyecto[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_dproyecto'))	
	dw_datos.object.c_abreviatur[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_abreviatur'))
	dw_datos.object.c_dobjetivog[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_dobjetivog'))
	dw_datos.object.c_dobjetivoe[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_dobjetivoe'))
	dw_datos.object.c_djustifica[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_djustifica'))
	dw_datos.object.c_dresumenp[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_dresumenp'))
	dw_datos.object.c_dobs[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_dobs'))
	dw_datos.object.n_nprioridad[ll_row] = ids_proyecto.GetItemNumber(1, 'n_nprioridad')
	dw_datos.object.N_IPPMO[ll_row] = ids_proyecto.GetItemNumber(1, 'N_IPPMO')
	dw_datos.object.N_IPPMI[ll_row] = ids_proyecto.GetItemNumber(1, 'N_IPPMI')
	dw_datos.object.n_ivbsunass[ll_row] = ids_proyecto.GetItemNumber(1, 'n_ivbsunass')
	dw_datos.object.n_itfinext[ll_row] = ids_proyecto.GetItemNumber(1, 'n_itfinext')
	dw_datos.object.N_ICONVEMVCS[ll_row] = ids_proyecto.GetItemNumber(1, 'N_ICONVEMVCS')
	dw_datos.object.d_finicioest[ll_row] = date(ids_proyecto.GetItemDateTime(1, 'd_finicioest'))
	dw_datos.object.d_ffinest[ll_row] = date(ids_proyecto.GetItemDateTime(1, 'd_ffinest'))
	dw_datos.object.d_ffinreal[ll_row] = date(ids_proyecto.GetItemDateTime(1, 'd_ffinreal'))
	dw_datos.object.n_jornadaest[ll_row] = ids_proyecto.GetItemNumber(1, 'n_jornadaest')
	dw_datos.object.n_jornadarea[ll_row] = ids_proyecto.GetItemNumber(1, 'n_jornadarea')
	dw_datos.object.n_unidadform[ll_row] = ids_proyecto.GetItemNumber(1, 'n_unidadform')
	dw_datos.object.n_unidadeval[ll_row] = ids_proyecto.GetItemNumber(1, 'n_unidadeval')
	dw_datos.object.n_unidadejec[ll_row] = ids_proyecto.GetItemNumber(1, 'n_unidadejec')
	dw_datos.object.n_codarea[ll_row] = ids_proyecto.GetItemNumber(1, 'n_codarea')
	dw_datos.object.n_codequipo[ll_row] = ids_proyecto.GetItemNumber(1, 'n_codequipo')
	dw_datos.object.equipo[ll_row] = ids_proyecto.GetItemString(1, 'equipo')
	dw_datos.object.n_codmoneda[ll_row] = ids_proyecto.GetItemNumber(1, 'n_codmoneda')
	dw_datos.object.n_costoestim[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoestim')
	dw_datos.object.n_costoespry[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoespry')
	dw_datos.object.n_costoinfvi[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoinfvi')
	dw_datos.object.n_costoinfvv[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoinfvv')
	dw_datos.object.n_costoinfvr[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoinfvr')
	dw_datos.object.n_costoinfco[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoinfco')
	dw_datos.object.n_costoinfci[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoinfci')
	dw_datos.object.n_costoreal[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_costoreal')
	dw_datos.object.c_refercosto[ll_row] = ids_proyecto.GetItemString(1, 'c_refercosto')
	dw_datos.object.c_urlbasedoc[ll_row] = Trim(ids_proyecto.GetItemString(1, 'c_urlbasedoc'))
	dw_datos.object.d_finaugest[ll_row] = ids_proyecto.GetItemDateTime(1, 'd_finaugest')
	dw_datos.object.d_finaugreal[ll_row] = ids_proyecto.GetItemDateTime(1, 'd_finaugreal')
	dw_datos.object.n_codfasepr[ll_row] = ids_proyecto.GetItemNumber(1, 'n_codfasepr')		
	dw_datos.object.n_codprocpr[ll_row] = ids_proyecto.GetItemNumber(1, 'n_codprocpr')
	dw_datos.object.n_cestadopry[ll_row] = ids_proyecto.GetItemNumber(1, 'n_cestadopry')
	dw_datos.object.n_csituacion[ll_row] = ids_proyecto.GetItemNumber(1, 'n_csituacion')
	dw_datos.object.c_mvcsetecni[ll_row] = ids_proyecto.GetItemString(1, 'c_mvcsetecni')
	dw_datos.object.c_mvcsambito[ll_row] = ids_proyecto.GetItemString(1, 'c_mvcsambito')
	dw_datos.object.n_mvcsempleo[ll_row] = ids_proyecto.GetItemNumber(1, 'n_mvcsempleo')
	dw_datos.object.n_mvcsinaugu[ll_row] = ids_proyecto.GetItemNumber(1, 'n_mvcsinaugu')
	dw_datos.object.n_mvcsestado[ll_row] = ids_proyecto.GetItemNumber(1, 'n_mvcsestado')
	dw_datos.object.n_mvcspips[ll_row] = ids_proyecto.GetItemNumber(1, 'n_mvcspips')
	dw_datos.object.n_avanceesti[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_avanceesti')
	dw_datos.object.n_avancereal[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_avancereal')
	dw_datos.object.n_avancepf[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_avancepf')
	dw_datos.object.n_avancepi[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_avancepi')
	dw_datos.object.n_tipocambio[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_tipocambio')
	dw_datos.object.n_avanceef[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_avanceef')	
	dw_datos.object.n_avanceei[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_avanceei')
	dw_datos.object.n_pppssanmto[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_pppssanmto')	
	dw_datos.object.n_pppsaguasu[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_pppsaguasu')
	dw_datos.object.n_pppsmonito[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_pppsmonito')
	dw_datos.object.n_pppsgestio[ll_row] = ids_proyecto.GetItemDecimal(1, 'n_pppsgestio')
	dw_datos.object.n_codproysap[ll_row] = ids_proyecto.GetItemNumber(1, 'n_codproysap')
	dw_datos.object.n_aniosap[ll_row] = ids_proyecto.GetItemNumber(1, 'n_aniosap')
	dw_datos.object.v_ruc_cont[ll_row] = ids_proyecto.GetItemString(1, 'v_ruc_cont')
	dw_datos.object.contratista[ll_row] = ids_proyecto.GetItemString(1, 'contratista')
	dw_datos.object.n_cod_super[ll_row] = ids_proyecto.GetItemNumber(1, 'n_cod_super')
	dw_datos.object.supervisor[ll_row] = ids_proyecto.GetItemString(1, 'supervisor')
	dw_datos.object.n_conex_agua[ll_row] = ids_proyecto.GetItemNumber(1, 'n_conex_agua')
	dw_datos.object.n_conex_desa[ll_row] = ids_proyecto.GetItemNumber(1, 'n_conex_desa')
	dw_datos.object.v_nro_cont_obra[ll_row] = ids_proyecto.GetItemString(1, 'v_nro_cont_obra')
	
	ids_poblac = create datastore
	ids_poblac.dataobject = 'dw_info_habil_proy_propio'
	ids_poblac.settransobject(sqlca)
	ll_tot = ids_poblac.retrieve(il_codigo_proyecto)
	for ll_row = 1 to ll_tot
		ll_ins = tab_1.tabpage_1.dw_detalle_poblacion.insertrow(0)
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_citemdetp[ll_ins] = ll_ins
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_depto[ll_ins] = ids_poblac.object.n_depto[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_provincia[ll_ins] = ids_poblac.object.n_provincia[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_distrito[ll_ins] = ids_poblac.object.n_distrito[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_localidad[ll_ins] = 0
		tab_1.tabpage_1.dw_detalle_poblacion.object.c_dobs[ll_ins] = ids_poblac.object.c_dobs[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_secturba[ll_ins] = ids_poblac.object.n_secturba[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.c_lochaburba[ll_ins] = ids_poblac.object.c_lochaburba[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_loteurba[ll_ins] = ids_poblac.object.n_loteurba[ll_row]		
		tab_1.tabpage_1.dw_detalle_poblacion.object.distrito[ll_ins] = ids_poblac.object.distrito[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.departamento[ll_ins] =ids_poblac.object.departamento[ll_row]
		tab_1.tabpage_1.dw_detalle_poblacion.object.provincia[ll_ins] = ids_poblac.object.provincia[ll_row]		
		tab_1.tabpage_1.dw_detalle_poblacion.object.n_estado[ll_ins] = 1
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_usucre[ll_ins] = gs_cod_usuario
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_feccre[ll_ins] = today()
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_usumod[ll_ins] = gs_cod_usuario
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_fecmod[ll_ins] = today()
		tab_1.tabpage_1.dw_detalle_poblacion.object.a_nomprg[ll_ins] = Upper(classname())
	next
	dw_datos.object.n_nlotes[1] = tab_1.tabpage_1.dw_detalle_poblacion.object.compute_1[1]
	
	ids_adj = create datastore
	ids_adj.dataobject = 'dw_info_adj_proy_propio'
	ids_adj.settransobject(sqlca)
	ll_tot = ids_adj.retrieve(il_codigo_proyecto)
	for ll_row = 1 to ll_tot
		ll_ins = tab_1.tabpage_3.dw_documentos_adj.insertrow(0)
		tab_1.tabpage_3.dw_documentos_adj.object.n_numdocadj[ll_ins] = ll_ins
		tab_1.tabpage_3.dw_documentos_adj.object.n_ctipodocco[ll_ins] = ids_adj.object.n_ctipodocco[ll_row]
		tab_1.tabpage_3.dw_documentos_adj.object.c_desfileadj[ll_ins] = ids_adj.object.c_desfileadj[ll_row]
		tab_1.tabpage_3.dw_documentos_adj.object.c_dffileadj[ll_ins] = is_ruta_prop + ids_adj.object.c_dffileadj[ll_row]
		tab_1.tabpage_3.dw_documentos_adj.object.n_tipofile[ll_ins] = ids_adj.object.n_tipofile[ll_row]
		tab_1.tabpage_3.dw_documentos_adj.object.n_estado[ll_ins] = 1
		tab_1.tabpage_3.dw_documentos_adj.object.a_usucre[ll_ins] = gs_cod_usuario
		tab_1.tabpage_3.dw_documentos_adj.object.a_feccre[ll_ins] = today()
		tab_1.tabpage_3.dw_documentos_adj.object.a_usumod[ll_ins] = gs_cod_usuario
		tab_1.tabpage_3.dw_documentos_adj.object.a_fecmod[ll_ins] = today()
		tab_1.tabpage_3.dw_documentos_adj.object.a_nomprg[ll_ins] = Upper(classname())
	next
	
	f_protegecol(dw_datos, 'c_dproyecto', 'S', 'S')
	f_protegecol(dw_datos, 'c_abreviatur', 'S', 'S')
	dw_datos.object.b_equipo.enabled = false
	dw_datos.object.b_inspector.enabled = false
	tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = true
	tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = true
	tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = true
	tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = true
	tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = true
	tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = true
	f_protegecol(dw_datos, 'v_cod_habilit', 'N', 'S')
	f_protegecol(dw_datos, 'n_cod_tobraterc', 'N', 'S')
	f_protegecol(dw_datos, 'd_frecobra', 'N', 'S')
	f_protegecol(dw_datos, 'd_frecexp', 'N', 'S')
	f_protegecol(dw_datos, 'n_esquineros', 'N', 'S')
	f_protegecol(dw_datos, 'n_tipored', 'N', 'S')
	f_protegecol(dw_datos, 'n_nlotes', 'N', 'S')
	f_protegecol(dw_datos, 'n_conex_agua', 'N', 'S')
	f_protegecol(dw_datos, 'n_conex_desa', 'N', 'S')
	f_protegecol(dw_datos, 'v_nro_cont_obra', 'N', 'S')
	f_protegecol(dw_datos, 'v_nro_proc_sel', 'N', 'S')
	f_protegecol(dw_datos, 'n_cod_insp', 'N', 'S')
	f_protegecol(dw_datos, 'n_cod_super', 'N', 'S')
	f_protegecol(dw_datos, 'v_cod_gis', 'N', 'S')
	f_protegecol(dw_datos, 'd_fec_conc_gis', 'N', 'S')
	f_protegecol(dw_datos, 'v_obs_obra', 'N', 'S')
	//f_protegecol(dw_datos, 'v_flg_apro', 'N', 'S') 
	//f_protegecol(dw_datos, 'v_obs_apro', 'N', 'S')
	f_protegecol(dw_datos, 'v_flg_apro', 'S', 'S')
	f_protegecol(dw_datos, 'v_obs_apro', 'S', 'S')
	f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')//Sed-FON-127 	dw_datos.object.b_equipo.enabled = true 

	f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'departamento', 'S', 'S')
	f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'provincia', 'S', 'S')
	f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'distrito', 'S', 'S')
	f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_lochaburba', 'N', 'S')
	f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'n_loteurba', 'N', 'S')
	f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_dobs', 'N', 'S')
	f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_ctipodocco', 'N', 'S')
	f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_desfileadj', 'N', 'S')
	f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_dffileadj', 'S', 'S')
	f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_tipofile', 'S', 'S')
	f_protegecol(dw_datos, 'equipo', 'S', 'S')
	f_protegecol(dw_datos, 'contratista', 'S', 'S')
	f_protegecol(dw_datos, 'inspector', 'S', 'S')
	f_protegecol(dw_datos, 'supervisor', 'N', 'S')
	
	dw_datos.object.d_frecobra[1] = today()
	dw_datos.object.d_frecexp[1] = today()
	dw_datos.object.v_proc_obra[1] = 'P'
	dw_datos.object.n_estado[1] = 1
	dw_datos.object.a_feccre[1] = today()
	
	//--- Sed-FON-127
	
		ls_cod_area = 	f_sel_descripcion_area(gi_cod_area)
		if isnull(ls_cod_area) or ls_cod_area = ''  then return
		
		SELECT DISTINCT NCODAREA, 
		 		( SELECT min(n_cunidad)  FROM gpo_unidades uni WHERE uni.n_codarea = s.NARESUPERIOR AND uni.n_estado =1 ) cod_unidad_area
		INTO :ln_cod_area,:ln_cod_unidad_area 		 
		 FROM S_GUIA.AREA s INNER JOIN gpo_unidades u 
                            ON u.n_codarea = s.NARESUPERIOR
                           AND u.n_estado = 1
		 WHERE s.CTIPAREA = 'E' AND s.nindicador = 0 AND s.NCODAREA = :gi_cod_area;
		
		dw_datos.setitem( 1,'equipo', ls_cod_area)
		dw_datos.object.N_CODEQUIPO[1] = gi_cod_area
		dw_datos.object.n_codarea[1] = ln_cod_unidad_area
		
ELSEIF is_adic_modif = 'C' THEN 
			This.Title = 'Consulta Expediente de Obra'
			dw_datos.Retrieve(il_codigo_proyecto)
			tab_1.tabpage_1.dw_detalle_poblacion.Retrieve(il_codigo_proyecto)
			tab_1.tabpage_3.dw_documentos_adj.Retrieve(il_codigo_proyecto)
			
			ls_equipo = dw_datos.getitemstring(1,'equipo')
			If ls_equipo = 'SUB COMITE' then 
				dw_datos.setitem(1,'equipo','NO ASOCIADO')
			END IF
			
			f_protegecol(dw_datos, 'v_flg_apro', 'S', 'S')
		    f_protegecol(dw_datos, 'v_obs_apro', 'S', 'S')
			f_protegecol(dw_datos, 'v_proc_obra', 'S', 'S')
			f_protegecol(dw_datos, 'v_cod_habilit', 'S', 'S')
			f_protegecol(dw_datos, 'n_cod_tobraterc', 'S', 'S')
			f_protegecol(dw_datos, 'd_frecobra', 'S', 'S')
			f_protegecol(dw_datos, 'd_frecexp', 'S', 'S')
			f_protegecol(dw_datos, 'n_esquineros', 'S', 'S')
			f_protegecol(dw_datos, 'n_tipored', 'S', 'S')
			f_protegecol(dw_datos, 'n_nlotes', 'S', 'S')
			f_protegecol(dw_datos, 'n_conex_agua', 'S', 'S')
			f_protegecol(dw_datos, 'n_conex_desa', 'S', 'S')
			f_protegecol(dw_datos, 'v_cod_gis', 'S', 'S')
			f_protegecol(dw_datos, 'd_fec_conc_gis', 'S', 'S')
			f_protegecol(dw_datos, 'v_obs_obra', 'S', 'S')
			f_protegecol(dw_datos, 'equipo',  'S', 'S') 
			f_protegecol(dw_datos, 'contratista', 'S', 'S')
			f_protegecol(dw_datos, 'supervisor', 'S', 'S')
			f_protegecol(dw_datos, 'inspector', 'S', 'S')
			f_protegecol(dw_datos, 'v_obs_apro', 'S', 'S')
			f_protegecol(dw_datos, 'c_dproyecto', 'S', 'S')
			f_protegecol(dw_datos, 'c_abreviatur', 'S', 'S')
			f_protegecol(dw_datos, 'v_nro_cont_obra', 'S', 'S')
			f_protegecol(dw_datos, 'v_nro_proc_sel', 'S', 'S')
			f_protegecol(dw_datos, 'v_proc_obra', 'S', 'S')
			f_protegecol(dw_datos, 'c_abreviatur', 'S', 'S')
			f_protegecol(dw_datos, 'n_codexpref', 'S', 'S')
			f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')//Sed-FON-127 	dw_datos.object.b_equipo.enabled = true 
	
			dw_datos.object.b_equipo.enabled = false
			dw_datos.object.b_contrata.enabled = false
			dw_datos.object.b_inspector.enabled = false
			dw_datos.object.b_supervisor.enabled = false	
			
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = false
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = false
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = false
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = false
			tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = false
			tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = false
			
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'departamento', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'provincia', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'distrito', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_lochaburba', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'n_loteurba', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_dobs', 'S', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_ctipodocco', 'S', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_desfileadj', 'S', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_dffileadj', 'S', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_tipofile', 'S', 'S')
 			
			 pb_grabar.Enabled = False //Sed-FON-127 12.04.2022
END IF

IF is_Tipo = 'C' THEN
	pb_grabar.Enabled = False
	f_protegedw(dw_datos, 'S', 'S')
END IF

tab_1.height = il_tamaño_tab
this.height = this.height + il_tamaño_tab
//---------------------------

f_protegecol(dw_datos, 'VUSUAPROBADOR', 'S', 'S')
f_protegecol(dw_datos, 'DFECAPROBACION', 'S', 'S')
f_protegecol(dw_datos, 'compute_1', 'S', 'S')
date ld_fecha 

ld_fecha = dw_datos.object.dfecaprobacion[1]

IF Isnull(ld_fecha)  or ld_fecha = date('01/01/1900') then 
	dw_datos.object.r_1.visible = true
else
	dw_datos.object.r_1.visible = false
end if

dw_datos.SetItemStatus(dw_datos.Getrow(), 0, Primary!, NotModified!)
dw_datos.SetFocus()
end event

event closequery;call super::closequery;if ib_boton = true then
   messagebox(dw_datos.title, "No puede cerrar la ventana hasta que finalice la grabación")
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
This.Settoolbar(1, false)
end event

type tab_1 from tab within w_edt_proyecto_tercero
event create ( )
event destroy ( )
event type boolean ue_pregrabar ( )
integer x = 37
integer y = 1680
integer width = 5413
integer height = 968
integer taborder = 180
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long backcolor = 15780518
integer selectedtab = 1
tabpage_1 tabpage_1
tabpage_3 tabpage_3
end type

on tab_1.create
this.tabpage_1=create tabpage_1
this.tabpage_3=create tabpage_3
this.Control[]={this.tabpage_1,&
this.tabpage_3}
end on

on tab_1.destroy
destroy(this.tabpage_1)
destroy(this.tabpage_3)
end on

event type boolean ue_pregrabar();Long		   ll_contar, ll_contar2
UserObject luo_tabpage

FOR ll_contar = 1 to UPPERBOUND(control)
	luo_tabpage	= control[ll_contar]
	IF NOT (luo_tabpage.visible) THEN CONTINUE
	for ll_contar2 = 1 to UpperBound(luo_tabpage.Control)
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

type tabpage_1 from userobject within tab_1
integer x = 18
integer y = 116
integer width = 5376
integer height = 836
long backcolor = 15780518
string text = "Det. Población Beneficiada"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_detalle_poblacion dw_detalle_poblacion
end type

on tabpage_1.create
this.dw_detalle_poblacion=create dw_detalle_poblacion
this.Control[]={this.dw_detalle_poblacion}
end on

on tabpage_1.destroy
destroy(this.dw_detalle_poblacion)
end on

type dw_detalle_poblacion from datawindow within tabpage_1
event type boolean ue_pregrabar ( )
event type boolean ue_grabar ( )
integer x = 55
integer y = 20
integer width = 5289
integer height = 876
integer taborder = 50
string title = "none"
string dataobject = "dw_mnto_detpoblaf_proy_terc"
boolean hscrollbar = true
boolean vscrollbar = true
boolean hsplitscroll = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event type boolean ue_pregrabar();Long		       ll_fila, ll_codigo
DwItemStatus ldwis_object

AcceptText()

FOR ll_fila = 1 TO rowcount()
	ldwis_object = This.GetItemStatus(ll_fila, 0, Primary!)
	IF ldwis_object = New! or ldwis_object = NewModified! or ldwis_object = DataModified! THEN
		// Departamento
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_depto')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar el Departamento en el detalle de Población Beneficiada.")
			Tab_1.SelectTab(1)
			This.selectrow(0, false)
			This.selectrow(ll_fila, true)
			SetFocus()
			RETURN FALSE
		end if
		// Provincia
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_provincia')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar la Provincia en el detalle de Población Beneficiada.")
			Tab_1.SelectTab(1)
			This.selectrow(0, false)
			This.selectrow(ll_fila, true)
			SetFocus()
			RETURN FALSE
		end if
		// Distrito
		ll_codigo	= This.GetItemNumber(ll_fila, 'n_distrito')
		if isnull(ll_codigo) or ll_codigo = 0 then
			messagebox(dw_datos.title, "Debe de seleccionar el Distrito en el detalle de Población Beneficiada.")
			Tab_1.SelectTab(1)
			This.selectrow(0, false)
			This.selectrow(ll_fila, true)
			SetFocus()
			RETURN FALSE
		end if
		
		// Total Sector - Total Habilitación Urbana
		if isnull(object.cant_sector[ll_fila]) or object.cant_sector[ll_fila] <= 0 or isnull(object.cant_localidad[ll_fila]) or object.cant_localidad[ll_fila] <= 0 then
			messagebox(dw_datos.title, "En el Detalle de Población Beneficiada debe de ingresar al menos una Habilitación Urbana para el distrito seleccionado.")
			Tab_1.SelectTab(1)
			This.selectrow(0, false)
			This.selectrow(ll_fila, true)
			SetFocus()
			RETURN FALSE
		end if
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

ll_n_cproyecto = dw_datos.object.n_cproyecto[dw_datos.GetRow()]
ls_pi_a_nomprg = 'W_EDT_PROYECTO_TERCERO'
ls_usuario = gs_cod_usuario

FOR ll_fila = 1 TO rowcount()
	ldwis_object	= This.GetItemStatus(ll_fila, 0, Primary!)
	ll_n_codfasepr = This.object.N_CODFASEPR[ll_fila]
	ll_n_codprocpr = This.object.N_CODPROCPR[ll_fila]
	ll_n_distrito = This.object.N_DISTRITO[ll_fila]
	ll_n_depto = This.object.N_DEPTO[ll_fila]
	ll_n_provincia = This.object.N_PROVINCIA[ll_fila]
	ls_c_dobs = trim(This.object.C_DOBS[ll_fila])
	ll_cod_distrito_ant	= This.Object.cod_distrito_antiguo[ll_fila]  // Obtenemos el código de distrito antiguo para actualizar los registros 
	li_pi_n_estado = This.GetItemNumber(ll_fila, 'n_estado')
	
	if isnull(ll_n_localidad)  then ll_n_localidad = 0
	if isnull(ll_n_sector) then ll_n_sector = 0
	if isnull(ll_n_sectorhid) then ll_n_sectorhid = 0
	if isnull(ll_n_pdirectae) then ll_n_pdirectae = 0
	if isnull(ll_n_pindirecte) then ll_n_pindirecte = 0
	if isnull(ll_n_ptotalest) then ll_n_ptotalest	= 0
	if isnull(ll_n_pdirectar) then ll_n_pdirectar	= 0
	if isnull(ll_n_pindirectr) then ll_n_pindirectr = 0
	if isnull(ll_n_ptotalreal) then ll_n_ptotalreal = 0
	if isnull(ls_c_dobs) then ls_c_dobs	= ' '
	ll_codigo = 0		
	IF ldwis_object = NewModified! THEN
		ll_codigo = 0
		ls_spbd = "USP_INS_DETPOBLAF_PROYECTO"	
		SQLCA.PKG_USP_INS_DETPOBLAF_PROYECTO(ls_usuario, ls_pi_a_nomprg, ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_distrito, ll_n_localidad, ll_n_sector, ll_n_sectorhid, ll_n_pdirectae, ll_n_pindirecte, ll_n_ptotalest, ll_n_pdirectar, ll_n_pindirectr, ll_n_ptotalreal, ls_c_dobs, ll_n_depto, ll_n_provincia, ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno) 
		if trim(ls_po_valor_retorno) = "" then ls_po_valor_retorno = string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) = "" then ls_po_msg_retorno =	SQLCA.sqlerrtext		
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return FALSE
		END IF
		
	ELSEIF ldwis_object = DataModified! THEN
	if ll_n_distrito <> ll_cod_distrito_ant then
				UPDATE GPO_DPOBLACIONAF SET N_DISTRITO = :ll_n_distrito
				WHERE N_CPROYECTO =:ll_n_cproyecto AND      
						N_CODFASEPR =:ll_n_codfasepr AND
						N_CODPROCPR	 =:ll_n_codprocpr AND
						N_DEPTO =:ll_n_depto AND
						N_PROVINCIA =:ll_n_provincia AND
						N_DISTRITO	=:ll_cod_distrito_ant AND
						N_ESTADO = 1;
				IF SQLCA.SQLCode <> 0 THEN
					ROLLBACK USING SQLCA;
					MessageBox(dw_datos.title, "Error al Actualizar el distrito.  " + SQLCA.sqlerrtext, Stopsign!)
					Return FALSE
				END IF
		end if
	END IF		
NEXT

RETURN TRUE
end event

event buttonclicked;//////////////////////////////////////////////////////////////////////////////////////////////////////
// Evento :	 buttonclicked (w_edt_proyecto_tercero)
//
// Objetivo:  Se modifica el dw de distrito
//		
//
// Histórico de cambios:
//
//  Fecha            Responsable          Actuación
// -------------     ---------------        ----------------------------------------------------
//// 16/01/2022   cayauja 	  		  SED-FON-127
//////////////////////////////////////////////////////////////////////////////////////////////////////


str_argumentos lstr_arg
Long		           ll_codigo, ll_nulo, ll_retorno, ll_row, ll_tot
DwItemStatus    ll_dws
string   			ls_colname
long 				ln_distrito
string 			ls_distrito

This.AcceptText()
This.ScrollToRow(row)
setnull(ll_nulo)

Choose Case dwo.Name
		case 'b_insert'
			ll_row = insertrow(0)
			object.n_depto[ll_row] = il_n_depto
			object.departamento[ll_row] = is_c_depto
			object.n_provincia[ll_row] = il_n_provincia
			object.provincia[ll_row] = is_c_provincia
			object.a_usucre[ll_row] = gs_cod_usuario
			object.a_feccre[ll_row] = today()
			object.a_usumod[ll_row] = gs_cod_usuario
			object.a_fecmod[ll_row] = today()
			object.a_nomprg[ll_row] = is_programa
			object.n_estado[ll_row] = 1
			if is_adic_modif = 'A' or is_adic_modif = 'P' then
				object.n_citemdetp[ll_row] = ll_row
			else
				SELECT COUNT(1) + 1
				INTO :ll_tot
				FROM GPO_POBLABENEF_TERC
				WHERE N_CODEXP = :il_codigo_proyecto;
				object.n_citemdetp[ll_row] = ll_tot
			end if
			object.n_localidad[ll_row] = 0
			setrow(ll_row)
			scrolltorow(ll_row)
			setcolumn('c_lochaburba')

	Case 'b_delete' 		
		ll_retorno = messagebox('Aviso:', 'Desea eliminar el registro seleccionado?', Question!, YesNo!)
		if ll_retorno = 2 then return
		if object.n_codexp[row] = 0 or isnull(object.n_codexp[row]) then
			deleterow(row)
		else
			object.n_estado[row] = 0
			filter()
		end if
		dw_datos.object.n_nlotes[1] = object.compute_1[1]
		
	Case 'b_provincia'
		ll_codigo	= This.Object.n_depto[This.GetRow()]
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title, "No ha seleccionado el Departamento en el registro seleccionado", Exclamation!)
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Provincia"
		lstr_arg.arg_string[2] = "dw_bqd_provincias_x_departamento"
		lstr_arg.arg_string[3] = "n_provincia"
		lstr_arg.arg_string[4] = "c_provincia"
		lstr_arg.arg_integer[1] = 2  // Indicador de datos a recuperar
		lstr_arg.arg_long[1] = 1  // Indicador de parámetro de filtrado de datos
		lstr_arg.arg_long[2] = ll_codigo
		openwithparm (w_bqd_general, lstr_arg)
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_provincia[This.GetRow()]) or (This.Object.n_provincia[This.GetRow()] <> long(lstr_arg.arg_string[1])) then
			This.Object.n_distrito[This.GetRow()] = ll_nulo
    	    		This.Object.distrito[This.GetRow()] = ""
			This.Object.n_provincia[This.GetRow()] = long(lstr_arg.arg_string[1])
    	    		This.Object.provincia[This.GetRow()] = lstr_arg.arg_string[2]
			il_n_provincia = long(lstr_arg.arg_string[1])
			is_c_provincia = lstr_arg.arg_string[2]
		end if

	Case 'b_dist'
		ll_codigo	= This.Object.n_provincia[This.GetRow()]
		if isnull(ll_codigo) or ll_codigo = 0 then
			Messagebox(dw_datos.Title, "No ha seleccionado la Provincia en el registro seleccionado", Exclamation!)
			Return
		end if
		lstr_arg.arg_string[1] = "Buscar Distrito"
		lstr_arg.arg_string[2] = "dw_bqd_distritos_x_provincia_terc" //ADD *SED-FON-127 16.01.2023*
//		lstr_arg.arg_string[2] = "dw_bqd_distritos_x_provincia" //*SED-FON-127 16.01.2023*
		lstr_arg.arg_string[3] = "n_distrito"
		lstr_arg.arg_string[4] = "c_distrito"
		lstr_arg.arg_integer[1] = 2  // Indicador de datos a recuperar
//		lstr_arg.arg_long[1] = 1  // Indicador de parámetro de filtrado de datos *SED-FON-127 16.01.2023
		lstr_arg.arg_long[1] = 4 // ADD *SED-FON-127 16.01.2023*
		lstr_arg.arg_long[2] = ll_codigo
		lstr_arg.arg_string[5] = gs_cod_usuario// ADD *SED-FON-127 16.01.2023*
		openwithparm(w_bqd_general, lstr_arg)
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN
		// Limpiar campos si los datos son diferentes
		if IsNull(This.Object.n_distrito[This.GetRow()]) or (This.Object.n_distrito[This.GetRow()] <> long(lstr_arg.arg_string[1])) then
			//obtener distrito con el codigo equivalente en GPO_DISTRITO
			long ll_distrito_eq
			il_n_depto 		= object.n_depto[This.GetRow()]
			il_n_provincia  = object.n_provincia[This.GetRow()]
			ll_distrito_eq = long(lstr_arg.arg_string[1])
			
			select n_distrito,c_distrito
			into :ln_distrito,:ls_distrito
			from gpo_distrito 
			where n_depto = :il_n_depto 
			   and n_provincia = :il_n_provincia
			   and n_distequi1 = 	:ll_distrito_eq;
			
//			This.Object.n_distrito[This.GetRow()] = long(lstr_arg.arg_string[1])
			This.Object.n_distrito[This.GetRow()] = ln_distrito
//  	    	This.Object.distrito[This.GetRow()] = lstr_arg.arg_string[2]
			This.Object.distrito[This.GetRow()] = ls_distrito
		end if
End Choose
end event

event buttonclicking;// Controlar  el movimiento del Scroll Horizontal (Campos DW con Protect)
Choose Case dwo.Name
	Case 'b_provincia'
		This.SetColumn('provincia')
	Case 'b_distrito'
		This.SetColumn('distrito')
End Choose
end event

event itemchanged;long  ll_total, ll_ant

choose case dwo.name
	case 'n_loteurba'
		ll_total = object.compute_1[1]
		ll_ant = object.n_loteurba[row]
		if isnull(ll_ant) then  ll_ant = 0
		dw_datos.object.n_nlotes[1] = ll_total - ll_ant + long(data)
end choose
end event

type tabpage_3 from userobject within tab_1
integer x = 18
integer y = 116
integer width = 5376
integer height = 836
long backcolor = 15780518
string text = "Documentos Adjuntos"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_documentos_adj dw_documentos_adj
end type

on tabpage_3.create
this.dw_documentos_adj=create dw_documentos_adj
this.Control[]={this.dw_documentos_adj}
end on

on tabpage_3.destroy
destroy(this.dw_documentos_adj)
end on

type dw_documentos_adj from datawindow within tabpage_3
integer x = 32
integer y = 12
integer width = 4805
integer height = 872
integer taborder = 20
string title = "none"
string dataobject = "dw_mto_dctosadj_x_proy"
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event retrieveend;This.ResetUpdate()
end event

event buttonclicked;long     ll_row, ll_retorno, ll_ext, ll_tot
integer li_value, li_filenum
string   ls_named1, ls_docname, ls_ext, ls_archivo

This.AcceptText()
This.ScrollToRow(row)

Choose Case dwo.Name
	case 'b_insert'
		li_value = GetFileOpenName("Select File", ls_docname, ls_named1, 'DOC', "PDF Archivos (*.PDF),*.PDF,JPG Archivos (*.JPG),*.JPG")
		if li_value = 1 then
			ls_archivo = is_ruta + ls_named1
			ls_ext = Reverse(upper(mid(Reverse(ls_named1), 1, 3)))
			if ls_ext = 'PDF' then
				ll_ext = 1
			elseif 	ls_ext = 'JPG' then
				ll_ext = 4
			else
				ll_ext = 5
			end if
			li_filenum = FileCopy(ls_docname, ls_archivo, true)
			if li_filenum = 1 then
				ll_row = insertrow(0)
				object.a_usucre[ll_row] = gs_cod_usuario
				object.a_feccre[ll_row] = today()
				object.a_usumod[ll_row] = gs_cod_usuario
				object.a_fecmod[ll_row] = today()
				object.a_nomprg[ll_row] = is_programa
				object.n_estado[ll_row] = 1
				if is_adic_modif = 'A' or is_adic_modif = 'P' then
					object.n_numdocadj[ll_row] = ll_row
				else
					SELECT COUNT(1) + 1
					INTO :ll_tot
					FROM GPO_DOCADJ_TERC
					WHERE N_CODEXP = :il_codigo_proyecto;
					object.n_numdocadj[ll_row] = ll_tot
				end if
				object.c_desfileadj[ll_row] = ls_named1
				object.c_dffileadj[ll_row] = ls_archivo
				object.n_tipofile[ll_row] = ll_ext
				setrow(ll_row)
				scrolltorow(ll_row)
				setcolumn('n_ctipodocco')
			end if
		end if

	case 'b_delete'
		ll_retorno = messagebox('Aviso:', 'Desea eliminar el registro seleccionado?', Question!, YesNo!)
		if ll_retorno = 2 then return
		if object.n_codexp[row] = 0 or isnull(object.n_codexp[row]) then
			deleterow(row)
		else
			object.n_estado[row] = 0
			filter()
		end if
		
	case 'b_previo'
		ls_archivo = object.c_dffileadj[row]
		if isnull(trim(ls_archivo)) then return
		f_abrir_file_adjunto(ls_archivo)		
end choose
end event

type pb_salir from picturebutton within w_edt_proyecto_tercero
integer x = 4197
integer y = 760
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

event clicked;if not (ib_boton) then
	If wf_validar_cambios() = 1 then
		 ib_close = true
		close(Parent)
	End If
end if
end event

type pb_grabar from picturebutton within w_edt_proyecto_tercero
integer x = 4197
integer y = 536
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

event clicked;String  	ls_spbd, ls_carpetabase_proyecto, ls_pi_letra
String		ls_usuario, ls_po_valor_retorno = space(5), ls_po_msg_retorno= space(250)
String		ls_pi_nombre_corto,  ls_pi_c_cgpotarifa
Integer 	li_pi_n_estado, li_return
Long 		ll_numrowsc, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion
Long		ll_fila, ll_pi_n_cproyecto, ll_codigo, ll_pi_n_nprioridad, ll_pi_n_codclasepr
Long		ll_codproy_SAP, ll_anio_SAP, ll_total_dias, ll_cant_dias_transcurridas
Double	ldo_n_pppssanmto, ldo_n_pppsaguasu, ldo_n_pppsmonito, ldo_n_pppsgestio
Double	ld_pi_n_costoestim, ldo_n_avanceesti, ldo_n_avancereal
Double	ldo_n_avancepf	,ldo_n_avanceef, ldo_n_avancepi,	ldo_n_avanceei	
Double	ll_n_pdirectae, ll_n_pindirecte,ll_n_ptotalest
String		ls_pi_nombre_proyecto, ls_pi_justificacion, ls_pi_descripcion, ls_pi_observacion, ls_pi_centro_gestor
String		ls_pi_c_cproyecto2, ls_pi_objetivo, ls_c_codigopmo, ls_c_dalias, ls_c_ddesestima
Long		ll_pi_n_cestadopry, ll_pi_financiamiento, ll_pi_n_codarea, ll_pi_n_codtipopro, ll_pi_n_unidadform, ll_pi_n_unidadejec, ll_pi_n_igpotarifa, ll_pi_n_jornadaest
Long		ll_pi_n_cnormaprio, ll_pi_n_codtipobra, ll_pi_n_codtipprog, ll_pi_n_ippmo, ll_pi_n_ippmi, ll_pi_n_iconvemvcs, ll_pi_n_codequipo
Date		ldt_pi_d_finicioest, ldt_pi_d_ffinest

string ls_proced, ls_habil, ls_contrato, ls_procsel, ls_cgis, ls_obs, ls_contra, ls_flg_apro,	ls_obs_apro
long   ll_tobra, ll_esquin, ll_tserv, ll_lotes, ll_cagua, ll_cdesa, ll_insp, ll_super, ll_pi_n_cproyprop//, ll_pi_n_codproyref Modify-127
date   ld_rec_obra, ld_rec_exp, ld_concgis
int      li_upd

dw_datos.AcceptText()
tab_1.tabpage_1.dw_detalle_poblacion.AcceptText()
tab_1.tabpage_3.dw_documentos_adj.AcceptText()

IF dw_datos.Rowcount() > 0 THEN	
	//Para guardar debe haber modificado el registro
	ll_numrowsc = dw_datos.ModifiedCount() + tab_1.tabpage_1.dw_detalle_poblacion.ModifiedCount() + tab_1.tabpage_3.dw_documentos_adj.ModifiedCount()
	IF is_adic_modif = 'M' THEN
		// wf_object_modificados_tab : Verificamos si los DW del TAB han sido modificados
		IF (ll_numrowsc <= 0 OR ISNULL(ll_numrowsc)) AND wf_object_modificados_tab() = FALSE THEN			
			MessageBox(dw_datos.title, 'Usuario no realizó ninguna modificación al registro.', Exclamation!)
			dw_datos.SetColumn('c_abreviatur')
			dw_datos.SetFocus()
			Return
		END IF
	END IF
	
	If wf_validar_campos() <> 1 Then Return // Validar campos obligatorios
	
	ll_fila = dw_datos.getrow()
	ll_pi_n_cproyecto = dw_datos.GetItemNumber(ll_fila, 'n_codexp')
	ll_pi_n_cproyprop = dw_datos.GetItemNumber(ll_fila, 'n_cproyecto')
	ls_pi_nombre_corto = Trim(dw_datos.GetItemString(ll_fila, 'c_abreviatur'))
	ls_pi_nombre_proyecto = Trim(dw_datos.GetItemString(ll_fila, 'c_dproyecto'))	
	ls_pi_letra = Trim(dw_datos.GetItemString(ll_fila, 'v_codexp_let'))
	ls_proced = dw_datos.object.v_proc_obra[1]
	ls_habil = dw_datos.GetItemString(ll_fila, 'v_cod_habilit')
	ll_tobra = dw_datos.GetItemNumber(ll_fila, 'n_cod_tobraterc')
	ld_rec_obra = Date(dw_datos.Object.d_frecobra[ll_fila])
	ld_rec_exp = Date(dw_datos.object.d_frecexp[ll_fila])
	ll_esquin = dw_datos.GetItemNumber(ll_fila, 'n_esquineros')
	ll_tserv = dw_datos.GetItemNumber(ll_fila, 'n_tipored')
	ll_lotes = dw_datos.GetItemNumber(ll_fila, 'n_nlotes')
	ll_cagua = dw_datos.GetItemNumber(ll_fila, 'n_conex_agua')
	ll_cdesa = dw_datos.GetItemNumber(ll_fila, 'n_conex_desa')
	ls_contra = dw_datos.GetItemString(ll_fila, 'v_ruc_cont')
	ls_contrato = dw_datos.GetItemString(ll_fila, 'v_nro_cont_obra')
	ls_procsel = dw_datos.GetItemString(ll_fila, 'v_nro_proc_sel')
	ll_insp = dw_datos.GetItemNumber(ll_fila, 'n_cod_insp')
	ll_super = dw_datos.GetItemNumber(ll_fila, 'n_cod_super')
	ls_cgis = dw_datos.GetItemString(ll_fila, 'v_cod_gis')
	ld_concgis = Date(dw_datos.object.d_fec_conc_gis[ll_fila])
	ls_obs = dw_datos.GetItemString(ll_fila, 'v_obs_obra')
	
	ls_flg_apro = dw_datos.GetItemString(ll_fila, 'v_flg_apro')
	ls_obs_apro = dw_datos.GetItemString(ll_fila, 'v_obs_apro')	

	ls_pi_justificacion = " "  //Trim(dw_datos.GetItemString(ll_fila, 'justificacion'))
	ls_pi_descripcion = " "  //Trim(dw_datos.GetItemString(ll_fila, 'descripcion'))
	ls_pi_observacion = Trim(dw_datos.GetItemString(ll_fila, 'c_dobs'))
	ls_pi_objetivo = " "  //Trim(dw_datos.GetItemString(ll_fila, 'objetivo'))
	ls_pi_centro_gestor = " "  //Trim(dw_datos.GetItemString(ll_fila, 'centro_gestor'))
	ll_pi_n_nprioridad = dw_datos.GetItemNumber(ll_fila, 'n_nprioridad')
	ll_pi_n_codclasepr = dw_datos.GetItemNumber(ll_fila, 'n_codclasepr')  //1
	ll_pi_n_codfasepr = dw_datos.GetItemNumber(ll_fila, 'n_codfasepr')
	ll_pi_n_codprocpr = dw_datos.GetItemNumber(ll_fila, 'n_codprocpr')
	ll_pi_n_csituacion = dw_datos.GetItemNumber(ll_fila, 'n_csituacion')
	ls_pi_c_cproyecto2 = Trim(dw_datos.GetItemString(ll_fila, 'c_cproyecto2'))
	ld_pi_n_costoestim = dw_datos.GetItemDecimal(ll_fila, 'n_costoestim')
	ll_pi_n_cestadopry = dw_datos.GetItemNumber(ll_fila, 'n_cestadopry')
	ll_pi_financiamiento = 0  //dw_datos.GetItemNumber(ll_fila, 'financiamiento')
	ll_pi_n_codarea = dw_datos.GetItemNumber(ll_fila, 'n_codarea')
	ll_pi_n_codtipprog = 11  //dw_datos.GetItemNumber(ll_fila, 'n_codtipprog')
	ll_pi_n_unidadform = dw_datos.GetItemNumber(ll_fila, 'n_unidadform')
	ll_pi_n_unidadejec = dw_datos.GetItemNumber(ll_fila, 'n_unidadejec')
	ll_pi_n_codtipopro = 0  //dw_datos.GetItemNumber(ll_fila, 'n_codtipopro')
	ll_pi_n_cnormaprio = 1  //dw_datos.GetItemNumber(ll_fila, 'n_cnormaprio')
	ll_pi_n_codtipobra = 1  //dw_datos.GetItemNumber(ll_fila, 'n_codtipobra')
	ll_pi_n_ippmo = dw_datos.GetItemNumber(ll_fila, 'N_IPPMO')
	ll_pi_n_ippmi = dw_datos.GetItemNumber(ll_fila, 'N_IPPMI')
	ll_pi_n_iconvemvcs = dw_datos.GetItemNumber(ll_fila, 'N_ICONVEMVCS')
	ll_pi_n_codequipo = dw_datos.GetItemNumber(ll_fila, 'n_codequipo')
	ll_pi_n_igpotarifa = 0  //dw_datos.GetItemNumber(ll_fila, 'n_igpotarifa')  //0
	ls_pi_c_cgpotarifa = " "  //Trim(dw_datos.GetItemString(ll_fila, 'c_cgpotarifa'))  //" "
	ldt_pi_d_finicioest = date(dw_datos.GetItemDateTime(ll_fila, 'd_finicioest'))
	ldt_pi_d_ffinest = date(dw_datos.GetItemDateTime(ll_fila, 'd_ffinest'))
	ll_pi_n_jornadaest = dw_datos.GetItemNumber(ll_fila, 'n_jornadaest')
	ldo_n_pppssanmto =0
	ldo_n_pppsaguasu = 0
	ldo_n_pppsmonito = 0
	ldo_n_pppsgestio = 0
	ls_c_codigopmo = " "  //Trim(dw_datos.GetItemString(ll_fila, 'c_codigopmo'))  //" "
	ldo_n_avanceesti = dw_datos.GetItemDecimal(ll_fila, 'n_avanceesti')
	ldo_n_avancereal = dw_datos.GetItemDecimal(ll_fila, 'n_avancereal')
	ldo_n_avancepf = dw_datos.GetItemDecimal(ll_fila, 'n_avancepf')
	ldo_n_avanceef = dw_datos.GetItemDecimal(ll_fila, 'n_avanceef')
	ldo_n_avancepi = dw_datos.GetItemDecimal(ll_fila, 'n_avancepi')
	ldo_n_avanceei = dw_datos.GetItemDecimal(ll_fila, 'n_avanceei')
	li_pi_n_estado = dw_datos.GetItemNumber(ll_fila, 'n_estado')
	ls_c_dalias = " "  //Trim(dw_datos.GetItemString(ll_fila, 'c_dalias'))  //" "
	ll_n_pdirectae = 0  //dw_datos.GetItemNumber(ll_fila, 'n_pdirectae')  //0
	ll_n_pindirecte = 0  //dw_datos.GetItemNumber(ll_fila, 'n_pindirecte')  //0
	ll_n_ptotalest = 0  //dw_datos.GetItemNumber(ll_fila, 'n_ptotalest')  //0
	ls_c_ddesestima = " "  //Trim(dw_datos.GetItemString(ll_fila, 'c_ddesestima'))  //" "
	ls_usuario = gs_cod_usuario
	
	//Modify-127
	long ll_equiporemitente
	string ls_pi_n_codproyref, ls_usuarioaprobador
	date ld_fechaprobador
	
	ls_pi_n_codproyref = dw_datos.GetItemString(ll_fila, 'n_codexpref')
	ll_equiporemitente = dw_datos.GetItemNumber(ll_fila, 'vequipo_remitente')
	
	IF ls_flg_apro = 'S' THEN 
		//ll_pi_n_codproyref = dw_datos.GetItemNumber(ll_fila, 'n_codexpref')
		ld_fechaprobador = f_fecha_servidor()//dw_datos.GetItemdateg(ll_fila, 'dfecaprobacion')
		ls_usuarioaprobador = gs_cod_usuario//dw_datos.GetItemString(ll_fila, 'vusuaprobador')
		//------------------
	END IF
	
	If isnull(ls_pi_nombre_corto) or ls_pi_nombre_corto = "" then ls_pi_nombre_corto = " "
	If isnull(ls_pi_nombre_proyecto) or ls_pi_nombre_proyecto = "" then ls_pi_nombre_proyecto = " "
	If isnull(ls_pi_letra) or ls_pi_letra = "" then ls_pi_letra = " "
	If isnull(ls_proced) or ls_proced = "" then ls_proced = " "
	If isnull(ls_habil) or ls_habil = "" then ls_habil = " "
	If isnull(ll_tobra) then ll_tobra = 0
	If isnull(ll_esquin) then ll_esquin = 0
	If isnull(ll_tserv) then ll_tserv = 0
	If isnull(ll_lotes) then ll_lotes = 0
	If isnull(ll_cagua) then ll_cagua = 0
	If isnull(ll_cdesa) then ll_cdesa = 0
	If isnull(ls_contra) or ls_contra = "" then ls_contra = "0"////*SED-FON-127 19.01.2023*
	If isnull(ls_contrato) or ls_contrato = "" then ls_contrato = " "
	If isnull(ls_procsel) or ls_procsel = "" then ls_procsel = " "	
	If isnull(ll_insp) then ll_insp = 0
	If isnull(ll_super) then ll_super = 0
	If isnull(ls_cgis) or ls_cgis = "" then ls_cgis = " "
	If isnull(ld_concgis) then ld_concgis = date('31/12/2999')
	If isnull(ls_obs) or ls_obs = "" then ls_obs = " "
	If isnull(ls_flg_apro) or ls_flg_apro = "" then ls_flg_apro = " "
	If isnull(ls_obs_apro) or ls_obs_apro = "" then ls_obs_apro = " "	
	If isnull(ls_pi_justificacion) or ls_pi_justificacion = "" then ls_pi_justificacion = " "
	If isnull(ls_pi_descripcion) or ls_pi_descripcion = "" then ls_pi_descripcion = " "
	If isnull(ls_pi_observacion) or ls_pi_observacion = "" then ls_pi_observacion = " "
	If isnull(ls_pi_objetivo) or ls_pi_objetivo = "" then ls_pi_objetivo = " "
	If isnull(ls_pi_centro_gestor) or ls_pi_centro_gestor = "" then ls_pi_centro_gestor = " "
	If isnull(ll_pi_n_nprioridad) then ll_pi_n_nprioridad = 0
	If isnull(ll_pi_n_codclasepr) then ll_pi_n_codclasepr = 0
	If isnull(ll_pi_n_codfasepr) then ll_pi_n_codfasepr = 0
	If isnull(ll_pi_n_codprocpr) then ll_pi_n_codprocpr = 0
	If isnull(ll_pi_n_csituacion) then ll_pi_n_csituacion = 0	
	If isnull(ls_pi_c_cproyecto2) or ls_pi_c_cproyecto2 = "" then ls_pi_c_cproyecto2 = " "
	If isnull(ld_pi_n_costoestim) then ld_pi_n_costoestim = 0
	If isnull(ll_pi_n_cestadopry) then ll_pi_n_cestadopry = 0
	If isnull(ll_pi_financiamiento) then ll_pi_financiamiento = 0
	If isnull(ll_pi_n_codarea) then ll_pi_n_codarea = 0
	If isnull(ll_pi_n_codtipprog) then ll_pi_n_codtipprog = 0
	If isnull(ll_pi_n_unidadform) then ll_pi_n_unidadform = 0
	If isnull(ll_pi_n_unidadejec) then ll_pi_n_unidadejec = 0
	If isnull(ll_pi_n_codtipopro) then ll_pi_n_codtipopro = 0
	If isnull(ll_pi_n_cnormaprio) then ll_pi_n_cnormaprio = 0
	If isnull(ll_pi_n_codtipobra) then ll_pi_n_codtipobra = 0
	If isnull(ll_pi_n_ippmo) then ll_pi_n_ippmo = 0
	If isnull(ll_pi_n_ippmi) then ll_pi_n_ippmi = 0
	If isnull(ll_pi_n_iconvemvcs) then ll_pi_n_iconvemvcs = 0
	If isnull(ll_pi_n_codequipo) then ll_pi_n_codequipo = 0
	If isnull(ll_pi_n_igpotarifa) then ll_pi_n_igpotarifa = 0
	If isnull(ls_pi_c_cgpotarifa) or ls_pi_c_cgpotarifa = "" then ls_pi_c_cgpotarifa = " "
	If isnull(ldt_pi_d_finicioest) then ldt_pi_d_finicioest = date('31/12/2999')
	If isnull(ldt_pi_d_ffinest) then ldt_pi_d_ffinest = date('31/12/2999')
	If isnull(ll_pi_n_jornadaest) then ll_pi_n_jornadaest = 0
	If isnull(ls_c_codigopmo) or ls_c_codigopmo = "" then ls_c_codigopmo = " "
	if isnull(ldo_n_avanceesti) then ldo_n_avanceesti = 0
	if isnull(ldo_n_avancereal) then ldo_n_avancereal = 0
	if isnull(ldo_n_avancepf) then ldo_n_avancepf = 0
	if isnull(ldo_n_avanceef) then ldo_n_avanceef = 0
	if isnull(ldo_n_avancepi) then ldo_n_avancepi = 0
	if isnull(ldo_n_avanceei) then ldo_n_avanceei = 0
	If isnull(li_pi_n_estado) then li_pi_n_estado = 0
	If IsNull(ls_c_dalias)or ls_c_dalias = "" then ls_c_dalias = " "
	if isnull(ll_n_pdirectae) then ll_n_pdirectae = 0
	if isnull(ll_n_pindirecte) then ll_n_pindirecte = 0
	if isnull(ll_n_ptotalest) then ll_n_ptotalest = 0	
	If IsNull(ls_c_ddesestima)or ls_c_ddesestima = "" then ls_c_ddesestima = " "	
	
	ll_codigo = ll_pi_n_cproyecto
	IF is_adic_modif = 'A' THEN ll_codigo = 0
	
	//Validar Duplicidad de Registro
	if dw_datos.object.v_proc_obra[1] = 'T' then
		li_return = wf_validar_duplicidad(ll_codigo, ls_pi_nombre_corto)
		If li_return >= 1 Then
			messagebox(dw_datos.Title, 'Validar Duplicidad: Los datos ingresados en el nombre ya se encuentran registrados.', Exclamation!)
			dw_datos.SetColumn('c_abreviatur')
			dw_datos.setfocus()
			SetPointer(Arrow!)
			Return
		End If
	end if	
	
	IF is_adic_modif = 'A' or is_adic_modif = 'P' THEN
		IF MessageBox(dw_datos.title, '¿Desea guardar los datos ingresados?', Question!,YesNo!) = 1 THEN
			// Cambiar el Picture del Puntero
			SetPointer(HourGlass!)
			
		
		
			ls_spbd = "USP_INS_PROYECTO_TERC"
			SQLCA.PKG_USP_INS_PROYECTO_TERC(ls_usuario, is_programa, li_pi_n_estado, ls_pi_nombre_corto, ls_pi_nombre_proyecto, ls_pi_justificacion, ls_pi_descripcion, ls_pi_observacion, ls_pi_centro_gestor, ll_pi_n_nprioridad, ll_pi_n_codclasepr, ls_pi_c_cproyecto2, ld_pi_n_costoestim, ll_pi_n_cestadopry, ll_pi_financiamiento, ll_pi_n_codarea, ll_pi_n_codtipopro, ll_pi_n_unidadform, ll_pi_n_unidadejec, ll_pi_n_cnormaprio, ll_pi_n_codtipobra, ll_pi_n_codtipprog, ll_pi_n_ippmo, ll_pi_n_ippmi, ll_pi_n_iconvemvcs, ll_pi_n_codequipo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion, ll_pi_n_igpotarifa, ls_pi_c_cgpotarifa, ldt_pi_d_finicioest, ldt_pi_d_ffinest, ll_pi_n_jornadaest, ls_pi_objetivo, ll_codproy_SAP, ll_anio_SAP, ldo_n_pppssanmto,ldo_n_pppsaguasu,ldo_n_pppsmonito,ldo_n_pppsgestio, ls_c_codigopmo, ldo_n_avanceesti, ldo_n_avancereal, ldo_n_avancepf,ldo_n_avanceef,ldo_n_avancepi,ldo_n_avanceei, ls_c_dalias, ll_n_pdirectae, ll_n_pindirecte, ll_n_ptotalest, ls_c_ddesestima, ls_pi_letra, ls_habil, ld_rec_exp, ld_rec_obra, ll_esquin, ll_lotes, ll_tserv, ll_tobra, ls_proced, ls_contrato, ls_procsel, ls_contra, ll_insp, ll_super, ls_cgis, ld_concgis, ls_obs, ll_cagua, ll_cdesa, ll_pi_n_cproyprop, ls_pi_n_codproyref, ls_flg_apro,	ls_obs_apro,ll_equiporemitente,ld_fechaprobador,ls_usuarioaprobador,  ll_codigo, ls_po_valor_retorno, ls_po_msg_retorno)//ll_equiporemitente,ld_fechaprobador,ls_usuarioaprobador,
			if trim(ls_po_valor_retorno) = "" then ls_po_valor_retorno = string(SQLCA.sqlcode)
			if trim(ls_po_msg_retorno) = "" then ls_po_msg_retorno =	SQLCA.sqlerrtext
			IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
				ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				MessageBox(dw_datos.title, "Error de inserción: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
				dw_datos.SetFocus()
				Return
			END IF
			dw_datos.object.n_codexp[1] = ll_codigo				

		ELSE
			dw_datos.SetFocus()
			Return
		END IF
			
	ELSE
		IF MessageBox(dw_datos.title,'¿Desea guardar los datos ingresados?',Question!,YesNo!) = 1 THEN
			// Cambiar el Picture del Puntero
			SetPointer(HourGlass!)
			
			//Para guardar debe haber modificado el registro
			ll_numrowsc = dw_datos.ModifiedCount() + tab_1.tabpage_1.dw_detalle_poblacion.ModifiedCount() + tab_1.tabpage_3.dw_documentos_adj.ModifiedCount()
			if ll_numrowsc > 0 then
				ls_spbd = "USP_UPD_PROYECTO_TERC"
				//Validar Concurrencia
				If wf_validar_concurrencia(ll_codigo)  = 0 Then
					SetPointer(Arrow!)
					Return
				End If

				SQLCA.PKG_USP_UPD_PROYECTO_TERC(ls_usuario, is_programa, li_pi_n_estado, ll_pi_n_cproyprop, ls_pi_nombre_corto, ls_pi_nombre_proyecto, ls_pi_justificacion, ls_pi_descripcion, ls_pi_observacion, ls_pi_centro_gestor, ll_pi_n_nprioridad, ll_pi_n_codclasepr, ls_pi_c_cproyecto2, ld_pi_n_costoestim, ll_pi_n_cestadopry, ll_pi_financiamiento, ll_pi_n_codarea, ll_pi_n_codtipopro, ll_pi_n_unidadform, ll_pi_n_unidadejec, ll_pi_n_cnormaprio, ll_pi_n_codtipobra, ll_pi_n_codtipprog, ll_pi_n_ippmo, ll_pi_n_ippmi, ll_pi_n_iconvemvcs, ll_pi_n_codequipo, ll_pi_n_codfasepr, ll_pi_n_codprocpr, ll_pi_n_csituacion, ll_pi_n_igpotarifa, ls_pi_c_cgpotarifa, ldt_pi_d_finicioest, ldt_pi_d_ffinest, ll_pi_n_jornadaest, ls_pi_objetivo, ll_codproy_SAP, ll_anio_SAP, ldo_n_pppssanmto,ldo_n_pppsaguasu,ldo_n_pppsmonito,ldo_n_pppsgestio, ls_c_codigopmo, ldo_n_avanceesti, ldo_n_avancereal, ldo_n_avancepf, ldo_n_avanceef, ldo_n_avancepi, ldo_n_avanceei, ls_c_dalias, ll_n_pdirectae, ll_n_pindirecte, ll_n_ptotalest, ls_c_ddesestima, ls_pi_letra, ls_habil, ld_rec_exp, ld_rec_obra, ll_esquin, ll_lotes, ll_tserv, ll_tobra, ls_proced, ls_contrato, ls_procsel, ls_contra, ll_insp, ll_super, ls_cgis, ld_concgis, ls_obs, ll_cagua, ll_cdesa, ll_codigo, ls_pi_n_codproyref, ls_flg_apro,	ls_obs_apro, ll_equiporemitente,ld_fechaprobador,ls_usuarioaprobador,ls_po_valor_retorno, ls_po_msg_retorno) //ll_equiporemitente,ld_fechaprobador,ls_usuarioaprobador,
				if trim(ls_po_valor_retorno) = "" then ls_po_valor_retorno = string(SQLCA.sqlcode)
				if trim(ls_po_msg_retorno) = "" then ls_po_msg_retorno =	SQLCA.sqlerrtext					
				IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
					ROLLBACK USING SQLCA;
					SetPointer(Arrow!)
					MessageBox(dw_datos.title, "Error de Actualización: Error en el Procedure " + ls_spbd + ".   ~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
					dw_datos.SetFocus()
					Return
				END IF				
			end if
		ELSE
			dw_datos.SetFocus()
			Return
		END IF
	END IF
	
	//Para crear carpeta base del proyecto en caso no exista
	ls_carpetabase_proyecto = f_crea_carpetabase_proyecto_terc(ll_codigo)
	
	for ll_fila = 1 to tab_1.tabpage_1.dw_detalle_poblacion.rowcount()
		 tab_1.tabpage_1.dw_detalle_poblacion.object.n_codexp[ll_fila] = ll_codigo
	next
	
	if dw_datos.object.v_proc_obra[1] = 'T' then
		string ls_docname, ls_ext, ls_codcarp, ls_codnomb, ls_tipodoc, ls_secuencia, ls_adjunto
		int      li_filenum
		if tab_1.tabpage_3.dw_documentos_adj.rowcount() > 0 then
			for ll_fila = 1 to tab_1.tabpage_3.dw_documentos_adj.rowcount()
				if tab_1.tabpage_3.dw_documentos_adj.GetItemStatus(ll_fila, 0, Primary!) = New! or tab_1.tabpage_3.dw_documentos_adj.GetItemStatus(ll_fila, 0, Primary!) = NewModified! then
					ls_docname = tab_1.tabpage_3.dw_documentos_adj.object.c_dffileadj[ll_fila]
					ls_ext = mid(ls_docname, pos(ls_docname, '.', len(ls_docname) - 5))
					ls_codcarp = string(ll_codigo, "0000000000;(0000000000);**********;empty")
					ls_codnomb = string(ll_codigo, "0000000;(0000000);*******;empty")
					ls_tipodoc = string(tab_1.tabpage_3.dw_documentos_adj.object.n_ctipodocco[ll_fila], "000;(000);***;empty")
					ls_secuencia = string(ll_fila, "0000;(0000);****;empty")
					ls_adjunto = is_ruta + ls_codcarp + '\' + ls_codnomb + ls_tipodoc + ls_secuencia +ls_ext
					li_filenum = FileCopy(ls_docname, ls_adjunto, true)
					tab_1.tabpage_3.dw_documentos_adj.object.c_dffileadj[ll_fila] = ls_adjunto
					tab_1.tabpage_3.dw_documentos_adj.object.n_codexp[ll_fila] = ll_codigo
				end if	
			next
		end if	
	else
		if tab_1.tabpage_3.dw_documentos_adj.rowcount() > 0 then
			for ll_fila = 1 to tab_1.tabpage_3.dw_documentos_adj.rowcount()
				tab_1.tabpage_3.dw_documentos_adj.object.n_codexp[ll_fila] = ll_codigo
			next
		end if	
	end if
	

	

		li_upd = tab_1.tabpage_1.dw_detalle_poblacion.Update()
	if li_upd = 1 then
		li_upd = tab_1.tabpage_3.dw_documentos_adj.Update()
		if li_upd = 1 then
//			MessageBox("Aviso", 'Se Grabó Satisfactoriamente', Exclamation!)
		else
			ROLLBACK USING SQLCA;
			MessageBox(dw_datos.title, "No se pudo registrar documentos adjuntos", Stopsign!)
			RETURN
		end if	
	else
		ROLLBACK USING SQLCA;
		MessageBox(dw_datos.title, "No se pudo registrar población afectada", Stopsign!)
		RETURN
	end if
	
	COMMIT USING SQLCA;
	ib_boton = true

	SetPointer(Arrow!)
	MessageBox(dw_datos.title, 'Se grabaron los datos correctamente.', Information!)
	
	string ls_usuaprobador
	date ld_dateaprobador  
	int li_result 
	
	IF IsValid(w_mnto_proyecto_tercero) = TRUE THEN 			
		 w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.Retrieve()
		IF is_adic_modif = 'M' THEN
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.scrolltorow(long(is_fila))
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.SetRow(long(is_Fila))
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.SelectRow(0,false)
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.SelectRow(long(is_fila),true)
		ELSE
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.scrolltorow(1)
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.SetRow(1)
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.SelectRow(0,false)
			w_mnto_proyecto_tercero.tab_mnto.tp_mnto.dw_datos.SelectRow(1,true)
		 END IF
		 IF ls_flg_apro = 'S' THEN
			 li_result = wf_obtener_datosaprobador(ll_codigo,ls_usuaprobador,ld_dateaprobador)
		
		 	IF li_result = 1 then 
				dw_datos.object.r_1.visible = false
				 dw_datos.object.dfecaprobacion[1] =  ld_dateaprobador
				 dw_datos.object.vusuaprobador[1] = ls_usuaprobador
			else
				dw_datos.object.r_1.visible = true
			end if
		END IF
	END IF
	
	
	


	ii_return = 1
	IF is_tipo = 'V' THEN  //si el mnto es llamado de otra ventana que no sea la que corresponda
		Close(Parent)
		return
	END IF

	dw_datos.SetItemStatus(dw_datos.Getrow(), 0, Primary!, NotModified!)
	// Cuando se graban los datos seteamos la variable de instancia a su valor INICIAL
	ib_insert = false
	ib_boton = false
ELSE
	Messagebox(dw_datos.title, 'No existe registros.', exclamation!)
	Return
END IF
ib_boton = false
end event

type dw_datos from datawindow within w_edt_proyecto_tercero
event type integer ue_dddw ( string ps_columna,  datawindowchild pdwc_object )
integer x = 32
integer width = 3973
integer height = 1652
integer taborder = 130
string title = "Proyectos"
string dataobject = "dw_edt_proyecto_tercero"
boolean border = false
end type

event buttonclicked;/*-----------------------------------------------------------------------------------------------------------
Autor		    				: Canvia
Descripción / Objetivo : Actualizacion de nuevos campos Eq. Remitente / CodExpAsociado
Fecha		    				: 16.01.19
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
cayauja		 20.03.23			SED-FON-127 (RSIS03,RSIS04,RSIS05)
--------------------------------------------------------------------------------------------------------------*/

str_argumentos lstr_arg

This.accepttext( )
Choose Case dwo.Name
	Case 'b_equipo'
		lstr_arg.arg_string[1] = "Buscar Equipo"
		lstr_arg.arg_string[2] = "dw_edt_proyecto_busq_equipo"
		lstr_arg.arg_string[3] = "ncodarea"
		lstr_arg.arg_string[4] = "vdescripcion"	
		lstr_arg.arg_string[5] = "cod_unidad_area"			
		lstr_arg.arg_integer[1] = 3  // Indicador de datos a recuperar
		lstr_arg.arg_long[1] = 0  // Indicador de parámetro de filtrado de datos	
		openwithparm (w_bqd_general, lstr_arg)
		lstr_arg = Message.PowerObjectParm
		IF lstr_arg.arg_string[1] = "C" THEN RETURN		
		if Isnull(This.Object.n_codequipo[1]) or (This.Object.n_codequipo[Row] <> long(lstr_arg.arg_string[1])) then
			dw_datos.object.n_codequipo[1] = long(lstr_arg.arg_string[1])
			dw_datos.object.equipo[1] = lstr_arg.arg_string[2]
			dw_datos.object.n_codarea[1] = long(lstr_arg.arg_string[3])  //Código área sera igual al correspondiente código unidad de la tabla gpo_unidades
		end if
         
		If dw_datos.object.equipo[1] = 'NO ASOCIADO' then 
			f_protegecol(dw_datos, 'vequipo_remitente', 'N', 'S')
			dw_datos.modify("vequipo_remitente.TabSequence=500 ")
			f_protegecol(dw_datos, 'equipo', 'S', 'S')
		ELSE

			f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')
			dw_datos.modify("vequipo_remitente.TabSequence=0 ")
			f_protegecol(dw_datos, 'equipo', 'N', 'S')
			dw_datos.setitem(1,'vequipo_remitente',0)
		END IF
		
//					If ls_equipo = 'SUB COMITE' then 
//						dw_datos.setitem(1,'equipo','NO ASOCIADO')
//						f_protegecol(dw_datos, 'vequipo_remitente', 'N', 'S')
//						f_protegecol(dw_datos, 'equipo', 'S', 'S')
//					//	dw_datos.object.b_equipo.enabled = false
//					ELSE
//						f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')
//						f_protegecol(dw_datos, 'equipo', 'N', 'S')
//					//	dw_datos.object.b_equipo.enabled = TRUE
//					END IF


			
		dw_datos.SetFocus()
		dw_datos.accepttext( )
	CASE  'b_contrata'
		lstr_arg.arg_string[1] = "Búsqueda de Contratista"
		lstr_arg.arg_string[2] = "dw_bqd_recursos_activos"
		lstr_arg.arg_string[3] = "n_codrecurso"
		lstr_arg.arg_string[4] = "c_drecurso"
		lstr_arg.arg_integer[1] = 2  // Indicador de datos a recuperar
		lstr_arg.arg_long[1] = 0  // Indicador de parámetro de filtrado de datos
		openwithparm(w_bqd_general, lstr_arg)
		lstr_arg = Message.PowerObjectParm
		if lstr_arg.arg_string[1] = "C" then return
		object.v_ruc_cont[1] = lstr_arg.arg_string[1]
		object.contratista[1] = lstr_arg.arg_string[2]
		SetFocus()
		
	CASE  'b_supervisor'
		lstr_arg.arg_string[1] = "Búsqueda de Supervisor"
		lstr_arg.arg_string[2] = "dw_bqd_recursos_activos"
		lstr_arg.arg_string[3] = "n_codrecurso"
		lstr_arg.arg_string[4] = "c_drecurso"
		lstr_arg.arg_integer[1] = 2  // Indicador de datos a recuperar
		lstr_arg.arg_long[1] = 0  // Indicador de parámetro de filtrado de datos
		openwithparm(w_bqd_general, lstr_arg)
		lstr_arg = Message.PowerObjectParm
		if lstr_arg.arg_string[1] = "C" then return
		object.n_cod_super[1] = long(lstr_arg.arg_string[1])
		object.supervisor[1] = lstr_arg.arg_string[2]
		SetFocus()
		
	CASE  'b_inspector'
		lstr_arg.arg_string[1] = "Búsqueda de Inspector"
		lstr_arg.arg_string[2] = "dw_bqd_recursos_activos"
		lstr_arg.arg_string[3] = "n_codrecurso"
		lstr_arg.arg_string[4] = "c_drecurso"
		lstr_arg.arg_integer[1] = 2  // Indicador de datos a recuperar
		lstr_arg.arg_long[1] = 0  // Indicador de parámetro de filtrado de datos
		openwithparm(w_bqd_general, lstr_arg)
		lstr_arg = Message.PowerObjectParm
		if lstr_arg.arg_string[1] = "C" then return
		object.n_cod_insp[1] = long(lstr_arg.arg_string[1])
		object.inspector[1] = lstr_arg.arg_string[2]
		SetFocus()
End Choose
end event

event itemchanged;///--------------------------------------------------------------------
//Autor		    					: Carlos Ayauja Alvarez
//Descripción / Objetivo 		:  Evento itemchanged
//Fecha		    					: 10-01-2023
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 		Fecha		         	Descripción
//--------------------------------------------------------------------------------------------------------------
//cayauja			10-01-2023			Se codifica en el campo v_flg_apro
//--------------------------------------------------------------------------------------------------------------

string ls_flg_aprob,ls_proced
long ln_valor
string ls_equipo

This.accepttext( )

	if  dwo.Name = 'v_flg_apro' then 
			ls_flg_aprob = dw_datos.object.v_flg_apro[1]
		
//		Choose Case  gi_cod_perfil 
//			CASE 1 
//			  IF ls_flg_aprob = 'S' then 
//				f_protegecol(dw_datos, 'v_cod_habilit', 'S', 'S')
//				f_protegecol(dw_datos, 'n_cod_tobraterc', 'S', 'S')
//				f_protegecol(dw_datos, 'd_frecobra', 'S', 'S')
//				f_protegecol(dw_datos, 'd_frecexp', 'S', 'S')
//				f_protegecol(dw_datos, 'n_esquineros', 'S', 'S')
//				f_protegecol(dw_datos, 'n_tipored', 'S', 'S')
//				f_protegecol(dw_datos, 'n_nlotes', 'S', 'S')
//				f_protegecol(dw_datos, 'n_conex_agua', 'S', 'S')
//				f_protegecol(dw_datos, 'n_conex_desa', 'S', 'S')
//				f_protegecol(dw_datos, 'v_cod_gis', 'S', 'S')
//				f_protegecol(dw_datos, 'd_fec_conc_gis', 'S', 'S')
//				f_protegecol(dw_datos, 'v_obs_obra', 'S', 'S')
//				f_protegecol(dw_datos, 'equipo', 'N', 'N')
//				f_protegecol(dw_datos, 'contratista', 'S', 'S')
//				f_protegecol(dw_datos, 'supervisor', 'S', 'S')
//				f_protegecol(dw_datos, 'inspector', 'S', 'S')
//				f_protegecol(dw_datos, 'v_obs_apro', 'S', 'S')
//				f_protegecol(dw_datos, 'c_dproyecto', 'S', 'S')
//				f_protegecol(dw_datos, 'c_abreviatur', 'S', 'S')
//				f_protegecol(dw_datos, 'v_nro_cont_obra', 'S', 'S')
//				f_protegecol(dw_datos, 'v_nro_proc_sel', 'S', 'S')
//				f_protegecol(dw_datos, 'v_proc_obra', 'S', 'S')
//				f_protegecol(dw_datos, 'c_abreviatur', 'S', 'S')
//				f_protegecol(dw_datos, 'n_codexpref', 'S', 'S')
//				f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')//add 	dw_datos.object.b_equipo.enabled = true 
//
//				dw_datos.object.b_equipo.enabled = TRUE
//				dw_datos.object.b_contrata.enabled = false
//				dw_datos.object.b_inspector.enabled = false
//				dw_datos.object.b_supervisor.enabled = false	
//			ELSE
//					f_protegecol(dw_datos, 'v_flg_apro', 'N', 'N')
//					f_protegecol(dw_datos, 'v_obs_apro', 'N', 'S')
//				END IF
//		END CHOOSE
	END IF
	
	IF dwo.Name = 'v_proc_obra' THEN
		ls_proced = dw_datos.object.v_proc_obra[1]
		IF ls_flg_aprob <> 'S' then 

				if ls_proced = 'T' then				
						//BLOQUEADOS
						f_protegecol(dw_datos, 'v_nro_cont_obra', 'S', 'S')
						dw_datos.setitem( 1, 'v_nro_cont_obra', '')
						dw_datos.object.b_supervisor.enabled = false
						f_protegecol(dw_datos, 'v_nro_proc_sel', 'S', 'S')
						dw_datos.setitem( 1, 'v_nro_proc_sel', '')
						f_protegecol(dw_datos, 'supervisor', 'S', 'S')
						dw_datos.object.b_contrata.enabled = false
						dw_datos.setitem( 1, 'supervisor', '')
						
						//DESBLOQUEADOS
						f_protegecol(dw_datos, 'c_dproyecto', 'N', 'S')
						f_protegecol(dw_datos, 'c_abreviatur', 'N', 'S')
						f_protegecol(dw_datos, 'inspector', 'N', 'S')
						dw_datos.object.b_inspector.enabled = true
					else

						//BLOQUEADOS
						f_protegecol(dw_datos, 'inspector', 'S', 'S')
						dw_datos.object.b_inspector.enabled = false
						dw_datos.setitem( 1, 'inspector', '')
						
						//DESBLOQUEADOS											
						f_protegecol(dw_datos, 'v_nro_cont_obra', 'N', 'S')
						f_protegecol(dw_datos, 'v_nro_proc_sel', 'N', 'S')
						f_protegecol(dw_datos, 'supervisor', 'N', 'S')
						dw_datos.object.b_supervisor.enabled = TRUE 
					end if
					
					ls_equipo = dw_datos.getitemstring(1,'equipo')
					
					ln_valor   = f_validar_perfil(121,string(gi_cod_perfil)) //SUPERVISOR
					if ln_valor > 0 then 
						dw_datos.object.b_equipo.enabled = true
						
						If ls_equipo = 'NO ASOCIADO' then 
							dw_datos.setitem(1,'equipo','NO ASOCIADO')
							f_protegecol(dw_datos, 'vequipo_remitente', 'N', 'S')
							f_protegecol(dw_datos, 'equipo', 'S', 'S')
						//	dw_datos.object.b_equipo.enabled = false 
						ELSE
							f_protegecol(dw_datos, 'vequipo_remitente', 'S', 'S')
							f_protegecol(dw_datos, 'equipo', 'N', 'S')
							//dw_datos.object.b_equipo.enabled = true 
						END IF
					end if
//					ln_valor   = f_validar_perfil(116,string(gi_cod_perfil)) //MANTENIMIENTO
					
					
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_insert.enabled = true
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_delete.enabled = true
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_provincia.enabled = true
			tab_1.tabpage_1.dw_detalle_poblacion.object.b_dist.enabled = true
			tab_1.tabpage_3.dw_documentos_adj.object.b_insert.enabled = true
			tab_1.tabpage_3.dw_documentos_adj.object.b_delete.enabled = true
			
			f_protegecol(dw_datos, 'v_cod_habilit', 'N', 'S')
			f_protegecol(dw_datos, 'n_cod_tobraterc', 'N', 'S')
			f_protegecol(dw_datos, 'd_frecobra', 'N', 'S')
			f_protegecol(dw_datos, 'd_frecexp', 'N', 'S')
			f_protegecol(dw_datos, 'n_esquineros', 'N', 'S')
			f_protegecol(dw_datos, 'n_tipored', 'N', 'S')
			f_protegecol(dw_datos, 'n_nlotes', 'N', 'S')
			f_protegecol(dw_datos, 'n_conex_agua', 'N', 'S')
			f_protegecol(dw_datos, 'n_conex_desa', 'N', 'S')
			f_protegecol(dw_datos, 'v_cod_gis', 'N', 'S')
			f_protegecol(dw_datos, 'd_fec_conc_gis', 'N', 'S')
			f_protegecol(dw_datos, 'v_obs_obra', 'N', 'S')
			f_protegecol(dw_datos, 'contratista', 'S', 'S')
			f_protegecol(dw_datos, 'v_flg_apro', 'N', 'S')
			f_protegecol(dw_datos, 'v_obs_apro', 'N', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'departamento', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'provincia', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'distrito', 'S', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'c_lochaburba', 'N', 'S')
			f_protegecol(tab_1.tabpage_1.dw_detalle_poblacion, 'n_loteurba', 'N', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_ctipodocco', 'N', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_desfileadj', 'N', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'c_dffileadj', 'S', 'S')
			f_protegecol(tab_1.tabpage_3.dw_documentos_adj, 'n_tipofile', 'S', 'S')
		ELSE
		//	f_protegecol(dw_datos, 'v_proc_obra', 'N', 'S')
		END IF
	END IF
end event

