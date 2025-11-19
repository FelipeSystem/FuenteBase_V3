$PBExportHeader$w_mnto_proyecto_tercero.srw
$PBExportComments$Mantenimiento a la Tabla de sucursales
forward
global type w_mnto_proyecto_tercero from w_base_mnto
end type
type dw_filtro from datawindow within w_mnto_proyecto_tercero
end type
type dw_1 from datawindow within w_mnto_proyecto_tercero
end type
type pb_1 from picturebutton within w_mnto_proyecto_tercero
end type
type pb_limpiar from picturebutton within w_mnto_proyecto_tercero
end type
end forward

global type w_mnto_proyecto_tercero from w_base_mnto
integer width = 5070
integer height = 2356
string title = "Mantenimiento de Obras de Terceros"
long backcolor = 15780518
integer unitsperline = 2
integer unitspercolumn = 2
boolean clientedge = false
boolean center = true
event ue_consultar ( )
dw_filtro dw_filtro
dw_1 dw_1
pb_1 pb_1
pb_limpiar pb_limpiar
end type
global w_mnto_proyecto_tercero w_mnto_proyecto_tercero

type prototypes
//CLASE DE PROYECTO
//subroutine PKG_USP_INS_CLASEPROYECTO(string pi_a_usucre, date pi_a_feccre, string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref long po_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_CLASEPROYECTO"
//subroutine PKG_USP_UPD_CLASEPROYECTO(string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_CLASEPROYECTO"
//subroutine PKG_USP_DEL_CLASEPROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_CLASEPROYECTO"
//subroutine PKG_USP_SEL_CLASEPROYECTO_ALL(long p_ncodlineaproducto, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_SEL_CLASEPROYECTO_ALL"
//subroutine PKG_USP_SEL_CLASEPROYECTO_BYID(long p_ncodlineaproducto, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_SEL_CLASEPROYECTO_BYID"

end prototypes

type variables
str_argumentos	istr_proyecto
w_edt_proyecto iw_detalle
w_preview 		iw_preview
String 		     is_sort
end variables

forward prototypes
public function integer wf_integridad_referencial (string ps_tabla, string ps_columna, long pl_codigo, string ps_evento)
public function integer wf_filtro_limpiar ()
public function string wf_obtener_area ()
public function integer wf_validar_perfil (integer an_codexp)
end prototypes

event ue_consultar();//*SED-FON-127 18.01.2023*
Long 	  LL_Fila, ll_codigo
Integer li_estado
String   ls_fila
long ll_valor, ln_valor

IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN
	LL_Fila = tab_mnto.tp_mnto.dw_datos.GetRow()
	ls_fila = Right('000000' + trim(string(ll_fila)), 6)	
	ll_codigo = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_codexp')
	li_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_estado')
	
	//ll_valor = wf_validar_perfil(ll_codigo) //*SED-FON-127 18.01.2023*
	ll_valor = f_validar_area_usuproy(ll_codigo) //*SED-FON-127 26.01.2023*
	
	IF ll_valor > 0 then //*SED-FON-127 18.01.2023*
		IF li_estado <> 1 THEN
			OpensheetWithParm(w_edt_proyecto_tercero, 'MC' + ls_fila + string(ll_codigo), W_PRINCIPAL, 0, Original!)
		ELSE
			ln_valor = 0
			
			ln_valor   = f_validar_perfil(121,string(gi_cod_perfil)) //SUPERVISOR
			IF ln_valor > 0 THEN //gi_cod_perfil =  1 THEN		
				OpensheetWithParm(w_edt_proyecto_tercero, 'C' + iS_Tipo_Acceso + ls_fila + string(ll_codigo), W_PRINCIPAL, 0, Original!)
			END IF
				
			ln_valor = 0
			ln_valor   = f_validar_perfil(116,string(gi_cod_perfil)) //MANTENIMIENTO
			IF ln_valor > 0 THEN 
				OpensheetWithParm(w_edt_proyecto_tercero, 'M' + iS_Tipo_Acceso + ls_fila + string(ll_codigo), W_PRINCIPAL, 0, Original!)
			END IF
			
		END IF
		w_edt_proyecto_tercero.is_nombremenu = is_nombremenu
	END IF//*SED-FON-127 18.01.2023*
END IF
end event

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

public function integer wf_filtro_limpiar ();dw_filtro.object.cod_exp[1] = 0
dw_filtro.Object.cod_tipo_obra[1] = 0
dw_filtro.object.proyecto[1] = ''
dw_filtro.object.distrito[1]=''
dw_filtro.object.habilitacion[1] = ''

//*Fin SED-FON-127 16.01.2023*
istr_proyecto.arg_integer[1] = 0
istr_proyecto.arg_integer[2] = 0
istr_proyecto.arg_string[1] = ''
istr_proyecto.arg_string[2] = ''
istr_proyecto.arg_string[3] = ''

dw_filtro.setitem( 1,'fecha_ini', today())
dw_filtro.setitem( 1,'fecha_fin', today())

tab_mnto.tp_mnto.dw_datos.setFilter("")
tab_mnto.tp_mnto.dw_datos.filter()

return 0
//*SED-FON-127 16.01.2023*



end function

public function string wf_obtener_area ();//*SED-FON-127 18.01.2023*
string ls_abre,ls_valor
long ll_count

ls_valor = " "

DECLARE c_area CURSOR FOR

select C_ABREVIATUR 
from gpo_parametros 
where n_parampadre = 52
AND N_ESTADO = 1;

OPEN c_area;
FETCH c_area INTO :ls_abre;
do while sqlca.sqlcode = 0
//	ls_valor = ls_valor + "'" + ls_abre + "',"
//	FETCH c_area INTO :ls_abre;
	SELECT NVL(COUNT(*),0) //--U.VCODUSUARIO,U.VDESCRIPCION,S.VDESCRIPCION,S.VABREVIATURA
	INTO :ll_count
	FROM USUARIO U INNER JOIN S_GUIA.AREA S ON U.NCODAREA = S.NCODAREA
	WHERE  S.vabreviatura in (:ls_abre) //('EO', 'EPE', 'ET-N', 'ET-C', 'ET-S', 'EOMR-SJL', 'EDP', 'ERPrim', 'EOMRs')
	AND U.VCODUSUARIO = :gs_cod_usuario;
	
	IF ll_count > 0 then 
		ls_valor = '1'
		exit
	else
		ls_valor = '0'
	end if
	FETCH c_area into :ls_abre;
loop
CLOSE c_area;

//ls_valor = mid(ls_valor,1,len(ls_valor) - 1)
//ls_valor = ls_valor + ""

return ls_valor
//FIN  SED-FON-015 cayauja
end function

public function integer wf_validar_perfil (integer an_codexp);//*SED-FON-127 18.01.2023*

long ln_codarea,ln_codequipo

 SELECT NCODAREA 
    INTO :ln_codarea
  FROM USUARIO 
WHERE VCODUSUARIO = :gs_cod_usuario;

SELECT   nvl(count(*), 0)
INTO  :ln_codequipo
FROM  gpo_proyecto_terc n
WHERE N_CODEXP = :an_codexp
     AND N_CODEQUIPO = :ln_codarea ; 


return ln_codequipo
end function

on w_mnto_proyecto_tercero.create
int iCurrent
call super::create
this.dw_filtro=create dw_filtro
this.dw_1=create dw_1
this.pb_1=create pb_1
this.pb_limpiar=create pb_limpiar
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_filtro
this.Control[iCurrent+2]=this.dw_1
this.Control[iCurrent+3]=this.pb_1
this.Control[iCurrent+4]=this.pb_limpiar
end on

on w_mnto_proyecto_tercero.destroy
call super::destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.dw_filtro)
destroy(this.dw_1)
destroy(this.pb_1)
destroy(this.pb_limpiar)
end on

event open;/*-----------------------------------------------------------------------------------------------------------
Autor		    				: Canvia
Descripción / Objetivo : Permitir gestionar obras de terceros
Fecha		    				: 14.01.19
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
canvia          14.01.19		    Versión inicial
cayauja		 20.03.23			SED-FON-127 (RSIS06,RSIS09,RSIS10,RSIS13,RSIS14,RSIS15,RSIS17,RSIS18,,RSIS19)
--------------------------------------------------------------------------------------------------------------*/

String   ls_opcion
Integer li_pos
Long    ll_Height, ll_Width

f_habilita_opciones('N')
This.Title = 'Mantenimiento de Expedientes de Obras'
This.x = 0
This.y = 0
tab_mnto.tp_mnto.text	= 'Expedientes de Obras'

ls_opcion = Message.StringParm
is_nombremenu = ls_opcion
f_habilita_acciones_menu(is_nombremenu, is_tipo_acceso)

tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
tab_mnto.tp_mnto.dw_datos.Retrieve()
iS_Order = tab_mnto.tp_mnto.dw_datos.Describe("#1.Name")
tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)

st_error_busqueda.x = st_1.x
st_error_busqueda.y = st_1.y - 84

ll_Height = w_principal.WorkSpaceHeight()
ll_Width = w_principal.WorkSpaceWidth()

This.width = ll_Width - 270
This.height = ll_Height - 250

tab_mnto.width = width - 50
tab_mnto.height = height - 400
tab_mnto.tp_mnto.dw_datos.width = width - 150
tab_mnto.tp_mnto.dw_datos.height = height - tab_mnto.tp_mnto.dw_datos.y - 580

dw_filtro.insertrow(0)
dw_filtro.event ue_dddw('open')
dw_filtro.event ue_carga_filtro('open')

istr_proyecto.arg_integer[1] = dw_filtro.getitemnumber(dw_filtro.getrow( ), 'cod_exp')
istr_proyecto.arg_integer[2] = dw_filtro.getitemnumber(dw_filtro.getrow( ), 'cod_tipo_obra')

tab_mnto.tp_mnto.dw_datos.SetFocus()
//INICIO *SED-FON-127 16.01.2023*
m_base_mnto.m_registro.m_anular.toolbaritemvisible	= false 
m_base_mnto.m_registro.m_recuperar.toolbaritemvisible	= false 
m_base_mnto.m_registro.m_borrar.toolbaritemvisible	= false 
m_base_mnto.m_registro.m_activar.toolbaritemvisible	= false
 
INTEGER ln_count
string ls_valor 

ls_valor = '0'
ls_valor = wf_obtener_area()

IF ls_valor = '0' THEN 
	m_base_mnto.m_registro.m_nuevo.Enabled	= false 
ELSE
	m_base_mnto.m_registro.m_nuevo.Enabled	= TRUE
END IF
//FIN *SED-FON-127 16.01.2023*
end event

event ue_preliminar;call super::ue_preliminar;IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN
	iuo_previo.is_dataobject = 'dw_rpt_proyecto_tercero'	
	OpenSheetWithParm(iw_preview, iuo_previo, W_PRINCIPAL, 0, Original!)
END IF
end event

event ue_modificar;call super::ue_modificar;//*SED-FON-127 18.01.2023*
Long 	  LL_Fila, ll_codigo
Integer li_estado
String   ls_fila
long ll_valor, LN_VALOR

IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN
	LL_Fila = tab_mnto.tp_mnto.dw_datos.GetRow()
	ls_fila = Right('000000' + trim(string(ll_fila)), 6)	
	ll_codigo = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_codexp')
	li_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_estado')
	
	//ll_valor = wf_validar_perfil(ll_codigo) //*SED-FON-127 18.01.2023*
	ll_valor = f_validar_area_usuproy(ll_codigo) //*SED-FON-127 26.01.2023*
	ln_valor = 0
	ln_valor   = f_validar_perfil(121,string(gi_cod_perfil)) //SUPERVISOR
	IF ln_valor > 0 THEN //	IF gi_cod_perfil =  1 THEN //SUPERVISOR	
		//modo editable
		OpensheetWithParm(w_edt_proyecto_tercero, 'M' + iS_Tipo_Acceso + ls_fila + string(ll_codigo), W_PRINCIPAL, 0, Original!)	
	END IF
	
	ln_valor = 0	
	ln_valor   = f_validar_perfil(116,string(gi_cod_perfil)) //MANTENIMIENTO	
	IF ln_valor > 0 then 
	//	ELSEif gi_cod_perfil =  2 THEN //mantenim
		IF ll_valor > 0 then //*SED-FON-127 18.01.2023*
			IF li_estado <> 1 THEN
				OpensheetWithParm(w_edt_proyecto_tercero, 'MC' + ls_fila + string(ll_codigo), W_PRINCIPAL, 0, Original!)
			ELSE
				//MANTENIMIENTO Y OTROS
					OpensheetWithParm(w_edt_proyecto_tercero, 'M' + iS_Tipo_Acceso + ls_fila + string(ll_codigo), W_PRINCIPAL, 0, Original!)
			END IF
			w_edt_proyecto_tercero.is_nombremenu = is_nombremenu
		ELSE
			OpensheetWithParm(w_edt_proyecto_tercero, 'C' + iS_Tipo_Acceso + ls_fila + string(ll_codigo), W_PRINCIPAL, 0, Original!)	
		END IF
		//*SED-FON-127 18.01.2023*
	END IF
END IF
end event

event ue_borrar;call super::ue_borrar;Long		LL_Fila, ll_pi_n_cproyecto
String 	ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno = Space(5), 	ls_po_msg_retorno = Space(250), ls_tabla = 'GPO_PROYECTO_TERC', ls_columna = 'n_codexp'
Integer	li_pi_n_estado

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN
	LL_Fila = tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_pi_n_cproyecto = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_codexp')
	li_pi_n_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_estado')
	ls_pi_a_nomprg = Upper(This.ClassName())
	ls_pi_a_usumod = gs_cod_usuario
	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title, '¿Desea borrar el registro?', Question!, YesNo!) = 1 THEN
		IF  Isvalid(w_edt_proyecto_tercero) THEN
			MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Debe cerrar la ventana de edición~npara borrar el registro.', Exclamation!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		// Validar Integridad referencial
		if wf_integridad_referencial(ls_tabla, ls_columna, ll_pi_n_cproyecto, 'B') = -1 then
			Return
		end if
		li_pi_n_estado = 2
		SQLCA.PKG_USP_DEL_PROYECTO_TERC(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ls_po_valor_retorno, ls_po_msg_retorno)
		if trim(ls_po_valor_retorno) = "" then ls_po_valor_retorno = string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) = "" then ls_po_msg_retorno =	SQLCA.sqlerrtext
		IF sqlca.sqlcode = -1 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Registro no se puede borrar por error en el proceso~rUSP_DEL_PROYECTO_TERC '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Se Borró el registro correctamente.', Information!)		
	END IF
END IF
end event

event ue_adicionar;call super::ue_adicionar;///--------------------------------------------------------------------
//Autor		    					: Carlos Ayauja Alvarez
//Descripción / Objetivo 		: Modificar Evento ue_adicionar
//Fecha		    					: 10-01-2023
//--------------------------------------------------------------------------------------------------------------
//Modificaciones:
//Id.	Persona 		Fecha		         	Descripción
//--------------------------------------------------------------------------------------------------------------
//cayauja			10-01-2023			Se valida al insertar registros (Perfil de Mantenimiento)
//--------------------------------------------------------------------------------------------------------------

String ls_codigo
s_arg lstr_arg, lstr_arg2
long ln_valor
ln_valor = 0			
ln_valor   = f_validar_perfil(116,string(gi_cod_perfil)) //MANTENIMIENTO
IF ln_valor > 0 then //IF gi_cod_perfil = 2 THEN  //--- Add 10.01.2023
OpenWithParm(w_sel_tipo_proy, lstr_arg)
	if Isvalid(Message.PowerObjectParm) then
		lstr_arg = Message.PowerObjectParm
		if lstr_arg.s[1] = 'P' then
			OpenWithParm(w_list_proyectos, lstr_arg)
			lstr_arg2 = Message.PowerObjectParm
			if Isvalid(lstr_arg2) then
				OpensheetWithParm(w_edt_proyecto_tercero, 'P' + 'M' + lstr_arg2.s[1] + string(lstr_arg2.l[1]), W_PRINCIPAL, 0, Original!)
				w_edt_proyecto_tercero.is_nombremenu = is_nombremenu
			end if
		end if
		if lstr_arg.s[1] = 'T' then
			OpensheetWithParm(w_edt_proyecto_tercero, 'A' + is_tipo_acceso + ls_codigo, W_PRINCIPAL, 0, Original!)
			w_edt_proyecto_tercero.is_nombremenu = is_nombremenu	
		end if
	end if
//INI--- Add 10.01.2023
//ELSE
//
//	MessaGEbox("Aviso","El usuario no cuenta con el Perfil de Mantenimiento")
END IF
//FIN--- Add 10.01.2023

end event

event ue_activar;call super::ue_activar;Long 	  LL_Fila, ll_pi_n_cproyecto
Integer li_pi_n_estado
string   ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno = Space(5), ls_po_msg_retorno = Space(250)



IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN
	LL_Fila = tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_pi_n_cproyecto = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_codexp')
	li_pi_n_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_estado')
	ls_pi_a_nomprg = this.classname()
	ls_pi_a_usumod = gs_cod_usuario
	IF li_pi_n_estado = 1 then
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Registro figura con estado "ACTIVO"', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF
	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title, '¿Desea Activar el dato seleccionado?', Question!, YesNo!) = 1 THEN
		IF  Isvalid(w_edt_proyecto) THEN
			MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Registro no se puede Activar, deberá primero cerrar la ventana de Actualización!', Exclamation!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		li_pi_n_estado = 1
		SQLCA.PKG_USP_DEL_PROYECTO_TERC(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ls_po_valor_retorno, ls_po_msg_retorno)
		if trim(ls_po_valor_retorno) = "" then ls_po_valor_retorno = string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) = "" then ls_po_msg_retorno =	SQLCA.sqlerrtext
		IF sqlca.sqlcode =-1 or integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede Activar por error en el proceso~rUSP_DEL_PROYECTO_TERC ' + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Se Activó el registro correctamente.', Information!)
	END IF
END IF
end event

event ue_anular;call super::ue_anular;Long 	  LL_Fila, ll_pi_n_cproyecto
String   ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno = Space(5), 	ls_po_msg_retorno = Space(250), ls_tabla = 'GPO_PROYECTO_TERC', ls_columna = 'n_codexp'
Integer li_pi_n_estado

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN
	LL_Fila = tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_pi_n_cproyecto = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_codexp')
	li_pi_n_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_estado')
	ls_pi_a_nomprg = Upper(This.ClassName())
	ls_pi_a_usumod = gs_cod_usuario	
	IF li_pi_n_estado = 0 then
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Registro figura con estado "INACTIVO".', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF	
	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title, '¿Desea Inactivar el registro?', Question!, YesNo!) = 1 THEN
		IF  Isvalid(w_edt_proyecto) THEN 
			MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Debe cerrar la ventana de edición~npara Inactivar el registro.', Exclamation!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		// Validar Integridad referencial
		if wf_integridad_referencial(ls_tabla, ls_columna, ll_pi_n_cproyecto, 'I') = -1 then
			Return
		end if		
		li_pi_n_estado = 0
		SQLCA.PKG_USP_DEL_PROYECTO_TERC(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_pi_n_cproyecto, ls_po_valor_retorno, ls_po_msg_retorno) 
		if trim(ls_po_valor_retorno) = "" then ls_po_valor_retorno = string(SQLCA.sqlcode)
		if trim(ls_po_msg_retorno) = "" then ls_po_msg_retorno =	SQLCA.sqlerrtext		
		IF sqlca.sqlcode = -1 or integer(ls_po_valor_retorno) < 0  THEN
			ROLLBACK USING SQLCA;
		     MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Registro no se puede Inactivar por error en el proceso~rUSP_DEL_PROYECTO_TERC '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF
		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title, 'Se Inactivó el registro correctamente.', Information!)
	END IF
END IF
end event

event close;call super::close;If IsValid(iw_preview) then
	close(iw_preview)
End if
If IsValid(w_edt_proyecto_tercero) then
	w_edt_proyecto_tercero.ib_close = true
	close(w_edt_proyecto_tercero)
End if
end event

event ue_recuperar;call super::ue_recuperar;dw_filtro.event ue_carga_filtro('open')
tab_mnto.tp_mnto.dw_datos.SetFilter('')
tab_mnto.tp_mnto.dw_datos.Filter()
tab_mnto.tp_mnto.dw_datos.SetSort("n_codexp ASC")
tab_mnto.tp_mnto.dw_datos.Sort()
end event

event ue_exportar;////////////////////////////---------------------- *SED-FON-127 17.01.2023*(RSIS13)

Integer li_ret, li_rc
String ls_filename , ls_named , ls_path
Long ll_handle

//DATASTORE ds_proyectotercero_rpt
//ds_proyectotercero_rpt = CREATE DATASTORE
//ds_proyectotercero_rpt.dataobject = "dw_mto_proyecto_tercero_rpt"
//ds_proyectotercero_rpt.SetTransobject( sqlca)
//
//
//ds_proyectotercero_rpt.retrieve()

dw_1.dataobject = "dw_mto_proyecto_tercero_exp"
dw_1.setTransobject(SQLCA)
dw_1.retrieve()

IF dw_1.rowcount() > 0 THEN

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
		li_ret = uf_save_dw_as_excel(dw_1, ls_filename)
		IF li_ret = 1 THEN
			MessageBox(gs_nom_sistema, "Se exportó la información correctamente a excel.", Information!)
		ELSE
			MessageBox(gs_nom_sistema, "Existió un error al exportar la información a excel.", StopSign!)
		END IF
	END IF
END IF

dw_1.reset()

//f_exporta_a_excel(tab_mnto.tp_mnto.dw_datos)
end event

event ue_filtrar;//IF tab_mnto.tp_mnto.dw_datos.rowcount() > 0 THEN
//*SED-FON-127 18.01.2023*(RSIS15)
	istr_filter.dw = tab_mnto.tp_mnto.dw_datos
	OpenWithParm(w_filter_terc, istr_filter)//w_filter_terc
	istr_filter = Message.PowerObjectParm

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

type st_error_busqueda from w_base_mnto`st_error_busqueda within w_mnto_proyecto_tercero
end type

type dw_reporte from w_base_mnto`dw_reporte within w_mnto_proyecto_tercero
integer x = 4654
integer y = 52
integer width = 375
integer height = 128
string dataobject = "dw_rpt_proyecto_tercero"
end type

type pb_find from w_base_mnto`pb_find within w_mnto_proyecto_tercero
boolean visible = false
integer x = 1755
integer y = 2016
end type

type em_texto from w_base_mnto`em_texto within w_mnto_proyecto_tercero
boolean visible = false
integer x = 622
integer y = 2016
integer width = 1102
string mask = "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
end type

type st_1 from w_base_mnto`st_1 within w_mnto_proyecto_tercero
boolean visible = false
integer x = 183
integer y = 2016
end type

type tab_mnto from w_base_mnto`tab_mnto within w_mnto_proyecto_tercero
integer y = 408
integer width = 4937
integer height = 1736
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
integer height = 1604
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
string title = "Bandeja de Expedientes de Obras"
string dataobject = "dw_mto_proyecto_tercero"
end type

event dw_datos::doubleclicked;call super::doubleclicked;Long ll_valor =0

IF dwo.Type = "column" THEN
//	ll_valor = wf_validar_perfil(this.object.n_codexp[row]) //*SED-FON-127 18.01.2023*
//	ll_valor = f_validar_area_usuproy(this.object.n_codexp[row]) //*SED-FON-127 26.01.2023*
	//if ll_valor > 0 then
		w_mnto_proyecto_tercero.TriggerEvent('ue_modificar')
		//w_mnto_proyecto_tercero.TriggerEvent('ue_consultar')
//	end if
End If
end event

event dw_datos::clicked;String ls_name, ls_colname, ls_orden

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

//String ls_old_sort, ls_column, ls_cab
//Char   lc_sort
//
///* Verifica cuando el usuario hace click en la cabecera */
// IF Right(dwo.Name,2) = '_t' THEN
//	 ls_cab = string(dwo.band)
//	 if ls_cab = "header" then
//	  dwo.pointer="mano.cur"
//	 end if
//	
//	 ls_column = LEFT(dwo.Name, LEN(String(dwo.Name)) - 2)
// 	 ls_old_sort = this.Describe("Datawindow.Table.sort")
//	 IF ls_column = LEFT(ls_old_sort, LEN(ls_old_sort) - 2) THEN
//		 lc_sort = RIGHT(ls_old_sort, 1)
//			IF lc_sort = 'A' THEN
//			 	lc_sort = 'D'
//			ELSE
//				lc_sort = 'A'
//			END IF
//			this.SetSort(ls_column + " " + lc_sort)
//	ELSE
//		this.SetSort(ls_column + " A")
//	END IF
//	this.Sort()
//Else
//	if row = 0 then return
//	this.selectrow(0, false)
//	this.selectrow(row, true)
//	this.setrow(row)
//END IF
end event

type dw_filtro from datawindow within w_mnto_proyecto_tercero
event type integer ue_dddw ( string ps_columna )
event ue_carga_filtro ( string ps_columna )
integer x = 37
integer y = 32
integer width = 4091
integer height = 360
integer taborder = 30
boolean bringtotop = true
string title = "none"
string dataobject = "dw_ext_proyecto_terc_filtro"
boolean border = false
boolean livescroll = true
end type

event type integer ue_dddw(string ps_columna);DataWindowChild ldwc_objeto

this.accepttext()

Choose case lower(ps_columna)
	Case 'open'
		dw_filtro.getchild('cod_tipo_obra', ldwc_objeto)
		ldwc_objeto.settransobject(sqlca)
		ldwc_objeto.retrieve()
		dw_filtro.setitem( 1,'fecha_ini', today())
		dw_filtro.setitem( 1,'fecha_fin', today())
End Choose

Return 1
end event

event ue_carga_filtro(string ps_columna);//*SED-FON-127 16.01.2023*


String ls_filtro
integer li_codexp



this.accepttext()

// Según el tipo de argumento asignamos a las variables de instancia sus valores respectivos, para su reutilización
// Almacenamos los datos seleccionados dentro de la estructura "istr_proyecto"
if lower(ps_columna) = 'open' then
   dw_filtro.Object.cod_exp[1] = 0
   dw_filtro.Object.cod_tipo_obra[1] = 0
   dw_filtro.Object.habilitacion[1] = ""	
   dw_filtro.Object.proyecto[1] = ""
   dw_filtro.Object.distrito[1] = ""
   return
elseif lower(ps_columna) = 'cod_exp' then
	istr_proyecto.arg_integer[1] = this.getitemnumber(dw_filtro.getrow(), 'cod_exp')
elseif lower(ps_columna) = 'cod_tipo_obra' then
	istr_proyecto.arg_integer[2] = this.getitemnumber(dw_filtro.getrow(), 'cod_tipo_obra')
elseif lower(ps_columna) = 'habilitacion' then
	istr_proyecto.arg_string[1] = TRIM(this.getitemString(dw_filtro.getrow() , 'habilitacion'))
	istr_proyecto.arg_string[2] = TRIM(this.getitemString(dw_filtro.getrow() , 'proyecto'))
	istr_proyecto.arg_string[3] = TRIM(this.getitemString(dw_filtro.getrow() , 'distrito')) //*INICIO SED-FON-127 16.01.2023* 
elseif lower(ps_columna) = 'proyecto' then
	istr_proyecto.arg_string[2] = TRIM(this.getitemString(dw_filtro.getrow() , 'proyecto'))
	istr_proyecto.arg_string[1] = TRIM(this.getitemString(dw_filtro.getrow() , 'habilitacion'))
	istr_proyecto.arg_string[3] = TRIM(this.getitemString(dw_filtro.getrow() , 'distrito')) //*INICIO SED-FON-127 16.01.2023* 
//*INICIO SED-FON-127 16.01.2023*
elseif 	lower(ps_columna) = 'distrito' then
	istr_proyecto.arg_string[3] = TRIM(this.getitemString(dw_filtro.getrow() , 'distrito'))
	istr_proyecto.arg_string[2] = TRIM(this.getitemString(dw_filtro.getrow() , 'proyecto'))//*INICIO SED-FON-127 16.01.2023*
	istr_proyecto.arg_string[1] = TRIM(this.getitemString(dw_filtro.getrow() , 'habilitacion'))//*INICIO SED-FON-127 16.01.2023*
	
	
//*FIN SED-FON-127 16.01.2023*
end if
 
// Armamos el filtro según los datos seleccionados
if istr_proyecto.arg_integer[1] > 0 then
   //ls_filtro = ls_filtro + "N_CODEXP = " + string(istr_proyecto.arg_integer[1]) + " and "
	li_codexp = istr_proyecto.arg_integer[1]
	ls_filtro = ls_filtro + "(N_CODEXP = " + string(istr_proyecto.arg_integer[1]) + " OR N_CODEXPREF = '" + string(li_codexp) + "') and "
end if
if istr_proyecto.arg_integer[2] > 0 then
	ls_filtro =	ls_filtro + "N_COD_TOBRATERC = " + string(istr_proyecto.arg_integer[2]) + " and "
end if
if upperbound(istr_proyecto.arg_String[]) > 0 then
	if len(trim(istr_proyecto.arg_String[1])) > 0 then
		ls_filtro =	ls_filtro + "(UPPER(habilitacion) like '%" + istr_proyecto.arg_String[1] + "%')" + " and "
	end if
end if
if upperbound(istr_proyecto.arg_String[]) > 0 then
	if len(trim(istr_proyecto.arg_String[2])) > 0 then
		ls_filtro =	ls_filtro + "(UPPER(c_dproyecto) like '%" + istr_proyecto.arg_String[2] + "%')" + " and "
	end if
end if
//*INICIO SED-FON-127 16.01.2023*
if upperbound(istr_proyecto.arg_String[]) > 0 then
	if len(trim(istr_proyecto.arg_String[3])) > 0 then
		ls_filtro =	ls_filtro + "(UPPER(distrito) like '%" + istr_proyecto.arg_String[3] + "%')"
	end if
end if

//*FIN SED-FON-127 16.01.2023*
if lower(Right(trim(ls_filtro), 3)) = 'and' then
	ls_filtro = MID( TRIM(ls_filtro), 1, len(trim(ls_filtro)) - 3)
end if

tab_mnto.tp_mnto.dw_datos.setFilter("")
tab_mnto.tp_mnto.dw_datos.filter()
tab_mnto.tp_mnto.dw_datos.setFilter(ls_filtro)
tab_mnto.tp_mnto.dw_datos.filter()

end event

event itemchanged;Choose Case GetcolumnName()
	Case 'cod_exp'
		this.event ue_carga_filtro('cod_exp')
	
	Case 'cod_tipo_obra'
		this.event ue_dddw('cod_tipo_obra')
		this.event ue_carga_filtro('cod_tipo_obra')
End Choose
end event

event editchanged;//*SED-FON-127 16.01.2023*
this.accepttext()

Choose Case GetcolumnName()
	Case 'habilitacion'
		istr_proyecto.arg_string[1] = ""
		this.event ue_carga_filtro('habilitacion')
		
	Case 'proyecto'
		istr_proyecto.arg_string[2] = ""
		this.event ue_carga_filtro('proyecto')
//*inicio SED-FON-127 16.01.2023*		
	Case 'distrito'
		istr_proyecto.arg_string[3] = ""
		this.event ue_carga_filtro('distrito')
//*Fin SED-FON-127 16.01.2023*
End Choose
end event

type dw_1 from datawindow within w_mnto_proyecto_tercero
boolean visible = false
integer x = 4366
integer y = 188
integer width = 315
integer height = 120
integer taborder = 20
boolean bringtotop = true
string title = "none"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type pb_1 from picturebutton within w_mnto_proyecto_tercero
integer x = 3895
integer y = 268
integer width = 119
integer height = 92
integer taborder = 30
boolean bringtotop = true
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "none"
string picturename = "Custom062!"
alignment htextalign = left!
end type

event clicked;Date		ld_ini_proy, ld_fin_proy
string 	ls_filtro

//*SED-FON-127 19.01.2023*

ld_ini_proy = dw_filtro.GetItemDate(dw_filtro.GetRow(), 'fecha_ini')
ld_fin_proy = dw_filtro.GetItemDate(dw_filtro.GetRow(), 'fecha_fin')

IF date(dw_filtro.object.fecha_ini[1]) > ld_fin_proy THEN	
	MessageBox(dw_filtro.title,'La Fecha Inicio  no pueder ser mayor a la fecha final', Exclamation!)
	return 0
END IF	 

IF date(dw_filtro.object.fecha_fin[1]) < ld_ini_proy THEN	
	MessageBox(dw_filtro.title,'La Fecha final  no pueder ser menor a la fecha inicio', Exclamation!)
	return 0
END IF

//ls_filtro = 'd_frecexp >= date('+ string(ld_ini_proy,"dd/mm/yyyy") + ' ) and d_frecexp <= date('+ string(ld_fin_proy,"dd/mm/yyyy")+' )'
//ls_filtro = 'd_frecexp >= Date ("'+String ( ld_ini_proy,"dd/mm/yyyy")+'") and d_frecexp <= Date ("'+string(ld_fin_proy,"dd/mm/yyyy")+'")'
//ls_filtro = 'd_frecexp >= Date ("'+String ( ld_ini_proy,"dd/mm/yyyy")+'")'  //and d_frecexp <= '"+string(ld_fin_proy,"dd/mm/yyyy") + "'"
ls_filtro = "d_frecobra >= date('" + string (ld_ini_proy,'dd/mm/yyyy') + "') and d_frecobra <= date('"+ string(ld_fin_proy,'dd/mm/yyyy' ) + "')" 

tab_mnto.tp_mnto.dw_datos.setFilter("")
tab_mnto.tp_mnto.dw_datos.filter()
tab_mnto.tp_mnto.dw_datos.setFilter(ls_filtro)
//dw_filtro.setFilter(ls_filtro)
tab_mnto.tp_mnto.dw_datos.filter()

end event

type pb_limpiar from picturebutton within w_mnto_proyecto_tercero
integer x = 4142
integer y = 232
integer width = 421
integer height = 128
integer taborder = 40
boolean bringtotop = true
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string picturename = "imagenes\Limpiar.jpg"
string disabledname = "imagenes\Limpiar_disable.jpg"
alignment htextalign = left!
end type

event clicked;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Clicked - Invoca a la funcion para limpiar filtro de busqueda
Fecha		    : 04-10-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		04-10-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

wf_filtro_limpiar()
end event

