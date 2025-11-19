$PBExportHeader$w_mnto_informemensualproy.srw
$PBExportComments$Formulario de Informe Mensual de Proy
forward
global type w_mnto_informemensualproy from w_base_mnto
end type
type dw_filtro from datawindow within w_mnto_informemensualproy
end type
type cb_generar from commandbutton within w_mnto_informemensualproy
end type
type cb_validar from commandbutton within w_mnto_informemensualproy
end type
type cb_aprobar from commandbutton within w_mnto_informemensualproy
end type
type gb_1 from groupbox within w_mnto_informemensualproy
end type
type gb_2 from groupbox within w_mnto_informemensualproy
end type
end forward

global type w_mnto_informemensualproy from w_base_mnto
integer width = 6071
integer height = 1804
long backcolor = 15780518
dw_filtro dw_filtro
cb_generar cb_generar
cb_validar cb_validar
cb_aprobar cb_aprobar
gb_1 gb_1
gb_2 gb_2
end type
global w_mnto_informemensualproy w_mnto_informemensualproy

type variables
Long il_anio
String is_mes

boolean ib_buscar
String il_generador = 'GEN_INF_MEN' , il_validar = 'VAL_INF_MEN', il_aprobar = 'APRO_INF_MEN'
end variables

forward prototypes
public function integer wf_validar_campos ()
public function string wf_validar_usuario ()
end prototypes

public function integer wf_validar_campos ();

Long ll_n_anio
String ls_n_mes

//Año
ll_n_anio = dw_filtro.getitemnumber(1, 'n_anio')

//Validar Campo Obligatorio
IF ll_n_anio=0 OR IsNull(ll_n_anio) THEN
	MessageBox('Ingreso Año','Debe ingresar el Año.', Exclamation!)
	dw_filtro.SetColumn('n_anio')
	dw_filtro.SetFocus()
	Return 0
ELSEIF len(String(ll_n_anio)) <> 4 THEN
	MessageBox('Ingreso Año','Debe ingresar 4 digitos.', Exclamation!)
	dw_filtro.SetColumn('n_anio')
	dw_filtro.SetFocus()
	Return 0	
END IF

//mes
ls_n_mes = dw_filtro.getitemstring(1, 'n_mes')

//Validar Campo Obligatorio
IF len(ls_n_mes)=0 OR IsNull(ls_n_mes) THEN
	MessageBox('Ingreso Mes','Debe seleccionar el mes.', Exclamation!)
	dw_filtro.SetColumn('n_mes')
	dw_filtro.SetFocus()
	Return 0
END IF
end function

public function string wf_validar_usuario ();//*SED-FON-127 18.01.2023*
string ls_valor
long ln_parampadre , ln_count

SELECT nvl(count(*),0)
INTO :ln_count
FROM GPO_PARAMETROS A INNER JOIN GPO_PARAMETROS B ON A.N_CPARAMETRO = B.N_PARAMPADRE
WHERE b.C_VALOR = :gs_cod_usuario   and b.n_estado  = 1 ;

IF ln_count = 1 then 

SELECT A.C_VALOR//n_parampadre
INTO :ls_valor
FROM GPO_PARAMETROS A INNER JOIN GPO_PARAMETROS B ON A.N_CPARAMETRO = B.N_PARAMPADRE
WHERE B.C_VALOR = :gs_cod_usuario  and b.n_estado  = 1;

//select c_valor 
//into :ls_valor
//from gpo_parametros 
//where N_CPARAMETRO = :ln_parampadre ;

else
	ls_valor = 'CONSULTA'
end if

return ls_valor
//FIN  SED-FON-015 cayauja

end function

event open;/*
Autor		    					: Carlos Ayauja
Descripción / Objetivo 	: Construccion del formulario de Informe Mensual de Proyecto de Obras
Fecha		    					: 10-03-2023
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
cayauja		20.03.23			SED-FON-127 (RSIS33,RSIS34,RSIS35,RSIS36,RSIS37)
--------------------------------------------------------------------------------------------------------------
*/

//SED-FON-127

This.Settoolbar( 1, false)

f_habilita_opciones('N') 

String ls_opcion
Integer li_pos

This.Title	 = ' Informe de Gestión mensual de los Proyectos y Obras'
This.x=0
This.y=0
tab_mnto.tp_mnto.text	='Informe Mensual'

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

This.width = ll_Width - 300
This.height = ll_Height - 250

tab_mnto.width = width - 150 
tab_mnto.height = height - 400
tab_mnto.tp_mnto.dw_datos.width = width - 200
tab_mnto.tp_mnto.dw_datos.height = height - tab_mnto.tp_mnto.dw_datos.y - 580
//Redimensionamiento de ventana - FIN

dw_filtro.insertrow(0)

m_base_mnto.m_registro.m_nuevo.toolbaritemvisible		= false 
m_base_mnto.m_registro.m_modificar.toolbaritemvisible	= false 
m_base_mnto.m_registro.m_anular.toolbaritemvisible		= false 
m_base_mnto.m_registro.m_filtrar.toolbaritemvisible			= false 
m_base_mnto.m_registro.m_exportar.toolbaritemvisible		= false 
m_base_mnto.m_registro.m_vistaprevia.toolbaritemvisible	= false 
m_base_mnto.m_registro.m_borrar.toolbaritemvisible		= false 
m_base_mnto.m_registro.m_activar.toolbaritemvisible		= false
m_base_mnto.m_registro.m_nuevo.Enabled					= false 

m_base_mnto.m_registro.m_recuperar.enabled = true

string ls_obtener_rol
//--------------------

ls_obtener_rol  = wf_validar_usuario()
//----
IF ls_obtener_rol =  il_generador THEN
	cb_generar.enabled = true
	cb_validar.enabled = false
	cb_aprobar.enabled = false
	
END IF

IF ls_obtener_rol = il_validar THEN
	cb_generar.enabled = false
	cb_validar.enabled = true
	cb_aprobar.enabled = false
END IF

 IF ls_obtener_rol = il_aprobar THEN
	cb_generar.enabled = false
	cb_validar.enabled = false
	cb_aprobar.enabled = true
	m_base_mnto.m_registro.m_recuperar.enabled = false
 END IF
 
 IF ls_obtener_rol = 'CONSULTA' or Isnull(ls_obtener_rol) THEN 
	cb_generar.enabled = false
	cb_validar.enabled = false
	cb_aprobar.enabled = false
	m_base_mnto.m_registro.m_recuperar.enabled = false
END IF
end event

on w_mnto_informemensualproy.create
int iCurrent
call super::create
this.dw_filtro=create dw_filtro
this.cb_generar=create cb_generar
this.cb_validar=create cb_validar
this.cb_aprobar=create cb_aprobar
this.gb_1=create gb_1
this.gb_2=create gb_2
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_filtro
this.Control[iCurrent+2]=this.cb_generar
this.Control[iCurrent+3]=this.cb_validar
this.Control[iCurrent+4]=this.cb_aprobar
this.Control[iCurrent+5]=this.gb_1
this.Control[iCurrent+6]=this.gb_2
end on

on w_mnto_informemensualproy.destroy
call super::destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.dw_filtro)
destroy(this.cb_generar)
destroy(this.cb_validar)
destroy(this.cb_aprobar)
destroy(this.gb_1)
destroy(this.gb_2)
end on

event ue_modificar;call super::ue_modificar;	//*SED-FON-127 02.03.2023*
Long 	  LL_Fila
Integer li_estado
String   ls_fila
long ll_valor, LN_VALOR
str_argumentos  lstr_arg

Long ll_codigoproy,ll_mes,ll_anio,ln_count
ll_mes= 0
ll_anio = 0
string ls_tiempo, ls_observaciones


//Verificar que existen registros en la grilla
IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN
	LL_Fila = tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_codigoproy = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'c_codinterno')
	ll_mes 	  	  = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_anio')
	ll_anio 	       = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_mes')
	
	// Estado del registro.
	li_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(LL_Fila, 'n_estado')
			IF li_estado <> 3 THEN
				OpenWithParm(w_edt_informemensual_proy, lstr_arg)
					
					IF Isvalid(Message.PowerObjectParm) THEN
						setPointer(HourGlass!)
						lstr_arg 	= Message.PowerObjectParm
						ls_Tiempo = lstr_arg.arg_string[1]
						ls_Observaciones = lstr_arg.arg_string[2]
						
						SELECT NVL(COUNT(*),0)
						INTO :ln_count
						FROM SGPO.GPO_INFORMEPROYECTO
						WHERE C_CODINTERNO = :ll_codigoproy
						AND N_ANIO =  :ll_mes
						AND N_MES = :ll_anio;
						
						IF ln_count = 1 THEN
							UPDATE SGPO.GPO_INFORMEPROYECTO
							SET C_TIEMPO 		= :ls_Tiempo,
								  C_COMENTARIO 	= :ls_observaciones
							WHERE C_CODINTERNO = :ll_codigoproy
							AND N_ANIO =  :ll_mes
							AND N_MES = :ll_anio;
							
							IF SQLCA.SQLCode <> 0 THEN
								ROLLBACK USING SQLCA;
								MessageBox(THIS.title, "Error al Actualizar el distrito.  " + SQLCA.sqlerrtext , Stopsign!)
								Return 
							END IF					
						COMMIT;
						MessageBox(THIS.title, "Se  actualizaron los campos con exito ", Information!)
						END IF
						SetPointer(UpArrow!)
					END IF
				this.event ue_recuperar( )
				
			ELSE
					Messagebox("Aviso", "El registro se encuentra Aprobado")
			END IF
END IF







end event

event ue_recuperar;//dw_filtro.reset()
//dw_filtro.insertrow(0)
//
//String ls_colname
//
//tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
//tab_mnto.tp_mnto.dw_datos.Reset()
//ls_colname = is_order + "_t.Color = '8388608'" //Color navy
//tab_mnto.tp_mnto.dw_datos.Modify(ls_colname)
//tab_mnto.tp_mnto.dw_datos.Retrieve()
//tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)
//tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)
//st_error_busqueda.visible = False
//
//ib_buscar = false
//
//tab_mnto.tp_mnto.dw_datos.setfilter("")
//tab_mnto.tp_mnto.dw_datos.filter()

Long ll_fila, ll_codigo,ll_total,ll_data, ll_null, li_sqlca
Integer li_estado
long ll_anio, ll_mes

STRING ls_spbd,ls_po_valor_retorno = space(5), ls_po_msg_retorno= space(250)
setnull(ll_null)



if ib_buscar  then
	IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN

	ll_fila  = tab_mnto.tp_mnto.dw_datos.GetRow()

	ll_codigo         = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'c_codinterno')
	li_estado         = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_estado')
	ll_anio			= tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_anio')
	ll_mes			= tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_mes')
	

		ls_spbd = 'USP_UPD_INFPROY_MENSUAL'
		SQLCA.PKG_USP_UPD_INFPROY_MENSUAL( ll_anio,ll_mes,ll_codigo,li_estado,gs_cod_usuario_bd,ls_po_valor_retorno,ls_po_msg_retorno) 
		
		li_sqlca = sqlca.sqlcode
		
		IF li_sqlca <> 0 or integer(ls_po_valor_retorno) = 0 THEN 
			ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
				MessageBox("Aviso", " Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return
		END IF
		
		COMMIT USING SQLCA;
		SetPointer(Arrow!)
		tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
		MessageBox("Aviso",'N° Proyecto:' +string(ll_codigo) +' - Se actualizaron los datos correctamente.', Information!)
		
		dw_filtro.reset()
		dw_filtro.insertrow(0)

		tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
		tab_mnto.tp_mnto.dw_datos.Reset()	
		tab_mnto.tp_mnto.dw_datos.Retrieve()
		tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)
		tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)
		ib_buscar = false
		tab_mnto.tp_mnto.dw_datos.setfilter("")
		tab_mnto.tp_mnto.dw_datos.filter()
		SetPointer(UpArrow!)
		
	END IF
else
	Messagebox("Aviso","Aplique el Filtro antes de Validar los registros")
end if




end event

type st_error_busqueda from w_base_mnto`st_error_busqueda within w_mnto_informemensualproy
end type

type dw_reporte from w_base_mnto`dw_reporte within w_mnto_informemensualproy
end type

type pb_find from w_base_mnto`pb_find within w_mnto_informemensualproy
integer x = 1545
integer y = 80
integer weight = 700
end type

event pb_find::clicked;
str_argumentos lstr_arg

If wf_validar_campos() <> 1 Then Return // Validar campos obligatorios

dw_filtro.AcceptText()

//lstr_arg.arg_long[1]     = dw_filtro.object.n_anio[1]
//lstr_arg.arg_string[1]	  = dw_filtro.object.n_mes[1]
//IF dw_filtro.object.n_mes[1] = '12' THEN 
//	lstr_arg.arg_long[2]     = dw_filtro.object.n_anio[1] + 1
//	lstr_arg.arg_string[2]	  = '01'
//ELSE
//	lstr_arg.arg_long[2]     = dw_filtro.object.n_anio[1]
//	lstr_arg.arg_string[2]	  = String(long(dw_filtro.object.n_mes[1]) + 1)
//END IF
//lstr_arg.arg_string[3]	  = dw_filtro.describe("Evaluate('LookUpDisplay(n_mes)', 1)")

//CloseWithReturn(w_sel_filtro_cumplimiento_fonafe, lstr_arg)
long ll_anio 
string ls_mes, ls_filtro
ll_anio = dw_filtro.object.n_anio[1]
ls_mes = dw_filtro.object.n_mes[1]

ls_filtro +=" n_anio=" + string(ll_anio) + " "
ls_filtro +=" and n_mes=" + string(long(ls_mes)) + " "
//tab_mnto.tp_mnto.dw_datos.setfilter("")
//tab_mnto.tp_mnto.dw_datos.filter()
tab_mnto.tp_mnto.dw_datos.setfilter(ls_filtro)
if tab_mnto.tp_mnto.dw_datos.filter() = 1 then
	IF tab_mnto.tp_mnto.dw_datos.rowcount()  > 0 Then
		ib_buscar = true
	else
		ib_buscar = false
	END IF
end if
end event

type em_texto from w_base_mnto`em_texto within w_mnto_informemensualproy
boolean visible = false
integer x = 663
integer y = 1808
integer height = 60
end type

type st_1 from w_base_mnto`st_1 within w_mnto_informemensualproy
boolean visible = false
integer x = 197
integer y = 1808
end type

type tab_mnto from w_base_mnto`tab_mnto within w_mnto_informemensualproy
event create ( )
event destroy ( )
integer x = 41
integer y = 252
integer width = 5486
integer height = 1320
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
integer width = 5449
integer height = 1188
long backcolor = 15780518
end type

type dw_datos from w_base_mnto`dw_datos within tp_mnto
integer width = 5362
integer height = 1136
string dataobject = "dw_mnto_informegestionproy"
end type

event dw_datos::doubleclicked;call super::doubleclicked;
//Long ll_valor =0
//
//IF dwo.Type = "column" THEN
//		w_mnto_informemensualproy.TriggerEvent('ue_modificar')
//End If
//
end event

type dw_filtro from datawindow within w_mnto_informemensualproy
event type integer ue_dddw ( string ps_columna )
event ue_carga_filtro ( string ps_columna )
integer x = 142
integer y = 92
integer width = 1371
integer height = 88
integer taborder = 10
boolean bringtotop = true
string title = "none"
string dataobject = "dw_ext_aniomes"
boolean border = false
boolean livescroll = true
end type

event type integer ue_dddw(string ps_columna);//DataWindowChild	ldwc_objeto
//String		ls_codigo, ls_codigo2
//
//THIS.ACcepttext( )
//Choose case lower(ps_columna)
//	Case 'open'	
//		dw_filtro.getchild( 'codigo_tipo_inversion', ldwc_objeto)
//		ldwc_objeto.settransobject( sqlca)
//		ldwc_objeto.retrieve( )
////		ldwc_objeto.insertrow(0)
////		ldwc_objeto.setitem( ldwc_objeto.rowcount( ) , 'N_CODCLASEPR', 0)
////		ldwc_objeto.setitem( ldwc_objeto.rowcount( ) , 'C_ABRCLASEPR', '<TODOS...>')
//		
//		dw_filtro.getchild( 'codigo_fase', ldwc_objeto)
//		ldwc_objeto.settransobject( sqlca)
//		ldwc_objeto.retrieve('')
//		
//		dw_filtro.getchild( 'codigo_etapa', ldwc_objeto)
//		ldwc_objeto.settransobject( sqlca)
//		ldwc_objeto.retrieve('','')
//		
//		dw_filtro.getchild( 'codigo_equipo', ldwc_objeto)
//		ldwc_objeto.settransobject( sqlca)
//		ldwc_objeto.retrieve()
//		
//	Case 'codigo_tipo_inversion'
//		ls_codigo		= string(this.getitemnumber(this.getrow(),'codigo_tipo_inversion') )
//		if ls_codigo = '0' then
//			ls_codigo = '%'
//			dw_filtro.Object.codigo_fase[1] 	= 0
//			dw_filtro.getchild( 'codigo_fase', ldwc_objeto)
//			ldwc_objeto.settransobject( sqlca)
//			ldwc_objeto.retrieve('')
//		else
//			dw_filtro.getchild( 'codigo_fase', ldwc_objeto)
//			ldwc_objeto.settransobject( sqlca)
//			ldwc_objeto.retrieve(ls_codigo)
//		end if
//		
//	Case 'codigo_fase'
//		ls_codigo		= string(this.getitemnumber(this.getrow(),'codigo_tipo_inversion') )
//		ls_codigo2	= string(this.getitemnumber(this.getrow(),'codigo_fase') )
//		dw_filtro.getchild( 'codigo_etapa', ldwc_objeto)
//		ldwc_objeto.settransobject( sqlca)
//		if ls_codigo = '0' then
//			ls_codigo = ''
//		end if
//		if ls_codigo2 = '0' then
//			ls_codigo2 = ''
//			ldwc_objeto.reset( )
//		end if
//		ldwc_objeto.retrieve(ls_codigo, ls_codigo2)
//End Choose
//
Return 1
//
end event

event ue_carga_filtro(string ps_columna);//String		ls_filtro		
//this.accepttext( )
//// Según el tipo de argumento asignamos a las variables de instancia sus valores respectivos, para su reutilización
//// Almacenamos los datos seleccionados dentro de la estructura "istr_proyecto"
//if lower(ps_columna) = 'open' then
//	dw_filtro.Object.codigo_tipo_inversion[1] 	= 0
//	dw_filtro.Object.codigo_fase[1] 				= 0
//	dw_filtro.Object.codigo_etapa[1] 				= 0
//	dw_filtro.Object.codigo_equipo[1] 			= 0
//	dw_filtro.Object.proyecto[1] 					= ""
//	return
//elseif lower(ps_columna) = 'codigo_tipo_inversion' then
//	istr_proyecto.arg_integer[1]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_tipo_inversion')
//elseif lower(ps_columna) = 'codigo_fase' then
//	istr_proyecto.arg_integer[2]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_fase')	
//elseif lower(ps_columna) = 'codigo_etapa' then	
////	istr_proyecto.arg_integer[3]	=	this.getitemnumber( dw_filtro.getrow( ) , 'codigo_etapa')	
//	istr_proyecto.arg_integer[3]	=	this.object.codigo_etapa[dw_filtro.getrow( )]	
//elseif lower(ps_columna) = 'codigo_equipo' then	
//	istr_proyecto.arg_integer[4]	=	this.object.codigo_equipo[dw_filtro.getrow( )]	
//elseif lower(ps_columna) = 'nombre_corto' then	
//	istr_proyecto.arg_string[1]	=	UPPER(TRIM(this.getitemString( dw_filtro.getrow( ) , 'proyecto')))	
//End if
//// Armamos el filtro según los datos seleccionados 
//if istr_proyecto.arg_integer[1] > 0 then
//	ls_filtro	=	ls_filtro + "n_codclasepr = " + string(istr_proyecto.arg_integer[1]	) + " and "
//end if
//if istr_proyecto.arg_integer[2] > 0 then
//	ls_filtro	=	ls_filtro + "n_codfasepr = " + string(istr_proyecto.arg_integer[2]	) + " and "
//end if
//if istr_proyecto.arg_integer[3] > 0 then
//	ls_filtro	=	ls_filtro + "n_codprocpr = " + string(istr_proyecto.arg_integer[3]) + " and "	
//end if
//if istr_proyecto.arg_integer[4] > 0 then
//	ls_filtro	=	ls_filtro + "n_codequipo = " + string(istr_proyecto.arg_integer[4]) + " and "	
//end if
//if upperbound(istr_proyecto.arg_String[]) > 0 then
//	if len(trim( istr_proyecto.arg_String[1])) > 0 then
//		ls_filtro	=	ls_filtro + "UPPER(nombre_corto) like'%" + istr_proyecto.arg_String[1] + "%'"
//	else
//		ls_filtro	=	ls_filtro + "UPPER(nombre_corto) like'" + istr_proyecto.arg_String[1] + "%'"
//	end if
//end if
//
//if lower(Right(trim(ls_filtro), 3)) = 'and' then
//	ls_filtro = MID( TRIM(ls_filtro),1, len(trim(ls_filtro)) - 3 )
//end if
//
//tab_mnto.tp_mnto.dw_datos.setFilter("")
//tab_mnto.tp_mnto.dw_datos.filter( )
//tab_mnto.tp_mnto.dw_datos.setFilter(ls_filtro)
//tab_mnto.tp_mnto.dw_datos.filter( )
//
//
end event

event editchanged;//this.accepttext( )
//Choose Case GetcolumnName()
//	Case 'proyecto'
//		istr_proyecto.arg_string[1] = ""
//		this.event ue_carga_filtro('nombre_corto')
//End Choose
end event

event itemchanged;//this.accepttext( )
//Choose Case GetcolumnName()
//	Case 'codigo_tipo_inversion'
//		this.event ue_dddw('codigo_tipo_inversion')
//		dw_filtro.Object.codigo_fase[1] 	= 0
//		dw_filtro.Object.codigo_etapa[1] 	= 0
//		istr_proyecto.arg_integer[2] = 0
//		istr_proyecto.arg_integer[3] = 0
//		this.event ue_dddw('codigo_fase')
//		
//		this.event ue_carga_filtro('codigo_tipo_inversion')
//	Case 'codigo_fase'
//		this.event ue_dddw('codigo_fase')
//		dw_filtro.Object.codigo_etapa[1] 	= 0
//		istr_proyecto.arg_integer[3] = 0
//		this.event ue_carga_filtro('codigo_fase')
//	Case 'codigo_etapa'
//		this.event ue_carga_filtro('codigo_etapa')
//	Case 'codigo_equipo'
//		this.event ue_carga_filtro('codigo_equipo')
//End Choose
//
//
end event

type cb_generar from commandbutton within w_mnto_informemensualproy
integer x = 3968
integer y = 96
integer width = 402
integer height = 112
integer taborder = 20
boolean bringtotop = true
integer textsize = -10
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Generar"
end type

event clicked;str_argumentos  lstr_arg
long ll_codigo
//string ls_po_valor_retorno, ,ls_po_msg_retorno
string ls_po_valor_retorno = space(5), ls_po_msg_retorno= space(250),ls_spbd
string is_adic_modif
long ll_count
integer ln_count

OpenWithParm(w_sel_filtro_informemmensual_proy, lstr_arg)
		
	IF Isvalid(Message.PowerObjectParm) THEN
		setPointer(HourGlass!)
		lstr_arg 	= Message.PowerObjectParm
		il_anio = lstr_arg.arg_long[1]
		is_mes = lstr_arg.arg_string[1]
		
		SELECT COUNT(*) 
		INTO :ln_count
		FROM gpo_informeproyecto A 
		WHERE A.N_MES = to_number(:is_mes) 
		AND  A.N_ANIO =:il_anio;
		
		IF ln_count = 0 THEN 
			ls_spbd = 'USP_GEN_INFPROY_MENSUAL'
			SQLCA.PKG_USP_GEN_INFPROY_MENSUAL( il_anio,LONG(is_mes),gs_cod_usuario_bd,ls_po_valor_retorno,ls_po_msg_retorno) 
				
	//		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) = 0 THEN 
	//			ROLLBACK USING SQLCA;
	//				SetPointer(Arrow!)
	//				tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
	//				MessageBox(tab_mnto.tp_mnto.dw_datos.title, " Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
	//			Return
	//		END IF
			if trim(ls_po_valor_retorno) 	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
				if trim(ls_po_msg_retorno) 		= "" then ls_po_msg_retorno 	= SQLCA.sqlerrtext
			IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN 
				ROLLBACK USING SQLCA;
					SetPointer(Arrow!)
					tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
					MessageBox(tab_mnto.tp_mnto.dw_datos.title, " Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
				Return
			END IF
			
			COMMIT USING SQLCA;
			SetPointer(Arrow!)
			tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
			
			ll_count = tab_mnto.tp_mnto.dw_datos.Retrieve()
			
			if ll_count = 0 THEN 
				MessageBox(parent.title,'No se cargaron registros.', Information!)
			ELSE
				MessageBox(parent.title,'Se grabaron los datos correctamente.', Information!)
			END IF

			//parent.event ue_recuperar( )
			dw_filtro.reset()
			dw_filtro.insertrow(0)
	
			tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
			tab_mnto.tp_mnto.dw_datos.Reset()	
			tab_mnto.tp_mnto.dw_datos.Retrieve()
			tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)
			tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)
			ib_buscar = false
			tab_mnto.tp_mnto.dw_datos.setfilter("")
			tab_mnto.tp_mnto.dw_datos.filter()
			
			SetPointer(UpArrow!)
		ELSE
			MessageBox(parent.title,'El informe Mensual ya se encuentra Generado ', Information!)
		END IF
	
	END IF

		
end event

type cb_validar from commandbutton within w_mnto_informemensualproy
integer x = 4489
integer y = 96
integer width = 402
integer height = 112
integer taborder = 30
boolean bringtotop = true
integer textsize = -10
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Validar"
end type

event clicked;//VALIDAR

string ls_spbd,  ls_po_valor_retorno = space(5), ls_po_msg_retorno= space(250)
long ln_estado
long ln_estado_informe
if ib_buscar  then
		ln_estado = 2	
		il_anio = dw_filtro.object.n_anio[dw_filtro.getrow()] 
		is_mes =dw_filtro.object.n_mes[dw_filtro.getrow()] 
		
		
//		
//		
//		//Verificar que existan registros antes de continuar
//		SELECT count(*)
//		INTO :ln_count
//		FROM gpo_informeproyecto A 
//		WHERE A.N_MES = to_number(:is_mes) 
//		AND  A.N_ANIO =:il_anio;
//		
		//verificar en que estado se encuentran actualmente
		SELECT distinct N_estado
		INTO :ln_estado_informe
		FROM gpo_informeproyecto A 
		WHERE A.N_MES = to_number(:is_mes) 
		AND  A.N_ANIO =:il_anio;
		
		if ln_estado_informe = 1 then 
		ls_spbd = 'USP_ACT_INFPROY_MENSUAL'
		SQLCA.PKG_USP_ACT_INFPROY_MENSUAL( il_anio,LONG(is_mes),gs_cod_usuario_bd,ln_estado,ls_po_valor_retorno,ls_po_msg_retorno) 
			
//		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) = 0 THEN 
//			ROLLBACK USING SQLCA;
//				SetPointer(Arrow!)
//				tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
//				MessageBox(tab_mnto.tp_mnto.dw_datos.title, " Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
//			Return
//		END IF
		if trim(ls_po_valor_retorno) 	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
    		if trim(ls_po_msg_retorno) 		= "" then ls_po_msg_retorno 	= SQLCA.sqlerrtext
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN 
			ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
				MessageBox(tab_mnto.tp_mnto.dw_datos.title, " Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return
		END IF
		
		
		COMMIT USING SQLCA;
		SetPointer(Arrow!)
		tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
		MessageBox(parent.title,'Se Validaron los datos correctamente.', Information!)

		//parent.event ue_recuperar( )
		dw_filtro.reset()
		dw_filtro.insertrow(0)

		tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
		tab_mnto.tp_mnto.dw_datos.Reset()	
		tab_mnto.tp_mnto.dw_datos.Retrieve()
		tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)
		tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)
		ib_buscar = false
		tab_mnto.tp_mnto.dw_datos.setfilter("")
		tab_mnto.tp_mnto.dw_datos.filter()
		SetPointer(UpArrow!)
	elseif ln_estado_informe = 2 then 
			MessageBox(parent.title,'El informe ya se encuentra Validado', Information!)
	else
			MessageBox(parent.title,'El informe ya se encuentra Aprobado.', Information!)
	end if
else
	Messagebox("Aviso","Aplique el Filtro antes de Validar los registros")
end if

end event

type cb_aprobar from commandbutton within w_mnto_informemensualproy
integer x = 5010
integer y = 96
integer width = 402
integer height = 112
integer taborder = 40
boolean bringtotop = true
integer textsize = -10
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Aprobar"
end type

event clicked;//APROBAR

string ls_spbd,  ls_po_valor_retorno = space(5), ls_po_msg_retorno= space(250)
long ln_estado
integer ln_count
long ln_estado_informe
if ib_buscar  then
		ln_estado = 3
		il_anio = dw_filtro.object.n_anio[dw_filtro.getrow()] 
		is_mes =dw_filtro.object.n_mes[dw_filtro.getrow()] 
		
		//verificar en que estado se encuentran actualmente
		SELECT distinct N_estado
		INTO :ln_estado_informe
		FROM gpo_informeproyecto A 
		WHERE A.N_MES = to_number(:is_mes) 
		AND  A.N_ANIO =:il_anio;
		
		if ln_estado_informe = 2 then 
		ls_spbd = 'USP_ACT_INFPROY_MENSUAL'
		SQLCA.PKG_USP_ACT_INFPROY_MENSUAL( il_anio,LONG(is_mes),gs_cod_usuario_bd,ln_estado,ls_po_valor_retorno,ls_po_msg_retorno) 
		
		if trim(ls_po_valor_retorno) 	= "" then ls_po_valor_retorno 	= string(SQLCA.sqlcode)
    		if trim(ls_po_msg_retorno) 		= "" then ls_po_msg_retorno 	= SQLCA.sqlerrtext
		IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN 
			ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
				MessageBox(tab_mnto.tp_mnto.dw_datos.title, " Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
			Return
		END IF
		
		COMMIT USING SQLCA;
		SetPointer(Arrow!)
		tab_mnto.tp_mnto.dw_datos.SetRedraw(True)
		MessageBox(parent.title,'Se Aprobaron los datos correctamente.', Information!)

		//parent.event ue_recuperar( )
		//SetPointer(UpArrow!)
		dw_filtro.reset()
		dw_filtro.insertrow(0)

		tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
		tab_mnto.tp_mnto.dw_datos.Reset()	
		tab_mnto.tp_mnto.dw_datos.Retrieve()
		tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)
		tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)
		ib_buscar = false
		tab_mnto.tp_mnto.dw_datos.setfilter("")
		tab_mnto.tp_mnto.dw_datos.filter()
		SetPointer(UpArrow!)
	elseif ln_estado_informe = 3 then 
			MessageBox(parent.title,'El informe ya se encuentra Aprobado', Information!)
	else
			MessageBox(parent.title,'El informe se encuentra Generado, Falta Validar', Information!)
	end if
else
	Messagebox("Aviso","Aplique el Filtro antes de Aprobar los registros")
end if
end event

type gb_1 from groupbox within w_mnto_informemensualproy
integer x = 46
integer y = 16
integer width = 1650
integer height = 208
integer taborder = 30
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 128
long backcolor = 15780518
string text = "Filtro Fechas"
end type

type gb_2 from groupbox within w_mnto_informemensualproy
integer x = 3895
integer y = 28
integer width = 1618
integer height = 212
integer taborder = 30
integer textsize = -10
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 128
long backcolor = 15780518
end type

