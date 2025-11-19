$PBExportHeader$w_mnto_dctrldocs.srw
$PBExportComments$Mantenimiento a la Tabla de sucursales
forward
global type w_mnto_dctrldocs from w_base_mnto
end type
type dw_tipo_origen from datawindow within tp_mnto
end type
type tabpage_1 from userobject within tab_mnto
end type
type pb_cancel_det from picturebutton within tabpage_1
end type
type pb_grabar_det from picturebutton within tabpage_1
end type
type dw_detalle from datawindow within tabpage_1
end type
type tabpage_1 from userobject within tab_mnto
pb_cancel_det pb_cancel_det
pb_grabar_det pb_grabar_det
dw_detalle dw_detalle
end type
type tabpage_2 from userobject within tab_mnto
end type
type cb_previo from commandbutton within tabpage_2
end type
type cb_adjuntar from commandbutton within tabpage_2
end type
type pb_2 from picturebutton within tabpage_2
end type
type pb_1 from picturebutton within tabpage_2
end type
type dw_adjunto from datawindow within tabpage_2
end type
type tabpage_2 from userobject within tab_mnto
cb_previo cb_previo
cb_adjuntar cb_adjuntar
pb_2 pb_2
pb_1 pb_1
dw_adjunto dw_adjunto
end type
type tabpage_3 from userobject within tab_mnto
end type
type dw_3 from datawindow within tabpage_3
end type
type tab_tramite from tab within tabpage_3
end type
type tabpage_seguimiento from userobject within tab_tramite
end type
type dw_2 from datawindow within tabpage_seguimiento
end type
type tabpage_seguimiento from userobject within tab_tramite
dw_2 dw_2
end type
type tab_tramite from tab within tabpage_3
tabpage_seguimiento tabpage_seguimiento
end type
type gb_1 from groupbox within tabpage_3
end type
type dw_tramite from datawindow within tabpage_3
end type
type gb_3 from groupbox within tabpage_3
end type
type tabpage_3 from userobject within tab_mnto
dw_3 dw_3
tab_tramite tab_tramite
gb_1 gb_1
dw_tramite dw_tramite
gb_3 gb_3
end type
type dw_filtro from datawindow within w_mnto_dctrldocs
end type
type cb_1 from commandbutton within w_mnto_dctrldocs
end type
type pb_busqueda from picturebutton within w_mnto_dctrldocs
end type
type gb_2 from groupbox within w_mnto_dctrldocs
end type
end forward

global type w_mnto_dctrldocs from w_base_mnto
integer width = 5147
integer height = 2648
string title = "Mantenimiento Control de Documentos Adjuntos"
long backcolor = 15780518
boolean center = true
event type long ue_editar ( )
event type long ue_recuperafila ( )
dw_filtro dw_filtro
cb_1 cb_1
pb_busqueda pb_busqueda
gb_2 gb_2
end type
global w_mnto_dctrldocs w_mnto_dctrldocs

type variables
w_edt_dctrldocs iw_detalle
w_preview iw_preview
Long il_n_cproyecto,il_n_citemdetp,il_n_codclasepr
String is_sort,is_desproy,is_filtro1="",is_filtro2="",is_filtro3=""
Integer ii_return,ii_insert
Long ll_reqsegtramite

String is_adic_modif, is_tipo, is_fila, is_origendoc  //MCZ 11.09.18 is_origendoc
//Long ii_rowadj
Long ii_row

datawindowchild idwc_faseproy, idwch_detalle, idwch_codigo, idwch_item
datawindowchild idwc_etapaproy
Boolean ib_flag=false,ib_flag_recepcionado=false,ib_flag_atendido=false,ib_flag_aprobado=false
end variables

forward prototypes
public function integer wf_validar_campos ()
public function integer wf_validar_cambios ()
public function integer wf_archivo_mid (string as_docpath, string as_file, string as_char)
public subroutine wf_validacionprevia (integer pi_accion)
public function integer wf_archivo_cargar ()
public function integer wf_validar_duplicidad (string ps_c_desfileadj, long pl_codigo)
public subroutine wf_modo_edicion_datos (string as_modo)
public function integer wf_control_edicion (string as_tipo_operacion)
public subroutine wf_visible (boolean b_tipo)
public function integer wf_archivo_preview ()
public function integer wf_validar_campos_detadj (long pl_fila)
end prototypes

event type long ue_recuperafila();Long ll_fila, ll_codigo,ll_total,ll_data, ll_null
Integer li_estado
String ll_c_dffileadj
DwObject dwo_obj

is_adic_modif = 'M'
setnull(ll_null)

IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN

	tab_mnto.tabpage_1.enabled=TRUE
	tab_mnto.tabpage_2.enabled=TRUE
	//tab_mnto.tabpage_2.dw_adjunto.modify("b_adicionar.enabled=1")

	ll_fila  = tab_mnto.tp_mnto.dw_datos.GetRow()

	ll_codigo         = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_cproyecto')
	il_n_citemdetp = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_citemdetp')
	li_estado         = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_estado')

	tab_mnto.tabpage_1.dw_detalle.GetChild("n_codfasepr", idwc_faseproy)
	tab_mnto.tabpage_1.dw_detalle.GetChild("n_codprocpr", idwc_etapaproy)

	idwc_faseproy.settransobject(SQLCA)
	idwc_etapaproy.settransobject(SQLCA)
	idwc_faseproy.Retrieve(il_n_codclasepr)

	idwch_detalle.setTransObject(SQLCA)
	idwch_detalle.retrieve(il_n_cproyecto,il_n_citemdetp) 
	idwc_etapaproy.Retrieve( tab_mnto.tp_mnto.dw_datos.object.n_codfasepr[ll_fila],il_n_codclasepr)

	tab_mnto.tabpage_1.dw_detalle.object.t_proy.text = is_desproy

	tab_mnto.tabpage_1.dw_detalle.Retrieve(ll_codigo, il_n_citemdetp)
	tab_mnto.tabpage_2.dw_adjunto.Retrieve(ll_codigo, il_n_citemdetp)

	//@JAGT 06/02/2017
	FOR ll_fila=1 TO tab_mnto.tabpage_2.dw_adjunto.rowcount()
		IF tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = 0 THEN tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = ll_null
		tab_mnto.tabpage_2.dw_adjunto.SetItemStatus(ll_fila, 0, Primary!, notmodified!)
	NEXT

	IF li_estado <> 1 THEN
		tab_mnto.tabpage_1.pb_grabar_det.enabled = FALSE

//		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CPROYECTO','S','S');
//		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CITEMDETP','S','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODFASEPR','S','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODPROCPR','S','S');              
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_PCONTRATAC','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_TIPOORIGEN','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCO','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUN' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_ASUNTODOCO','S','S')
//		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECGENDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECRECDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECAPRDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCR','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUNR','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASPLAZO','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEDOC','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASREAL' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEREA','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_DOBS'      ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADORI','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADDES','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_INDAPRDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODESTADO' ,'S','S')
	ELSE
//		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CPROYECTO','N','S');
//		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CITEMDETP','N','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODFASEPR','N','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODPROCPR','N','S');              
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_PCONTRATAC','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_TIPOORIGEN','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCO','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUN' ,'N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_ASUNTODOCO','N','S')
//		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECGENDOC' ,'N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECRECDOC' ,'N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECAPRDOC' ,'N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCR','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUNR','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASPLAZO','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEDOC','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASREAL' ,'N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEREA','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_DOBS'      ,'N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADORI','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADDES','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_INDAPRDOC' ,'N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODESTADO' ,'N','S')
		tab_mnto.tabpage_1.pb_grabar_det.enabled =	TRUE

		dwo_obj = tab_mnto.tabpage_1.dw_detalle.object.n_ctipodocco

		ll_data = tab_mnto.tabpage_1.dw_detalle.object.n_ctipodocco[1]

		SELECT NVL(N_NDATOSSEG,0)
		INTO :ll_reqsegtramite 
		FROM GPO_TIPODOCCOMUN 
		WHERE N_CTIPODOCCO = :ll_data 
		USING SQLCA;

		IF ISNULL(ll_reqsegtramite) THEN ll_reqsegtramite = 0

		IF ll_reqsegtramite = 0 THEN
			wf_visible(False)
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_tipoorigen","S","S")
			//f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecgendoc","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomun","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidadori","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidaddes","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ctipodoccr","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomunr","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecrecdoc","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasplazo","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinatedoc","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_pcontratac","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasreal","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinaterea","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecaprdoc","S","S")	
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_indaprdoc","S","S")	
		ELSE
			wf_visible(True)
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_tipoorigen","N","S")
			//f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecgendoc","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomun","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidadori","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidaddes","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ctipodoccr","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomunr","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecrecdoc","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasplazo","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinatedoc","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_pcontratac","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasreal","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinaterea","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecaprdoc","N","S")	
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_indaprdoc","N","S")				
		END IF

	END IF

END IF

m_base_mnto.m_registro.m_nuevo.Enabled= TRUE

RETURN 1
end event

public function integer wf_validar_campos ();/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Funcion validar campos obligatorios al registrar Control de Documentos Adjuntos
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jortegac	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Datetime ldt_d_fecgendoc, ldt_d_ffinaterea, ldt_d_fecrecdoc, ldt_d_fecaprdoc, ldt_d_ffinatedoc
Long ll_n_codfasepr, ll_n_codprocpr, ll_n_ctipodocco, ll_n_codestado, ll_n_tipoorigen, ll_n_cunidadori, ll_n_cunidaddes, ll_n_ctipodoccr, ll_n_indaprdoc, ll_n_ndiasplazo, ll_n_ndiasreal
String ls_valor, ls_c_asuntodoco, ls_c_ndoccomun, ls_c_ndoccomunr, ls_c_pcontratac, ls_c_dobs

tab_mnto.tabpage_1.dw_detalle.AcceptText()

//FASE
ll_n_codfasepr = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_codfasepr')
If IsNull(ll_n_codfasepr) Then
	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Fase del Proyecto.', Exclamation!)
	tab_mnto.tabpage_1.dw_detalle.SetColumn('n_codfasepr')
	tab_mnto.tabpage_1.dw_detalle.SetFocus()
	Return 0
END IF

//ETAPA
ll_n_codprocpr = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_codprocpr')
If IsNull(ll_n_codprocpr) Then
	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Etapa del Proyecto.', Exclamation!)
	tab_mnto.tabpage_1.dw_detalle.SetColumn('n_codprocpr')
	tab_mnto.tabpage_1.dw_detalle.SetFocus()
	Return 0
END IF

//ASUNTO
ls_c_asuntodoco = trim(tab_mnto.tabpage_1.dw_detalle.GetItemString( 1, 'c_asuntodoco'))
//Validar Caracter Especial
ls_valor = f_val_caracter_mnto(ls_c_asuntodoco)
If len(trim(ls_valor))>0 or isnull(ls_valor) then
	tab_mnto.tabpage_1.dw_detalle.Object.c_asuntodoco[1] = ls_valor
	ls_c_asuntodoco = ls_valor
ElseIf ls_valor = '' then
	tab_mnto.tabpage_1.dw_detalle.setcolumn("c_asuntodoco")
	tab_mnto.tabpage_1.dw_detalle.setfocus()
	Return 0
End If
//Validar
IF Len(trim(ls_c_asuntodoco)) =0 OR IsNull(ls_c_asuntodoco) THEN
	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Asunto.', Exclamation!)
	tab_mnto.tabpage_1.dw_detalle.SetColumn('c_asuntodoco')
	tab_mnto.tabpage_1.dw_detalle.SetFocus()
	Return 0
END IF

//TIPO DOCUMENTO
ll_n_ctipodocco = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_ctipodocco')
If IsNull(ll_n_ctipodocco) Then
	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Tipo Documento.', Exclamation!)
	tab_mnto.tabpage_1.dw_detalle.SetColumn('n_ctipodocco')
	tab_mnto.tabpage_1.dw_detalle.SetFocus()
	Return 0
END IF

//ESTADO DEL DOCUMENTO
ll_n_codestado = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_codestado')
If IsNull( ll_n_codestado) Then
	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Estado Proyecto.', Exclamation!)
	tab_mnto.tabpage_1.dw_detalle.SetColumn('n_codestado')
	tab_mnto.tabpage_1.dw_detalle.SetFocus()
	Return 0
END IF

//NUMERO DOCUMENTO
ls_c_ndoccomun = trim(tab_mnto.tabpage_1.dw_detalle.GetItemString( 1, 'c_ndoccomun'))
//Validar Caracter Especial
ls_valor = f_val_caracter_mnto(ls_c_ndoccomun)
If len(trim(ls_valor))>0 or isnull(ls_valor) then
	tab_mnto.tabpage_1.dw_detalle.Object.c_ndoccomun[1] = ls_valor
	ls_c_ndoccomun = ls_valor
ElseIf ls_valor = '' then
	tab_mnto.tabpage_1.dw_detalle.setcolumn("c_ndoccomun")
	tab_mnto.tabpage_1.dw_detalle.setfocus()
	Return 0
End If
//Validar
IF ll_reqsegtramite > 0 THEN
	IF Len(trim(ls_c_ndoccomun)) =0 OR IsNull(ls_c_ndoccomun) THEN
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Número Documento.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('c_ndoccomun')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
END IF

//TIPO ORIGEN
ll_n_tipoorigen = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_tipoorigen')
IF ll_reqsegtramite > 0 THEN
	If IsNull(ll_n_tipoorigen) Then
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Tipo Origen.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_tipoorigen')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
END IF

IF	ll_n_tipoorigen = 2 then
	//TIPO DOC. REFERENCIA
	ll_n_ctipodoccr = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_ctipodoccr')
	IF ll_reqsegtramite > 0 THEN
		If IsNull(ll_n_ctipodoccr) Then
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar el Tipo de Documento Referencia.', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('n_ctipodoccr')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return 0
		END IF
	END IF

	//NUMERO DOC. REFERENCIA
	ls_c_ndoccomunr = trim(tab_mnto.tabpage_1.dw_detalle.GetItemString( 1, 'c_ndoccomunr'))
	//Validar Caracter Especial
	ls_valor = f_val_caracter_mnto(ls_c_ndoccomunr)
	If len(trim(ls_valor))>0 or isnull(ls_valor) then
		tab_mnto.tabpage_1.dw_detalle.Object.c_ndoccomunr[1] = ls_valor
		ls_c_ndoccomunr = ls_valor
	ElseIf ls_valor = '' then
		tab_mnto.tabpage_1.dw_detalle.setcolumn("c_ndoccomunr")
		tab_mnto.tabpage_1.dw_detalle.setfocus()
		Return 0
	End If
	//Validar
	IF ll_reqsegtramite > 0 THEN	
		IF Len(trim(ls_c_ndoccomunr)) =0 OR IsNull(ls_c_ndoccomunr) THEN
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Num. Documento Referencia.', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('c_ndoccomunr')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return 0
		END IF
	END IF
END IF

//FECHA GENERACION
ldt_d_fecgendoc = tab_mnto.tabpage_1.dw_detalle.object.d_fecgendoc[1]
IF ll_reqsegtramite > 0 THEN
	IF Isnull(ldt_d_fecgendoc) THEN
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Fecha Generación.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('d_fecgendoc')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
END IF

//UNIDAD ORIGEN
ll_n_cunidadori = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_cunidadori')
IF ll_reqsegtramite > 0 THEN
	If IsNull(ll_n_cunidadori) Then
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Unidad Origen.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_cunidadori')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
END IF

//FECHA RECEPCION
ldt_d_fecrecdoc = tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]
IF ll_reqsegtramite > 0 THEN
	IF Isnull(ldt_d_fecrecdoc) THEN
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha de Recepción.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('d_fecrecdoc')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
END IF

//ESTADO DEL DOCUMENTO
IF tab_mnto.tabpage_1.dw_detalle.object.n_codestado[1] = 2 THEN
	//DIAS PLAZO
	ll_n_ndiasplazo = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_ndiasplazo')
	If IsNull(ll_n_ndiasplazo) Then
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Plazo de Atención.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_ndiasplazo')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
	//FECHA FIN ATENCION
	ldt_d_ffinatedoc = tab_mnto.tabpage_1.dw_detalle.object.d_ffinatedoc[1]
	IF ll_reqsegtramite > 0 THEN
		IF Isnull(ldt_d_ffinatedoc) THEN
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha fin de Atención.', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('d_ffinatedoc')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return 0
		END IF
	END IF
	//DIAS REAL
	ll_n_ndiasreal = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_ndiasreal')
	If IsNull(ll_n_ndiasreal) Then
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar No. Dias Reales..', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_ndiasreal')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
	//FECHA FIN REAL ATENCION
	ldt_d_ffinaterea = tab_mnto.tabpage_1.dw_detalle.object.d_ffinaterea[1]
	IF ll_reqsegtramite > 0 THEN
		IF Isnull(ldt_d_ffinaterea) THEN
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha fin Real Atención.', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('d_ffinaterea')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return 0
		END IF
	END IF
ELSEIF tab_mnto.tabpage_1.dw_detalle.object.n_codestado[1] = 3 THEN
	//DOC. APROBADO
	ll_n_indaprdoc = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_indaprdoc')
	IF ll_reqsegtramite > 0 THEN
		If IsNull(ll_n_indaprdoc) Then
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe Seleccionar Aprobado Doc..', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('n_indaprdoc')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return 0
		END IF
	END IF
	//FECHA APROBACION
	ldt_d_fecaprdoc = tab_mnto.tabpage_1.dw_detalle.object.d_fecaprdoc[1]
	IF ll_reqsegtramite > 0 THEN
		IF Isnull(ldt_d_fecaprdoc) THEN
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha de Aprobación.', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('d_fecaprdoc')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return 0
		END IF
	END IF
	//Validar
	ldt_d_ffinatedoc=  tab_mnto.tabpage_1.dw_detalle.object.d_ffinatedoc[1]
	IF ll_reqsegtramite > 0 THEN
		IF ldt_d_fecaprdoc > ldt_d_ffinatedoc THEN
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'La Fecha Aprobación es mayor que la Fecha Fin Atención.', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('d_fecaprdoc')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return 0
		END IF
	END IF
END IF

//UNIDAD DESTINO
ll_n_cunidaddes = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_cunidaddes')
IF ll_reqsegtramite > 0 THEN
	If IsNull(ll_n_cunidaddes) Then
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Unidad Destino.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_cunidaddes')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
END IF

//PROCESO DE CONTRATACION
ls_c_pcontratac = trim(tab_mnto.tabpage_1.dw_detalle.GetItemString( 1, 'c_pcontratac'))
//Validar Caracter Especial
ls_valor = f_val_caracter_mnto(ls_c_pcontratac)
If len(trim(ls_valor))>0 or isnull(ls_valor) then
	tab_mnto.tabpage_1.dw_detalle.Object.c_pcontratac[1] = ls_valor
	ls_c_pcontratac = ls_valor
ElseIf ls_valor = '' then
	tab_mnto.tabpage_1.dw_detalle.setcolumn("c_pcontratac")
	tab_mnto.tabpage_1.dw_detalle.setfocus()
	Return 0
End If
//Validar
IF ll_reqsegtramite > 0 THEN
	IF Len(trim(ls_c_pcontratac)) =0 OR IsNull(ls_c_pcontratac) THEN
		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Proceso Contratación.', Exclamation!)
		tab_mnto.tabpage_1.dw_detalle.SetColumn('c_pcontratac')
		tab_mnto.tabpage_1.dw_detalle.SetFocus()
		Return 0
	END IF
END IF

//OBSERVACION
ls_c_dobs = trim(tab_mnto.tabpage_1.dw_detalle.GetItemString( 1, 'c_dobs'))
//Validar Caracter Especial
ls_valor = f_val_caracter_mnto(ls_c_dobs)
If len(trim(ls_valor))>0 or isnull(ls_valor) then
	tab_mnto.tabpage_1.dw_detalle.Object.c_dobs[1] = ls_valor
	ls_c_dobs = ls_valor
ElseIf ls_valor = '' then
	tab_mnto.tabpage_1.dw_detalle.setcolumn("c_dobs")
	tab_mnto.tabpage_1.dw_detalle.setfocus()
	Return 0
End If
//Validar
IF Len(trim(ls_c_dobs)) =0 OR IsNull(ls_c_dobs) THEN
	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Observación.', Exclamation!)
	tab_mnto.tabpage_1.dw_detalle.SetColumn('c_dobs')
	tab_mnto.tabpage_1.dw_detalle.SetFocus()
	Return 0
END IF

Return 1
end function

public function integer wf_validar_cambios ();/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Funcion para validar cambios al salir sin grabar
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jortegac	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

integer li_rpta
dwitemstatus ldws_status

//DETALLE DOCUMENTO
tab_mnto.tabpage_1.dw_detalle.accepttext()
ldws_status = tab_mnto.tabpage_1.dw_detalle.getitemstatus(1 , 0, primary! )
If ldws_status = newmodified! Then
	li_rpta = Messagebox(tab_mnto.tabpage_1.dw_detalle.title,'Esta ingresando nuevo detalle.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
	If li_rpta = 2 then
		return 2
	End If
	return 0
ElseIf ldws_status = datamodified! Then
	li_rpta = Messagebox(tab_mnto.tabpage_1.dw_detalle.title,'Detalle ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
	If li_rpta = 2 then
		return 2
	End If
	return 0
//Elseif ldws_status = new! or ldws_status = notmodified! Then
//	return 1
End If

//DOCUMENTOS ADJUNTOS
tab_mnto.tabpage_2.dw_adjunto.accepttext()
ldws_status = tab_mnto.tabpage_2.dw_adjunto.getitemstatus(1 , 0, primary! )
If ldws_status = newmodified! Then
	li_rpta = Messagebox(tab_mnto.tabpage_2.dw_adjunto.title,'Esta ingresando nuevo documento adjunto.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
	If li_rpta = 2 then
		return 3
	End If
	return 0
ElseIf ldws_status = datamodified! Then
	li_rpta = Messagebox(tab_mnto.tabpage_2.dw_adjunto.title,'Documento adjunto ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
	If li_rpta = 2 then
		return 3
	End If
	return 0
//Elseif ldws_status = new! or ldws_status = notmodified! Then
//	return 1
End If

return 0
end function

public function integer wf_archivo_mid (string as_docpath, string as_file, string as_char);Integer li_min
String ls_char

For li_min = Len( as_docpath) To 1 Step -1
	ls_char = Mid( as_docpath, li_min, 1)
	If ls_char = as_char Then
		as_file = Mid( as_docpath, li_min + 1)
		as_docpath = Left( as_docpath, li_min - 1)
		li_min = 1
	End If
Next

Return 1

end function

public subroutine wf_validacionprevia (integer pi_accion);
/*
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

//dw_filtro.accepttext( )

IF ( pi_accion = 1 OR pi_accion = 2 OR pi_accion = 3 OR pi_accion = 4 OR pi_accion = 5 OR pi_accion = 6 OR pi_accion = 7 OR pi_accion = 8 OR pi_accion = 9) THEN
	IF ISNULL(dw_filtro.object.n_cproyecto[1]) THEN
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
ELSEIF  ( pi_accion = 3 OR pi_accion = 8 OR pi_accion = 9 ) AND NOT ISNULL(dw_filtro.object.n_cproyecto[1]) THEN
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

public function integer wf_archivo_cargar ();Integer li_value, li_retorno
String   named1, docname, ext, ls_n_citemdetp
String   ls_adjunto_destino, ls_adjunto_origen
String	   ls_ext,ls_rutaadj,ls_msg = ' ', ls_subdirectorioproyecto, ls_rutarelativaadj
String   ls_codint, ls_tipodoc, ls_tipoorigen, ls_archivo1,  ls_archivo2, ls_secuencia

tab_mnto.tp_mnto.Enabled = False

li_value = GetFileOpenName("Seleccionar Archivo", docname, named1, "", &
                                     "Archivos Word (*.doc*), *.doc*,Archivos Excel (*.xls*), *.xlsx*,Archivos Gráficos (*.bmp;*.gif;*.jpg;*.jpeg;*.png), *.bmp;*.gif;*.jpg;*.jpeg;*.png,Archivos de Texto (*.txt), *.txt,Archivos Portátiles (*.pdf), *.pdf","" )   //@JCZR 28/06/2017

ls_rutaadj = f_parametro(6)

IF LEN(TRIM(docname)) > 0 AND NOT IsNull(docname) AND li_value = 1 THEN
	ls_adjunto_origen  = docname
	ls_ext = mid(ls_adjunto_origen,  pos(ls_adjunto_origen, '.', len(ls_adjunto_origen)-5))

	ls_codint     	= STRING(il_n_cproyecto,"00000000;(00000000);*******;empty")
	ls_tipodoc    	= STRING(tab_mnto.tabpage_1.dw_detalle.object.n_ctipodocco[1],"000;(000);***;empty")
	ls_tipoorigen 	= STRING(tab_mnto.tabpage_1.dw_detalle.object.n_tipoorigen[1],"000;(000);***;empty")
	ls_n_citemdetp = STRING(tab_mnto.tabpage_2.dw_adjunto.object.n_citemdetp[1],"000;(000);***;empty")
	ls_secuencia   = STRING(tab_mnto.tabpage_2.dw_adjunto.object.n_numdocadj[tab_mnto.tabpage_2.dw_adjunto.getrow()],"000;(000);***;empty")
	ls_archivo1   	= ls_codint + ls_tipodoc + ls_tipoorigen + ls_n_citemdetp + ls_secuencia+ls_ext
	ls_subdirectorioproyecto = f_crea_carpetabase_proyecto(il_n_cproyecto)
	ls_archivo2   	= ls_rutaadj + ls_subdirectorioproyecto + ls_archivo1

	ls_adjunto_destino = ls_archivo2
	ls_rutarelativaadj = ls_subdirectorioproyecto + ls_archivo1
	tab_mnto.tabpage_2.dw_adjunto.SetItem(tab_mnto.tabpage_2.dw_adjunto.getrow(), 'c_dffileadj', String(ls_rutarelativaadj))


	IF FileExists(ls_adjunto_destino) THEN
		FileDelete(ls_adjunto_destino)
	END IF
	
	li_retorno = FileCopy (ls_adjunto_origen, ls_adjunto_destino, TRUE) 

	IF li_retorno <> 1 THEN
		IF li_retorno = -1 THEN
			ls_msg = 'Abriendo el archivo origen.'
		ELSEIF li_retorno = -2 THEN
			ls_msg = 'Escribiendo el archivo destino.'
		END IF
		Messagebox ("Control de Documentos Adjunos", "Error al copiar el fichero. "+ls_msg, StopSign!)
	ELSE
		CHOOSE CASE MID(UPPER(ls_ext),2)
			CASE 'PDF'
				tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[tab_mnto.tabpage_2.dw_adjunto.getRow()] = 1
			CASE 'DOC', 'DOCX'
				tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[tab_mnto.tabpage_2.dw_adjunto.getRow()] = 2
			CASE 'XLS', 'XLSX'
				tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[tab_mnto.tabpage_2.dw_adjunto.getRow()] = 3
			CASE 'JPG', 'PNG', 'BMP'
				tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[tab_mnto.tabpage_2.dw_adjunto.getRow()] = 4
			CASE ELSE	
				tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[tab_mnto.tabpage_2.dw_adjunto.getRow()] = 5
		END CHOOSE
	END IF
END IF

SetCurrentDirectoryA(gs_currentDirectory)   

//cb_1.PostEvent(Clicked!)

Return 1
end function

public function integer wf_validar_duplicidad (string ps_c_desfileadj, long pl_codigo);/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Funcion validar registros duplicados - Roles
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jortegac	08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
integer indicador
Long ll_N_NUMDOCADJ 


SELECT count(n_cproyecto)
INTO :indicador
FROM GPO_DCTRLDOCSDET
WHERE C_DESFILEADJ = :ps_c_desfileadj
		 AND  n_estado in(0,1) 
		 AND N_CPROYECTO = :il_n_cproyecto
		 AND N_CITEMDETP  = :il_n_citemdetp
		 AND N_NUMDOCADJ <> :pl_codigo
USING SQLCA;

IF NOT ISNULL(indicador) THEN
	RETURN indicador;
ELSE
	RETURN 0;
END IF


end function

public subroutine wf_modo_edicion_datos (string as_modo);CHOOSE CASE as_modo		
CASE 'ON'
		tab_mnto.tp_mnto.enabled    = FALSE
		tab_mnto.tabpage_1.enabled = TRUE
		tab_mnto.tabpage_2.enabled = TRUE	
		tab_mnto.selecttab(2)
CASE 'OFF'
		tab_mnto.tp_mnto.enabled    = TRUE
		tab_mnto.tabpage_1.enabled = FALSE
		tab_mnto.tabpage_2.enabled = FALSE
		tab_mnto.selecttab(1)
END CHOOSE
end subroutine

public function integer wf_control_edicion (string as_tipo_operacion);
CHOOSE CASE as_tipo_operacion
	CASE "TABSINI"
		wf_modo_edicion_datos('OFF')
	CASE "TABSEDT"
		wf_modo_edicion_datos('ON')
		
END CHOOSE


RETURN 0

end function

public subroutine wf_visible (boolean b_tipo);

tab_mnto.tabpage_1.dw_detalle.Object.t_12.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_11.Visible  = b_tipo
//tab_mnto.tabpage_1.dw_detalle.Object.t_18.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_19.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_20.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_21.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_22.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_17.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_16.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_15.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_14.Visible  = b_tipo
tab_mnto.tabpage_1.dw_detalle.Object.t_13.Visible  = b_tipo



end subroutine

public function integer wf_archivo_preview ();string ls_nomarch, ls_tipo, ls_archivo, ls_ext, ls_rutaadj

IF tab_mnto.tabpage_2.dw_adjunto.accepttext()=-1 THEN RETURN  0

ls_rutaadj = f_parametro(6)
ls_nomarch =  tab_mnto.tabpage_2.dw_adjunto.object.c_dffileadj[ tab_mnto.tabpage_2.dw_adjunto.getRow()]
ls_nomarch = ls_rutaadj + ls_nomarch
ls_ext = upper(mid(ls_nomarch,  pos(ls_nomarch, '.', len(ls_nomarch)-5)+1)) 	

IF ls_ext <> "RTF" and ls_ext<>'JPG' and ls_ext<>'BMP' and ls_ext<>'PNG' and ls_ext<>'DOC' and ls_ext<>'DOCX' and ls_ext<>'XLS' and ls_ext<>'XLSX' and ls_ext<>'PDF' and ls_ext<>'TXT' THEN
	MessageBox('Aviso', 'Tipo de archivo no permitido para visualizar.', exclamation!)
	RETURN 0
END IF

ls_archivo = ls_nomarch

IF  FileExists(ls_archivo) = FALSE THEN
	messagebox("Aviso:","Verifique. El archivo no existe.",exclamation!)
ELSE
	f_abrir_file_adjunto(ls_archivo)	
END IF

SetCurrentDirectoryA(gs_currentDirectory)
end function

public function integer wf_validar_campos_detadj (long pl_fila);/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Funcion validar campos obligatorios al registrar Control de Documentos Adjuntos
Fecha		    : 07-11-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jortegac	07-11-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String ls_valor, ls_dato
long ll_dato
Datetime ldt_fecha

tab_mnto.tabpage_2.dw_adjunto.AcceptText()

//ll_dato =tab_mnto.tabpage_2.dw_adjunto.getitemnumber( 1, 'n_tipofile')
//
//If IsNull( ll_dato) Then
//	MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Debe ingresar Tipo.', Exclamation!)
//	tab_mnto.tabpage_2.dw_adjunto.SetColumn('n_tipofile')
//	tab_mnto.tabpage_2.dw_adjunto.SetFocus()
//	Return 0
//END IF

//Descripcion
ls_dato = trim(tab_mnto.tabpage_2.dw_adjunto.GetItemString( pl_fila, 'c_desfileadj'))

//Validar Caracter Especial
ls_valor = f_val_caracter_mnto(ls_dato)
If len(trim(ls_valor))>0 or isnull(ls_valor) then
	tab_mnto.tabpage_2.dw_adjunto.Object.c_desfileadj[pl_fila] = ls_valor
	ls_dato = ls_valor
ElseIf ls_valor = '' then
	tab_mnto.tabpage_2.dw_adjunto.setcolumn("c_desfileadj")
	tab_mnto.tabpage_2.dw_adjunto.setfocus()
	Return 0
End If

//Validar Campo Obligatorio
IF Len(trim(ls_dato)) =0 OR IsNull(ls_dato) THEN
	MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Debe ingresar Descripción.', Exclamation!)
	tab_mnto.tabpage_2.dw_adjunto.SetColumn('c_desfileadj')
	tab_mnto.tabpage_2.dw_adjunto.SetFocus()
	Return 0
END IF

Return 1
end function

on w_mnto_dctrldocs.create
int iCurrent
call super::create
this.dw_filtro=create dw_filtro
this.cb_1=create cb_1
this.pb_busqueda=create pb_busqueda
this.gb_2=create gb_2
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_filtro
this.Control[iCurrent+2]=this.cb_1
this.Control[iCurrent+3]=this.pb_busqueda
this.Control[iCurrent+4]=this.gb_2
end on

on w_mnto_dctrldocs.destroy
call super::destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.dw_filtro)
destroy(this.cb_1)
destroy(this.pb_busqueda)
destroy(this.gb_2)
end on

event open;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Open - Inicializar los objetos y variables de instancia
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
cayauja		20.03.23			SED-FON-127 (RSIS21,RSIS24,RSIS25)
--------------------------------------------------------------------------------------------------------------
*/

Integer li_pos
String   ls_opcion, ls_invocado,ll_c_dffileadj
Long	  ll_n_cproyecto, ll_Height, ll_Width

str_argumentos  lstr_argumento

il_tipoventana = 2

f_habilita_opciones('N') //habilitar para prueba y producción cuando se haya superado lo de acceso

lstr_argumento   = message.powerobjectparm
ls_invocado		  = lstr_argumento.arg_string[1]
ls_opcion           = lstr_argumento.arg_nombremenu
is_nombremenu = ls_opcion

f_habilita_acciones_menu(is_nombremenu, is_tipo_acceso)

//Redimensionamiento de ventana - INI
ll_Height = w_principal.WorkSpaceHeight()
ll_Width = w_principal.WorkSpaceWidth()

This.width = ll_Width - 270
This.height = ll_Height - 250

tab_mnto.width = width - 200
tab_mnto.height = height - 500
tab_mnto.tp_mnto.dw_datos.width = width - 800
tab_mnto.tp_mnto.dw_datos.height = height - tab_mnto.tp_mnto.dw_datos.y - 700
//Redimensionamiento de ventana – FIN

iS_Order=tab_mnto.tp_mnto.dw_datos.Describe("#1.Name")
tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)

This.x=0
This.y=0

// VCPS: Ventana Convocada desde la Interfaz Proyecto Seguimiento
// VCP: Ventana Convocada desde la Interfaz Proyecto
if ls_invocado = 'VCP' then 
	//this.changemenu( m_base_mnto_sinmenus)
	ll_n_cproyecto = long(lstr_argumento.arg_string[2])
	dw_filtro.object.n_cproyecto[1] 			= ll_n_cproyecto
	dw_filtro.object.des_proyecto[1] 			= lstr_argumento.arg_string[3]
	dw_filtro.object.b_busqueda.enabled 	= false
	tab_mnto.tp_mnto.dw_datos.retrieve(ll_n_cproyecto)

	// Código usado en el 'b_busqueda'
	il_n_cproyecto 	= ll_n_cproyecto
	is_desproy      	= lstr_argumento.arg_string[3]
	il_n_codclasepr = long(lstr_argumento.arg_string[4])
else
	//this.changemenu( m_base_mnto)
	dw_filtro.object.b_busqueda.enabled = true
end if
is_adic_modif= 'A'

tab_mnto.tp_mnto.dw_tipo_origen.settransobject(sqlca)  //MCZ 11.09.18
tab_mnto.tp_mnto.dw_tipo_origen.retrieve()  //MCZ 11.09.18
tab_mnto.tabpage_1.dw_detalle.settransobject(sqlca)
tab_mnto.tabpage_2.dw_adjunto.settransobject(sqlca)
//---------SED-FON-127 ---- inicio

//tab_mnto.tabpage_3.dw_tramite.retrieve()
//prueba

dw_filtro.object.anio.protect='1' 
dw_filtro.object.correlativo.protect='1' 
dw_filtro.object.anio.background.color = rgb(192,192,192) // Silver
dw_filtro.object.correlativo.background.color = rgb(192,192,192) // Silver

//redimensionar DW de Tramite STDC
tab_mnto.tabpage_3.gb_1.width = width - 3000
tab_mnto.tabpage_3.dw_3.width = width - 3100
tab_mnto.tabpage_3.tab_tramite.width = width - 400
tab_mnto.tabpage_3.tab_tramite.tabpage_seguimiento.dw_2.width = width - 500
tab_mnto.tabpage_3.tab_tramite.height = height -1500
tab_mnto.tabpage_3.tab_tramite.tabpage_seguimiento.dw_2.height = height - tab_mnto.tabpage_3.tab_tramite.tabpage_seguimiento.dw_2.y - 1500

//---------SED-FON-127 ---- fin
tab_mnto.tp_mnto.dw_datos.SetFocus()
tab_mnto.tabpage_1.enabled=FALSE
tab_mnto.tabpage_2.enabled=FALSE

//@JAGT INI 06/02/2018
dw_filtro.object.n_codfasepr.background.color = rgb(192,192,192) // Silver
dw_filtro.object.n_codprocpr.background.color = rgb(192,192,192) // Silver
dw_filtro.object.tipo_busq.background.color = rgb(192,192,192) // MCZ 17.09.18
dw_filtro.object.nombre_busq.background.color = rgb(192,192,192) // MCZ 17.09.18
dw_filtro.object.clasdoc.background.color = rgb(192,192,192) // MCZ 17.09.18
dw_filtro.object.n_codfasepr.protect='1' // Bloqueado
dw_filtro.object.n_codprocpr.protect='1' // Bloqueado
dw_filtro.object.clasdoc.protect='1' // MCZ 17.09.18
dw_filtro.object.tipo_busq.protect='1' // MCZ 17.09.18
dw_filtro.object.nombre_busq.protect='1' // MCZ 17.09.18
//@JAGT FIN 06/02/2018
dw_filtro.object.tipo_busq.protect='1' // MCZ 17.09.18
dw_filtro.object.nombre_busq.protect='1' // MCZ 17.09.18

end event

event ue_activar;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Activar - Para realizar la activación lógica del registro seleccionado
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_pi_n_tentregabl,ll_N_CPROYECTO,ll_N_CITEMDETP
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)

//validacion previa
IF il_tipoventana = 2 THEN
	wf_validacionprevia(4) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN

	ll_fila                   = tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_N_CPROYECTO  =tab_mnto.tp_mnto.dw_datos.object.n_cproyecto[ll_fila]
	ll_N_CITEMDETP   =tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[ll_fila]
	li_pi_n_estado      = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_estado')
	ls_pi_a_nomprg    = Upper(this.classname( ))
	ls_pi_a_usumod    = gs_cod_usuario

	IF  Isvalid(iw_detalle) THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe cerrar la ventana de edición~npara activar el registro.', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF li_pi_n_estado = 1 THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro figura con estado "ACTIVO".', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Ud. desea activar el registro?',Question!,YesNo!) = 1 THEN

		li_pi_n_estado = 1
		
		SQLCA.PKG_USP_DEL_DCTRLDOCS(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_N_CPROYECTO,ll_N_CITEMDETP, ls_po_valor_retorno, ls_po_msg_retorno)
		li_sqlca = sqlca.sqlcode

		IF li_sqlca = -1 THEN
			tab_mnto.tp_mnto.dw_datos.TriggerEvent('dberror')
			ROLLBACK USING SQLCA;
			Return
		ELSEIF integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede activar por error en el proceso~USP_DEL_DCTRLDOCS '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF

		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se activo el registro correctamente.', Information!)

	END IF

END IF
end event

event ue_adicionar;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Adicionar - Llamar a ventana de edición de nuevos registros
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_Fila
String ls_codigo
is_adic_modif = 'A'
datetime ld_pi_d_fecgendoc

//ib_flag = false
//ib_flag_recepcionado=false
//ib_flag_atendido=false
//ib_flag_aprobado=false

dw_filtro.accepttext( )

SELECT TRUNC(SYSDATE )
INTO :ld_pi_d_fecgendoc
FROM DUAL 
USING SQLCA;

//validacion previa
IF il_tipoventana = 2 THEN
	wf_validacionprevia(1) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF dw_filtro.rowcount() = 0 OR isnull(dw_filtro.object.n_cproyecto[1]) OR dw_filtro.object.n_cproyecto[1]<=0 THEN
	MessageBox('Mensaje del Sistema','Debe seleccionar un Proyecto',exclamation!)
	RETURN 
END IF	

ll_Fila             = tab_mnto.tp_mnto.dw_datos.GetRow()
ls_codigo        = String(dw_filtro.object.n_cproyecto[1])
il_n_cproyecto = dw_filtro.object.n_cproyecto[1]

tab_mnto.tabpage_1.enabled=TRUE
tab_mnto.tabpage_2.enabled=FALSE
tab_mnto.tabpage_1.pb_grabar_det.enabled =	TRUE

tab_mnto.tabpage_1.dw_detalle.accepttext()

tab_mnto.tabpage_1.dw_detalle.GetChild("n_codfasepr", idwc_faseproy)
tab_mnto.tabpage_1.dw_detalle.GetChild("n_codprocpr", idwc_etapaproy)

idwc_faseproy.settransobject(SQLCA)
idwc_etapaproy.settransobject(SQLCA)
idwc_faseproy.Retrieve(il_n_codclasepr)
idwc_etapaproy.Retrieve(dw_filtro.object.n_codfasepr[1],il_n_codclasepr)

tab_mnto.tabpage_1.dw_detalle.reset()
tab_mnto.tabpage_1.dw_detalle.settransobject(sqlca)
tab_mnto.tabpage_1.dw_detalle.insertrow(0)
ll_Fila=tab_mnto.tabpage_1.dw_detalle.RowCount()

tab_mnto.tabpage_1.dw_detalle.object.n_cproyecto[1] = il_n_cproyecto
tab_mnto.tabpage_1.dw_detalle.object.d_fecgendoc[1] = ld_pi_d_fecgendoc
tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1] = ld_pi_d_fecgendoc
tab_mnto.tabpage_1.dw_detalle.object.n_codestado[1] = 1
tab_mnto.tabpage_1.dw_detalle.object.n_tipoorigen[1] = 1
tab_mnto.tabpage_1.dw_detalle.object.t_proy.text        = is_desproy
IF dw_filtro.object.n_codfasepr[1] > 0 THEN tab_mnto.tabpage_1.dw_detalle.object.n_codfasepr[1]  =  dw_filtro.object.n_codfasepr[1]
IF dw_filtro.object.n_codprocpr[1] > 0 THEN tab_mnto.tabpage_1.dw_detalle.object.n_codprocpr[1]  =  dw_filtro.object.n_codprocpr[1]

tab_mnto.tabpage_1.dw_detalle.SetItemStatus(1, 0, Primary!, notmodified!)

//f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CPROYECTO','N','S');
//f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CITEMDETP','N','S');
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODFASEPR','N','S');
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODPROCPR','N','S');              
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_PCONTRATAC','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_TIPOORIGEN','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCO','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUN' ,'N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_ASUNTODOCO','N','S')
//f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECGENDOC' ,'N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECRECDOC' ,'N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECAPRDOC' ,'N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCR','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUNR','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASPLAZO','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEDOC','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASREAL' ,'N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEREA','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_DOBS'      ,'N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADORI','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADDES','N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_INDAPRDOC' ,'N','S')
f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODESTADO' ,'N','S')

tab_mnto.selecttab(2)
tab_mnto.tabpage_1.dw_detalle.setColumn('n_codfasepr')
tab_mnto.tabpage_1.dw_detalle.setFocus()	
end event

event ue_anular;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Anular - Para realizar la anulación lógica del registro seleccionado
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_pi_n_tentregabl,ll_N_CPROYECTO,ll_N_CITEMDETP
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno
String	 ls_tabla = 'GPO_TENTREGABLEP'
String	 ls_columna = 'N_TENTREGABL'

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)

//validacion previa
IF il_tipoventana = 2 THEN
	wf_validacionprevia(2) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF
IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN

	ll_fila                   = tab_mnto.tp_mnto.dw_datos.GetRow()
	
	ll_N_CPROYECTO  =tab_mnto.tp_mnto.dw_datos.object.n_cproyecto[ll_fila]
	ll_N_CITEMDETP   =tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[ll_fila]

	li_pi_n_estado      = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_estado')
	ls_pi_a_nomprg    = Upper(this.classname( ))
	ls_pi_a_usumod    = gs_cod_usuario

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
		if wf_integridad_referencial(ls_tabla, ls_columna , ll_pi_n_tentregabl, 'I') = -1 then
			Return
		end if

		li_pi_n_estado = 0
     	SQLCA.PKG_USP_DEL_DCTRLDOCS(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_N_CPROYECTO,ll_N_CITEMDETP, ls_po_valor_retorno, ls_po_msg_retorno)
		
		li_sqlca = sqlca.sqlcode

		IF li_sqlca = -1 THEN
			tab_mnto.tp_mnto.dw_datos.TriggerEvent('dberror')
			ROLLBACK USING SQLCA;
			Return
		ELSEIF integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
		     MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede inactivar por error en el proceso~USP_DEL_DCTRLDOCS '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF

		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se inactivó el registro correctamente.', Information!)

	END IF

END IF
end event

event ue_borrar;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Borrar - Para realizar la eliminación lógica del registro seleccionado
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_pi_n_tentregabl,ll_N_CPROYECTO,ll_N_CITEMDETP
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno
String	 ls_tabla = 'GPO_TENTREGABLEP'
String	 ls_columna = 'N_TENTREGABL'

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)

//validacion previa
IF il_tipoventana = 2 THEN
	wf_validacionprevia(3) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.RowCount() > 0 THEN

	ll_fila                   = tab_mnto.tp_mnto.dw_datos.GetRow()
	ll_N_CPROYECTO  =tab_mnto.tp_mnto.dw_datos.object.n_cproyecto[ll_fila]
	ll_N_CITEMDETP   =tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[ll_fila]

	li_pi_n_estado      = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_estado')
	ls_pi_a_nomprg 	= Upper(this.classname( ))
	ls_pi_a_usumod 	= gs_cod_usuario

	IF  Isvalid(iw_detalle) THEN
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Debe cerrar la ventana de edición~npara borrar el registro.', Exclamation!)
		tab_mnto.tp_mnto.dw_datos.SetFocus()
		Return
	END IF

	IF MessageBox(tab_mnto.tp_mnto.dw_datos.title,'¿Ud. desea borrar el registro?',Question!,YesNo!) = 1 THEN

		//Validar Integridad referencial
		if wf_integridad_referencial(ls_tabla, ls_columna , ll_pi_n_tentregabl, 'B') = -1 then
			Return
		end if

		li_pi_n_estado = 2
		SQLCA.PKG_USP_DEL_DCTRLDOCS(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_N_CPROYECTO,ll_N_CITEMDETP, ls_po_valor_retorno, ls_po_msg_retorno)

		li_sqlca = sqlca.sqlcode

		IF li_sqlca = -1 THEN
			tab_mnto.tp_mnto.dw_datos.TriggerEvent('dberror')
			ROLLBACK USING SQLCA;
			Return
		ELSEIF integer(ls_po_valor_retorno) < 0 THEN
			ROLLBACK USING SQLCA;
			MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Registro no se puede borrar por error en el proceso~USP_DEL_DCTRLDOCS '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
			tab_mnto.tp_mnto.dw_datos.SetFocus()
			Return
		END IF

		COMMIT USING SQLCA;
		This.TriggerEvent('ue_recuperar')
		MessageBox(tab_mnto.tp_mnto.dw_datos.title,'Se borró el registro correctamente.', Information!)

	END IF

END IF
end event

event ue_modificar;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Modificar - Para realizar la modificación del registro seleccionado llamando a la ventana de edición
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_codigo,ll_total, ll_n_ctipodoccomun
Integer li_estado
String ls_fila,ll_c_dffileadj


is_adic_modif = 'M'

//validacion previa
IF il_tipoventana = 2 THEN
	wf_validacionprevia(5) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.dw_datos.Rowcount() > 0 THEN
	
	tab_mnto.tabpage_1.enabled=TRUE
	tab_mnto.tabpage_2.enabled=TRUE
	//tab_mnto.tabpage_2.dw_adjunto.modify("b_adicionar.enabled=1")
				
	ll_fila  = tab_mnto.tp_mnto.dw_datos.GetRow()
	ls_fila = Right('000000'+trim(string(ll_fila)),6)
	
	ll_codigo = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'N_CPROYECTO')
	il_N_CITEMDETP = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'N_CITEMDETP')
	li_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_estado')
		
	tab_mnto.tabpage_1.dw_detalle.GetChild("n_codfasepr", idwc_faseproy)
	tab_mnto.tabpage_1.dw_detalle.GetChild("n_codprocpr", idwc_etapaproy)
		
	idwc_faseproy.settransobject(SQLCA)
	idwc_etapaproy.settransobject(SQLCA)
	idwc_faseproy.Retrieve(il_n_codclasepr)

	idwch_detalle.setTransObject(SQLCA)
	idwch_detalle.retrieve(il_n_cproyecto,il_N_CITEMDETP) 
	idwc_etapaproy.Retrieve( tab_mnto.tp_mnto.dw_datos.object.n_codfasepr[ll_fila],il_n_codclasepr)

	tab_mnto.tabpage_1.dw_detalle.object.t_proy.text=is_desproy
		
	tab_mnto.tabpage_1.dw_detalle.Retrieve(ll_codigo, il_N_CITEMDETP)
	tab_mnto.tabpage_2.dw_adjunto.Retrieve(ll_codigo, il_N_CITEMDETP)

	IF li_estado <> 1 THEN
		tab_mnto.tabpage_1.pb_grabar_det.enabled = FALSE
			
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CPROYECTO','S','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CITEMDETP','S','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODFASEPR','S','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODPROCPR','S','S');              
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_PCONTRATAC','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_TIPOORIGEN','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCO','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUN' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_ASUNTODOCO','S','S')
		//f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECGENDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECRECDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FECAPRDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCR','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_NDOCCOMUNR','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASPLAZO','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEDOC','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_NDIASREAL' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'D_FFINATEREA','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_DOBS'      ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADORI','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CUNIDADDES','S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_INDAPRDOC' ,'S','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODESTADO' ,'S','S')
	ELSE
		ll_n_ctipodoccomun = tab_mnto.tabpage_1.dw_detalle.object.N_CTIPODOCCO[1]
		SELECT NVL(N_NDATOSSEG,0)
		INTO :ll_reqsegtramite 
		FROM GPO_TIPODOCCOMUN 
		WHERE N_CTIPODOCCO = :ll_n_ctipodoccomun 
		USING SQLCA;
		IF ISNULL(ll_reqsegtramite) THEN ll_reqsegtramite = 0
		IF ll_reqsegtramite = 0 THEN
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_tipoorigen","S","S")
			//f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecgendoc","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomun","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidadori","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidaddes","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ctipodoccr","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomunr","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecrecdoc","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasplazo","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinatedoc","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_pcontratac","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasreal","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinaterea","S","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecaprdoc","S","S")	
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_indaprdoc","S","S")	
		ELSE
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_tipoorigen","N","S")
			//f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecgendoc","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomun","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidadori","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_cunidaddes","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ctipodoccr","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_ndoccomunr","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecrecdoc","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasplazo","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinatedoc","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"c_pcontratac","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_ndiasreal","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_ffinaterea","N","S")
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"d_fecaprdoc","N","S")	
			f_protegecol(tab_mnto.tabpage_1.dw_detalle,"n_indaprdoc","N","S")				
		END IF
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CPROYECTO','N','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CITEMDETP','N','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODFASEPR','N','S');
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODPROCPR','N','S');              
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CTIPODOCCO','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_ASUNTODOCO','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'C_DOBS','N','S')
		f_protegecol(tab_mnto.tabpage_1.dw_detalle,'N_CODESTADO' ,'N','S')
		tab_mnto.tabpage_1.pb_grabar_det.enabled = TRUE
	END IF

END IF
IF ISVALID(m_base_mnto) THEN 
	m_base_mnto.m_registro.m_nuevo.Enabled=True
END IF
tab_mnto.selecttab(2)
tab_mnto.tabpage_1.dw_detalle.setColumn('N_CODFASEPR')
tab_mnto.tabpage_1.dw_detalle.setFocus()

end event

event ue_preliminar;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Preliminar - Para realizar la visualización del reporte del catalogo actual en la ventana de vista de reportes
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
long ll_fila, ll_cproyecto, ll_n_codclasepr

//validacion previa
IF il_tipoventana = 2 THEN
	wf_validacionprevia(7) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF tab_mnto.tp_mnto.Enabled = TRUE AND tab_mnto.SelectedTab = 1 THEN
	dw_reporte.dataobject = 'dw_rpt_dctrldocs'
	dw_reporte.SetTransObject(SQLCA)
	iuo_previo = Create uo_preview
	iuo_previo.dw_data=dw_reporte
	iuo_previo.is_dataobject='dw_rpt_dctrldocs'
	ll_cproyecto = dw_filtro.object.n_cproyecto[1]
	ll_n_codclasepr = dw_filtro.object.n_codclasepr[1]
	dw_reporte.Retrieve(ll_cproyecto, ll_n_codclasepr)
ELSEIF tab_mnto.tabpage_2.Enabled = TRUE AND tab_mnto.SelectedTab = 3 THEN
	dw_reporte.dataobject = 'dw_rpt_dctrldocsdet'
	dw_reporte.SetTransObject(SQLCA)
	iuo_previo = Create uo_preview
	iuo_previo.dw_data=dw_reporte
	iuo_previo.is_dataobject='dw_rpt_dctrldocsdet'
	ll_cproyecto = dw_filtro.object.n_cproyecto[1]
	dw_reporte.Retrieve(ll_cproyecto)
END IF

OpenSheetWithParm(iw_preview,iuo_previo,W_PRINCIPAL,0,Original!)
end event

event ue_recuperar;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Recuperar - Refrescar Dw bandeja tipo de entregable
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String ls_colname, ls_filtro
long ll_n_cproyecto,ll_fila, ll_n_codclasepr, ll_n_codfasepr, ll_n_codprocpr
Integer li_len

ls_filtro = " 0 = 0"

//validacion previa
IF il_tipoventana = 2 THEN
	wf_validacionprevia(6) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN
		il_retvalidacion = 0
		RETURN
	END IF
END IF

IF  dw_filtro.Rowcount()=0 OR isnull(dw_filtro.object.n_cproyecto[1])  OR  dw_filtro.object.n_cproyecto[1] <=0 THEN
	RETURN
END IF	

ll_n_cproyecto = dw_filtro.object.n_cproyecto[1]
//@JAGT INI 06/02/2018
ll_n_codclasepr = dw_filtro.object.n_codclasepr[1]
ll_n_codfasepr = dw_filtro.object.n_codfasepr[1]
ll_n_codprocpr = dw_filtro.object.n_codprocpr[1]
//@JAGT FIN 06/02/2018
tab_mnto.tp_mnto.dw_datos.SetTransObject(SQLCA)
tab_mnto.tp_mnto.dw_datos.Reset()
tab_mnto.tabpage_1.dw_detalle.Reset()	
tab_mnto.tabpage_2.dw_adjunto.Reset()

tab_mnto.selecttab(1)
tab_mnto.tp_mnto.dw_datos.setFocus()	

tab_mnto.tabpage_1.enabled=FALSE
tab_mnto.tabpage_2.enabled=FALSE

ls_colname = is_order + "_t.Color = '8388608'" //Color navy
tab_mnto.tp_mnto.dw_datos.Modify(ls_colname)
//@JAGT INI 06/02/2018
tab_mnto.tp_mnto.dw_datos.Retrieve(ll_n_cproyecto, ll_n_codclasepr)
IF ll_n_codfasepr > 0 THEN ls_filtro += " AND (n_codfasepr =" + String(ll_n_codfasepr) + ")"
IF ll_n_codprocpr > 0 THEN ls_filtro += " AND (n_codprocpr =" + String(ll_n_codprocpr) + ")"
li_len = Len( ls_filtro)
IF li_len = 0 THEN
	tab_mnto.tp_mnto.dw_datos.SetFilter("")
	tab_mnto.tp_mnto.dw_datos.Filter()
ELSE
	tab_mnto.tp_mnto.dw_datos.setfilter(ls_filtro)
	tab_mnto.tp_mnto.dw_datos.filter()
END IF
//@JAGT FIN 06/02/2018

tab_mnto.tp_mnto.dw_datos.SetRowFocusIndicator(Hand!)
tab_mnto.tp_mnto.dw_datos.TriggerEvent(RowFocusChanged!)

//tab_mnto.tp_mnto.dw_datos.SetSort("N_NUMDOCADJ ASC")
//tab_mnto.tp_mnto.dw_datos.Sort()

tab_mnto.tp_mnto.dw_tipo_origen.triggerevent ('rowfocuschanged')
end event

event close;call super::close;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Close - Cierra ventana preliminar si estuviera abierto
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

IF IsValid(iw_preview) THEN
	CLOSE(iw_preview)
END IF

IF IsValid(iw_detalle) THEN
	CLOSE(iw_detalle)
END IF

end event

event ue_filtrar;//validacion previa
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
			MessageBox(gs_nom_sistema, "No se encontró información para el filtro indicado.", Exclamation!)
		END IF
	ELSE
		IF tab_mnto.tp_mnto.dw_datos.rowcount() = 0 THEN
			MessageBox(gs_nom_sistema, "No se encontró información para el filtro indicado.", Exclamation!)
		END IF
	END IF
end event

event ue_exportar;call super::ue_exportar;
//exportar
IF il_tipoventana = 2 THEN
	wf_validacionprevia(6) //Para mostrar el mensaje de validación previa.
	IF il_retvalidacion = -1 THEN 
		il_retvalidacion = 0
		RETURN
	END IF
END IF


end event

event activate;call super::activate;changemenu(m_base_mnto)
f_habilita_opciones('N') //habilitar para prueba y producción cuando se haya superado lo de acceso
f_habilita_acciones_menu(is_nombremenu, is_tipo_acceso)

end event

type st_error_busqueda from w_base_mnto`st_error_busqueda within w_mnto_dctrldocs
integer x = 1138
integer y = 1084
end type

type dw_reporte from w_base_mnto`dw_reporte within w_mnto_dctrldocs
integer x = 1449
integer y = 960
integer width = 1015
integer height = 260
string dataobject = "dw_rpt_dctrldocs"
end type

type pb_find from w_base_mnto`pb_find within w_mnto_dctrldocs
boolean visible = false
integer x = 2487
integer y = 2368
boolean enabled = false
end type

type em_texto from w_base_mnto`em_texto within w_mnto_dctrldocs
boolean visible = false
integer x = 1051
integer y = 2372
boolean enabled = false
textcase textcase = upper!
end type

type st_1 from w_base_mnto`st_1 within w_mnto_dctrldocs
boolean visible = false
integer x = 585
integer y = 2376
end type

type tab_mnto from w_base_mnto`tab_mnto within w_mnto_dctrldocs
integer x = 50
integer y = 384
integer width = 4960
integer height = 1860
integer textsize = -8
long backcolor = 15780518
tabpage_1 tabpage_1
tabpage_2 tabpage_2
tabpage_3 tabpage_3
end type

on tab_mnto.create
this.tabpage_1=create tabpage_1
this.tabpage_2=create tabpage_2
this.tabpage_3=create tabpage_3
call super::create
this.Control[]={this.tp_mnto,&
this.tabpage_1,&
this.tabpage_2,&
this.tabpage_3}
end on

on tab_mnto.destroy
call super::destroy
destroy(this.tabpage_1)
destroy(this.tabpage_2)
destroy(this.tabpage_3)
end on

event tab_mnto::clicked;call super::clicked;//CHOOSE CASE index
//	CASE 1
//		wf_control_edicion('TABSINI')
//END CHOOSE
end event

event tab_mnto::selectionchanged;//Integer li_estado
//Long ll_fila

Integer li_rpta, li_fila, li_ind = 0
Long ll_len
dwitemstatus ldws_status

//IF tab_mnto.tp_mnto.dw_datos.Rowcount() <= 0 THEN RETURN

//IF NOT ISVALID(m_base_mnto) THEN RETURN

//ll_fila  = tab_mnto.tp_mnto.dw_datos.GetRow()
//li_estado = tab_mnto.tp_mnto.dw_datos.GetItemNumber(ll_fila,'n_estado')
//IF li_estado <> 1 THEN RETURN

// SED-FON-127--------------------

		dw_filtro.object.anio.protect='1' 
		dw_filtro.object.correlativo.protect='1' 
		dw_filtro.object.anio.background.color = rgb(192,192,192) 
		dw_filtro.object.correlativo.background.color = rgb(192,192,192) 
		dw_filtro.setitem(dw_filtro.getrow(),'anio',0)
		dw_filtro.setitem(dw_filtro.getrow(),'correlativo',0)
		pb_busqueda.enabled = false //24.03.2023
		//pb_busqueda.event clicked()
		
// SED-FON-127--------------------

Choose case newindex
	case 1
		Choose case wf_validar_cambios()
			Case 2
				tab_mnto.selecttab(2)
				Return
			Case 3
				tab_mnto.selecttab(3)
				Return
		End Choose
		tab_mnto.tabpage_1.enabled=FALSE
		tab_mnto.tabpage_2.enabled=FALSE
		f_habilita_acciones_menu(is_nombremenu, is_tipo_acceso)
//		m_base_mnto.m_registro.m_nuevo.Enabled=True
//		m_base_mnto.m_registro.m_activar.Enabled=True
//		m_base_mnto.m_registro.m_anular.Enabled=True
//		m_base_mnto.m_registro.m_borrar.Enabled=True
//		m_base_mnto.m_registro.m_modificar.Enabled=True
//		m_base_mnto.m_registro.m_exportar.Enabled=True
//		m_base_mnto.m_registro.m_anular.Enabled=True
//		m_base_mnto.m_registro.m_recuperar.Enabled=True
//		m_base_mnto.m_registro.m_filtrar.Enabled=True
//		m_base_mnto.m_registro.m_vistaprevia.Enabled = True
		//@JAGT INI 06/02/2018
		dw_filtro.modify("b_busqueda.enabled=1")
		IF dw_filtro.object.n_cproyecto[1] > 0 THEN
			dw_filtro.object.n_codfasepr.background.color = rgb(255,255,255) // Blanco
			dw_filtro.object.n_codprocpr.background.color = rgb(255,255,255) // Blanco
			dw_filtro.object.n_codfasepr.protect='0' // Desbloqueado
			dw_filtro.object.n_codprocpr.protect='0' // Desbloqueado
		ELSE
		dw_filtro.object.n_codfasepr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.n_codprocpr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.n_codfasepr.protect='1' // Bloqueado
		dw_filtro.object.n_codprocpr.protect='1' // Bloqueado
		END IF
		//@JAGT FIN 06/02/2018
	case 2
		//DOCUMENTOS ADJUNTOS
		tab_mnto.tabpage_2.dw_adjunto.accepttext()
		ldws_status = tab_mnto.tabpage_2.dw_adjunto.getitemstatus(1 , 0, primary! )
		If ldws_status = newmodified! Then
			li_rpta = Messagebox(tab_mnto.tabpage_2.dw_adjunto.title,'Esta ingresando nuevo documento adjunto.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
			IF li_rpta = 2 THEN
				tab_mnto.selecttab(3)
				Return
			ELSEIF li_rpta = 1 THEN
				w_mnto_dctrldocs.TriggerEvent('ue_recuperafila')
			END IF
		ElseIf ldws_status = datamodified! Then
			li_rpta = Messagebox(tab_mnto.tabpage_2.dw_adjunto.title,'Documento adjunto ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
			IF li_rpta = 2 THEN
				tab_mnto.selecttab(3)
				Return
			ELSEIF li_rpta = 1 THEN
				w_mnto_dctrldocs.TriggerEvent('ue_recuperafila')
			END IF
		End If
		m_base_mnto.m_registro.m_nuevo.Enabled=False
		m_base_mnto.m_registro.m_activar.Enabled=false
		m_base_mnto.m_registro.m_anular.Enabled=false
		m_base_mnto.m_registro.m_borrar.Enabled=False
		m_base_mnto.m_registro.m_modificar.Enabled=False
		m_base_mnto.m_registro.m_exportar.Enabled=False
		m_base_mnto.m_registro.m_anular.Enabled=False
		m_base_mnto.m_registro.m_recuperar.Enabled=False
		m_base_mnto.m_registro.m_filtrar.Enabled=False
		m_base_mnto.m_registro.m_vistaprevia.Enabled = False
		IF is_tipo_acceso = 'M' THEN
			tab_mnto.tabpage_1.pb_grabar_det.enabled = TRUE
		ELSE
			tab_mnto.tabpage_1.pb_grabar_det.enabled = FALSE
		END IF
		//@JAGT INI 06/02/2018
		dw_filtro.modify("b_busqueda.enabled=0")
		dw_filtro.object.n_codfasepr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.n_codprocpr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.n_codfasepr.protect='1' // Bloqueado
		dw_filtro.object.n_codprocpr.protect='1' // Bloqueado
		//@JAGT FIN 06/02/2018
	case 3
		//DETALLE DOCUMENTO
		tab_mnto.tabpage_1.dw_detalle.accepttext()
		ldws_status = tab_mnto.tabpage_1.dw_detalle.getitemstatus(1 , 0, primary! )
		If ldws_status = newmodified! Then
			li_rpta = Messagebox(tab_mnto.tabpage_1.dw_detalle.title,'Esta ingresando nuevo detalle.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
			IF li_rpta = 2 THEN
				tab_mnto.selecttab(2)
				Return
			ELSEIF li_rpta = 1 THEN
				w_mnto_dctrldocs.TriggerEvent('ue_recuperafila')
			END IF
		ElseIf ldws_status = datamodified! Then
			li_rpta = Messagebox(tab_mnto.tabpage_1.dw_detalle.title,'Detalle ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
			IF li_rpta = 2 THEN
				tab_mnto.selecttab(2)
				Return
			ELSEIF li_rpta = 1 THEN
				w_mnto_dctrldocs.TriggerEvent('ue_recuperafila')
			END IF
		End If
		m_base_mnto.m_registro.m_nuevo.Enabled=False
		m_base_mnto.m_registro.m_activar.Enabled=false
		m_base_mnto.m_registro.m_anular.Enabled=false
		m_base_mnto.m_registro.m_borrar.Enabled=False
		m_base_mnto.m_registro.m_modificar.Enabled=False
		m_base_mnto.m_registro.m_exportar.Enabled=False
		m_base_mnto.m_registro.m_anular.Enabled=False
		m_base_mnto.m_registro.m_recuperar.Enabled=True
		m_base_mnto.m_registro.m_filtrar.Enabled=False
		m_base_mnto.m_registro.m_vistaprevia.Enabled = True
		IF tab_mnto.tabpage_2.dw_adjunto.RowCount()>0 THEN
			tab_mnto.tabpage_2.dw_adjunto.Trigger Event RowFocusChanged(1)
		END IF
		//@JAGT INI 06/02/2018
		dw_filtro.modify("b_busqueda.enabled=0")
		dw_filtro.object.n_codfasepr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.n_codprocpr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.n_codfasepr.protect='1' // Bloqueado
		dw_filtro.object.n_codprocpr.protect='1' // Bloqueado
		FOR li_fila = 1 TO tab_mnto.tabpage_2.dw_adjunto.rowcount()
			ll_len = len(string(tab_mnto.tabpage_2.dw_adjunto.object.c_dffileadj[li_fila]))
			IF ll_len <= 1 THEN
				li_ind = 1
				EXIT
			END IF
		NEXT
		IF tab_mnto.tabpage_2.dw_adjunto.rowcount() > 0 THEN
			tab_mnto.tabpage_2.cb_adjuntar.visible = TRUE
			IF li_ind = 0 THEN 
				tab_mnto.tabpage_2.cb_previo.visible = TRUE
			ELSEIF li_ind = 1 THEN 
				tab_mnto.tabpage_2.cb_previo.visible = FALSE
			END IF
		ELSEIF tab_mnto.tabpage_2.dw_adjunto.rowcount() = 0 OR li_ind = 1 THEN
			tab_mnto.tabpage_2.cb_adjuntar.visible = FALSE
			tab_mnto.tabpage_2.cb_previo.visible = FALSE
		END IF
		//@JAGT FIN 06/02/2018
		IF is_tipo_acceso = 'M' THEN
			tab_mnto.tabpage_2.pb_1.enabled = TRUE
			tab_mnto.tabpage_2.cb_adjuntar.enabled = TRUE
		ELSE
			tab_mnto.tabpage_2.pb_1.enabled = FALSE
			tab_mnto.tabpage_2.cb_adjuntar.enabled = FALSE
		END IF
		// SED-FON-127--------------------
		case 4
		dw_filtro.object.anio.protect='0' 
		dw_filtro.object.correlativo.protect='0' 
		dw_filtro.object.anio.background.color = rgb(255,255,255) 
		dw_filtro.object.correlativo.background.color = rgb(255,255,255) 
		
		tab_mnto.tabpage_3.dw_tramite.settransobject(sqlca)
		tab_mnto.tabpage_3.dw_tramite.insertrow(0)
		tab_mnto.tabpage_3.dw_3.settransobject(sqlca)
		
		
		dw_filtro.object.n_codfasepr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.n_codprocpr.background.color = rgb(192,192,192) // Silver
		dw_filtro.object.tipo_busq.background.color = rgb(192,192,192) // MCZ 17.09.18
		dw_filtro.object.nombre_busq.background.color = rgb(192,192,192) // MCZ 17.09.18
		dw_filtro.object.clasdoc.background.color = rgb(192,192,192) // MCZ 17.09.18
		dw_filtro.object.n_codfasepr.protect='1' // Bloqueado
		dw_filtro.object.n_codprocpr.protect='1' // Bloqueado
		dw_filtro.object.clasdoc.protect='1' // MCZ 17.09.18
		dw_filtro.object.tipo_busq.protect='1' // MCZ 17.09.18
		dw_filtro.object.nombre_busq.protect='1' // MCZ 17.09.18
		pb_busqueda.enabled = true //24.03.2023
		// SED-FON-127--------------------
End choose
end event

type tp_mnto from w_base_mnto`tp_mnto within tab_mnto
integer y = 112
integer width = 4923
integer height = 1732
long backcolor = 15780518
string text = "Control de Documentos Adjuntos"
string picturename = "Form!"
dw_tipo_origen dw_tipo_origen
end type

on tp_mnto.create
this.dw_tipo_origen=create dw_tipo_origen
int iCurrent
call super::create
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=this.dw_tipo_origen
end on

on tp_mnto.destroy
call super::destroy
destroy(this.dw_tipo_origen)
end on

type dw_datos from w_base_mnto`dw_datos within tp_mnto
integer x = 503
integer y = 16
integer width = 3502
integer height = 1692
string title = "Bandeja Control de Documentos Adjuntos"
string dataobject = "dw_mto_dctrldocs"
end type

event dw_datos::clicked;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Clicked - Ordena de forma ASC y DESC las columnas de la bandeja tipo de entragable
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@JAGT		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_cproyecto, value
Integer li_citemdetp, li_indicador, li_maxnumdoc, li_numitem, li_filenum
String ls_name, ls_colname, docname, named1, ext, ls_codint, ls_tipodoc, ls_tipoorigen, ls_n_citemdetp, ls_ext, ls_rutarelativaadj
String ls_orden, ls_nombreventana, ls_rutaadj, ls_secuencia, ls_archivo1, ls_subdirectorioproyecto, ls_archivo2
DateTime ldt_fechoy
str_argumentos lstr_arg

this.triggerevent ('rowfocuschanged')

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

ls_nombreventana = parent.classname()
This.ScrollToRow(row)
CHOOSE CASE dwo.name
	CASE 'p_archivo'
	li_indicador = this.object.indicador_adj[this.getrow()]
	ll_cproyecto = this.object.n_cproyecto[this.getrow()]
	li_citemdetp = this.object.n_citemdetp[this.getrow()]

	IF li_indicador > 0 THEN  //Existe adjunto
		lstr_arg.arg_long[1] = ll_cproyecto
		lstr_arg.arg_integer[1] = li_citemdetp
		openwithparm(w_edt_dctrldocs_new,lstr_arg)
	ELSE
		ls_rutaadj = f_parametro(6)
		ldt_fechoy = f_fechasis('S')

		value = GetFileOpenName("Select File", &
			docname, named1, ext, &
			 + "Doc Files (*.doc),*.DOC," &
			 + "Excel Files (*.xls),*.XLS," &
			 + "Ppt Files (*.ppt),*.PPT," &
			 + "Pdf Files (*.pdf),*.PDF," &
			 + "Text Files (*.txt),*.TXT," &
			 + "Jpg Files (*.jpg),*.JPG")
		
		IF LEFT(RIGHT(named1,4),1) = '.' THEN
			ls_ext = UPPER(RIGHT(named1,3))
		ELSE
			ls_ext = UPPER(RIGHT(named1,4))
		END IF
		
		IF value = 1 THEN
			
			SELECT NVL(MAX(N_NUMDOCADJ),0) + 1 INTO :li_maxnumdoc
			FROM GPO_DCTRLDOCSDET
			WHERE
			N_CPROYECTO = :ll_cproyecto AND
			N_CITEMDETP = :li_citemdetp;
			
			SELECT N_NUMITEM INTO :li_numitem
			FROM GPO_DETCATALOGO
			WHERE
			N_CCATALOGO = 30 AND
			C_DDCATALOGO = :ls_ext;
			
			ls_codint     		= STRING(ll_cproyecto,"00000000;(00000000);*******;empty")
			ls_tipodoc    	= STRING(tab_mnto.tp_mnto.dw_datos.object.n_ctipodocco[this.getrow()],"000;(000);***;empty")
			ls_tipoorigen 	= STRING(tab_mnto.tp_mnto.dw_datos.object.n_tipoorigen[this.getrow()],"000;(000);***;empty")
			ls_n_citemdetp = STRING(tab_mnto.tp_mnto.dw_datos.object.n_citemdetp[this.getrow()],"000;(000);***;empty")
			ls_secuencia   	= STRING(li_maxnumdoc,"000;(000);***;empty")
			ls_archivo1   	= ls_codint + ls_tipodoc + ls_tipoorigen + ls_n_citemdetp + ls_secuencia + "." + ls_ext
			ls_subdirectorioproyecto = f_crea_carpetabase_proyecto(ll_cproyecto)
			ls_archivo2   	= ls_rutaadj + ls_subdirectorioproyecto + ls_archivo1
			ls_rutarelativaadj = ls_subdirectorioproyecto + ls_archivo1

			IF FILEEXISTS(ls_rutaadj + ls_subdirectorioproyecto) THEN  //Existe conexión con el File Server?
				IF messagebox("Adjuntar","¿Confirmar Operación?",Question!,YesNo!) = 1 THEN
					INSERT INTO GPO_DCTRLDOCSDET
					(A_USUCRE,
					A_FECCRE,
					A_USUMOD,
					A_FECMOD,
					A_NOMPRG,
					N_ESTADO,
					N_CPROYECTO,
					N_CITEMDETP,
					N_NUMDOCADJ,
					C_DESFILEADJ,
					N_TACCIONADJ,
					C_DFFILEADJ,
					N_TIPOFILE,
					N_FILEEXISTE)
					VALUES
					(:gs_cod_usuario_bd,
					:ldt_fechoy,
					:gs_cod_usuario_bd,
					:ldt_fechoy,
					:ls_nombreventana,
					1,
					:ll_cproyecto,
					:li_citemdetp,
					:li_maxnumdoc,
					:docname,
					1,
					:ls_rutarelativaadj,
					:li_numitem,
					1);
			
					IF SQLCA.SQLCODE = 0 THEN
						li_filenum = FileCopy (docname , ls_archivo2, TRUE)
						COMMIT;
						w_mnto_dctrldocs.tab_mnto.tp_mnto.dw_datos.Retrieve(w_mnto_dctrldocs.il_n_cproyecto, w_mnto_dctrldocs.il_n_codclasepr)
					ELSE
						ROLLBACK;
						IF FileExists(ls_archivo2) THEN
							FileDelete(ls_archivo2)
						END IF					
						messagebox("Aviso","Error al actualizar: " + SQLCA.SQLERRTEXT,StopSign!)
					END IF
				END IF
			ELSE
				messagebox("Aviso","No hay conexión con el FILE SERVER. Transacción Cancelada",StopSign!)
			END IF
		END IF
	END IF
END CHOOSE
end event

event dw_datos::doubleclicked;call super::doubleclicked;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Doble Clicked - Consultar el registro
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
@JOC		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Integer li_estado
Long ll_fila

IF this.Rowcount() <= 0 THEN RETURN

IF dwo.Type = "column" THEN
	ll_fila  = this.GetRow()
	li_estado = this.GetItemNumber(ll_fila,'n_estado')

	IF li_estado = 0 THEN
		//tab_mnto.tabpage_2.dw_adjunto.Enabled = False
		f_protegedw(tab_mnto.tabpage_2.dw_adjunto, 'S', 'S')
		tab_mnto.tabpage_2.dw_adjunto.Modify("b_adicionar.enabled = 0")
		tab_mnto.tabpage_2.dw_adjunto.Modify("b_borrar.enabled = 0")
		tab_mnto.tabpage_2.cb_adjuntar.enabled = FALSE
		tab_mnto.tabpage_2.cb_previo.enabled = FALSE
		tab_mnto.tabpage_2.pb_1.Enabled        = False
	ELSE
		//tab_mnto.tabpage_2.dw_adjunto.Enabled = True
		f_protegedw(tab_mnto.tabpage_2.dw_adjunto, 'N', 'S')
		tab_mnto.tabpage_2.dw_adjunto.Modify("b_adicionar.enabled = 1")
		tab_mnto.tabpage_2.dw_adjunto.Modify("b_borrar.enabled = 1")
		tab_mnto.tabpage_2.cb_adjuntar.enabled = TRUE
		tab_mnto.tabpage_2.cb_previo.enabled = TRUE
		tab_mnto.tabpage_2.pb_1.Enabled           = True
	END IF

	w_mnto_dctrldocs.TriggerEvent('ue_recuperafila')

	tab_mnto.selecttab(2)
	tab_mnto.tabpage_1.dw_detalle.setColumn('n_cproyecto')
	tab_mnto.tabpage_1.dw_detalle.setFocus()
END IF
end event

event dw_datos::dberror;call super::dberror;/*
Autor		    : Jose Ortega C.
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

event dw_datos::rowfocuschanged;call super::rowfocuschanged;//w_mnto_dctrldocs.TriggerEvent('ue_recuperafila')


end event

type dw_tipo_origen from datawindow within tp_mnto
integer x = 5
integer y = 16
integer width = 498
integer height = 400
integer taborder = 40
boolean bringtotop = true
string title = "none"
string dataobject = "dw_dddw_tipoorigen"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event rowfocuschanged;
Long ll_total
String ls_filtro

this.selectrow(0,false)
this.selectrow(this.getrow(),true)

is_origendoc = this.getitemstring(this.getrow(),'gpo_detcatalogo_c_ddcatalogo')

is_filtro3 = "(c_ddcatalogo = '" + upper(is_origendoc) + "')"

IF len(trim(is_filtro1)) > 0 THEN
	ls_filtro = is_filtro1
	IF len(trim(is_filtro2)) > 0 THEN
		ls_filtro = is_filtro1 + " AND " + is_filtro2
		IF len(trim(is_filtro3)) > 0 THEN
			ls_filtro = is_filtro1 + " AND " + is_filtro2 + " AND " + is_filtro3
		ELSE
		ls_filtro = is_filtro1 + " AND " + is_filtro2
		END IF
	ELSE
		IF len(trim(is_filtro3)) > 0 THEN
			ls_filtro = is_filtro1 + " AND " + is_filtro3
		ELSE
			ls_filtro = is_filtro1
		END IF				
	END IF
ELSE
	IF len(trim(is_filtro2)) > 0 THEN
		ls_filtro = is_filtro2
		IF len(trim(is_filtro3)) > 0 THEN
			ls_filtro = is_filtro2 + " AND " + is_filtro3
		ELSE
			ls_filtro = is_filtro2
		END IF
	ELSE
		IF len(trim(is_filtro3)) > 0 THEN
			ls_filtro = is_filtro3
		ELSE
			ls_filtro = ""
		END IF
	END IF
END IF

tab_mnto.tp_mnto.dw_datos.SetFilter(ls_filtro)
tab_mnto.tp_mnto.dw_datos.Filter()
end event

type tabpage_1 from userobject within tab_mnto
integer x = 18
integer y = 112
integer width = 4923
integer height = 1732
long backcolor = 15780518
string text = "Detalle Documento"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
pb_cancel_det pb_cancel_det
pb_grabar_det pb_grabar_det
dw_detalle dw_detalle
end type

on tabpage_1.create
this.pb_cancel_det=create pb_cancel_det
this.pb_grabar_det=create pb_grabar_det
this.dw_detalle=create dw_detalle
this.Control[]={this.pb_cancel_det,&
this.pb_grabar_det,&
this.dw_detalle}
end on

on tabpage_1.destroy
destroy(this.pb_cancel_det)
destroy(this.pb_grabar_det)
destroy(this.dw_detalle)
end on

type pb_cancel_det from picturebutton within tabpage_1
boolean visible = false
integer x = 1847
integer y = 1580
integer width = 411
integer height = 128
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string picturename = ".\imagenes\cancelar.jpg"
alignment htextalign = left!
end type

event clicked;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Funcion para validar cambios al salir sin grabar
Fecha		    : 10-11-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jortegac		11-11-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

integer li_rpta, li_fila

dwitemstatus ldws_status

tab_mnto.tabpage_1.dw_detalle.accepttext( )

ldws_status = tab_mnto.tabpage_1.dw_detalle.getitemstatus(1 , 0, primary! )

for li_fila =1 to tab_mnto.tabpage_1.dw_detalle.rowcount()
	ldws_status = tab_mnto.tabpage_1.dw_detalle.getitemstatus(li_fila, 0, primary! )
	If ldws_status = newmodified! or ( ldws_status = new! and ii_insert =0 ) then
		li_rpta = Messagebox(tab_mnto.tabpage_1.dw_detalle.Title,'Esta ingresando un nuevo registro.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
		If li_rpta = 2 then
			Return 2
		ElseIf li_rpta = 1 then
			tab_mnto.tabpage_1.dw_detalle.reset()
			tab_mnto.tabpage_1.dw_detalle.retrieve(il_n_cproyecto, il_n_citemdetp)
			exit
		End If
	ElseIf ldws_status = datamodified! Then
		li_rpta = Messagebox(tab_mnto.tabpage_1.dw_detalle.Title,'El registro ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
		If li_rpta = 2 then
			Return 2
		ElseIf li_rpta = 1 then
			tab_mnto.tabpage_1.dw_detalle.reset()
			tab_mnto.tabpage_1.dw_detalle.retrieve(il_n_cproyecto, il_n_citemdetp)
			exit
		End If
	End If
Next

wf_control_edicion('TABSINI')

return 0
end event

type pb_grabar_det from picturebutton within tabpage_1
integer x = 1371
integer y = 1580
integer width = 411
integer height = 128
integer taborder = 20
integer textsize = -10
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string picturename = ".\imagenes\grabar.jpg"
string disabledname = ".\imagenes\grabar_disable.jpg"
alignment htextalign = left!
end type

event clicked;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Grabar - Grabar en base de datos los datos registrados Control de Documentos Adjuntos
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jortegac	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

string  			ls_spbd, ls_pi_a_usucre, ls_pi_a_usumod, ls_pi_a_nomprg
String				ls_po_valor_retorno = Space(5), ls_po_msg_retorno = Space(250)
string 			ls_c_pcontratac, ls_c_ndoccomun, ls_c_asuntodoco, ls_c_ndoccomunr, ls_c_dobs	
integer			li_sqlca, li_pi_n_estado, li_return
long  				ll_n_cproyecto, ll_n_citemdetp, ll_n_codrol, ll_n_pctjededic, ll_po_n_citemdetp
long 				ll_fila, ll_numrowsc,ll_codigo
long 				ll_n_codfasepr, ll_n_codprocpr, ll_n_tipoorigen, ll_n_ctipodocco,ll_n_ctipodoccr,ll_n_ndiasplazo,ll_n_ndiasreal	,ll_n_cunidadori, ll_n_cunidaddes, ll_n_indaprdoc	,ll_n_codestado		
datetime 		ld_d_fecgendoc, ld_d_fecrecdoc, ld_d_fecaprdoc, ld_d_ffinatedoc, ld_d_ffinaterea
datetime 		ld_pi_a_feccre, ld_pi_a_fecmod, ld_lastfecact, ld_d_finiasigna, ld_d_ffinasigna

SELECT TRUNC(SYSDATE )
INTO :ld_pi_a_feccre
FROM DUAL;

ld_pi_a_fecmod = ld_pi_a_fecmod
tab_mnto.tabpage_1.dw_detalle.AcceptText()

IF tab_mnto.tabpage_1.dw_detalle.Rowcount() > 0 THEN

	//Para guardar debe modificado el registro
	ll_numrowsc 	    = tab_mnto.tabpage_1.dw_detalle.ModifiedCount()
	IF is_adic_modif <> 'A' THEN
		IF ll_numrowsc <= 0 OR ISNULL(ll_numrowsc) THEN
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Usuario no realizó ninguna modificación al registro.', Exclamation!)
			tab_mnto.tabpage_1.dw_detalle.SetColumn('N_CODFASEPR')
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return
		END IF
	END IF

	If wf_validar_campos() <> 1 Then Return // Validar campos obligatorios
		ll_fila            	    = tab_mnto.tabpage_1.dw_detalle.GetRow()	
		ll_N_CPROYECTO 		= tab_mnto.tabpage_1.dw_detalle.object.N_CPROYECTO[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CITEMDETP 		= tab_mnto.tabpage_1.dw_detalle.object.N_CITEMDETP[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CODFASEPR		= tab_mnto.tabpage_1.dw_detalle.object.N_CODFASEPR[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CODPROCPR		= tab_mnto.tabpage_1.dw_detalle.object.N_CODPROCPR[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ls_C_PCONTRATAC	= tab_mnto.tabpage_1.dw_detalle.object.C_PCONTRATAC[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_TIPOORIGEN		= tab_mnto.tabpage_1.dw_detalle.object.N_TIPOORIGEN[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CTIPODOCCO		= tab_mnto.tabpage_1.dw_detalle.object.N_CTIPODOCCO[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ls_C_NDOCCOMUN		= tab_mnto.tabpage_1.dw_detalle.object.C_NDOCCOMUN[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ls_C_ASUNTODOCO	= tab_mnto.tabpage_1.dw_detalle.object.C_ASUNTODOCO[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ld_D_FECGENDOC		= tab_mnto.tabpage_1.dw_detalle.object.D_FECGENDOC[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ld_D_FECRECDOC		= tab_mnto.tabpage_1.dw_detalle.object.D_FECRECDOC[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ld_D_FECAPRDOC		= tab_mnto.tabpage_1.dw_detalle.object.D_FECAPRDOC[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CTIPODOCCR		= tab_mnto.tabpage_1.dw_detalle.object.N_CTIPODOCCR[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ls_C_NDOCCOMUNR	= tab_mnto.tabpage_1.dw_detalle.object.C_NDOCCOMUNR[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_NDIASPLAZO		= tab_mnto.tabpage_1.dw_detalle.object.N_NDIASPLAZO[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ld_D_FFINATEDOC		= tab_mnto.tabpage_1.dw_detalle.object.D_FFINATEDOC[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_NDIASREAL		= tab_mnto.tabpage_1.dw_detalle.object.N_NDIASREAL[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ld_D_FFINATEREA		= tab_mnto.tabpage_1.dw_detalle.object.D_FFINATEREA[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ls_C_DOBS				= tab_mnto.tabpage_1.dw_detalle.object.C_DOBS[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CUNIDADORI		= tab_mnto.tabpage_1.dw_detalle.object.N_CUNIDADORI[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CUNIDADDES		= tab_mnto.tabpage_1.dw_detalle.object.N_CUNIDADDES[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_INDAPRDOC		= tab_mnto.tabpage_1.dw_detalle.object.N_INDAPRDOC[tab_mnto.tabpage_1.dw_detalle.getrow()]
		ll_N_CODESTADO		= tab_mnto.tabpage_1.dw_detalle.object.N_CODESTADO[tab_mnto.tabpage_1.dw_detalle.getrow()]
 
		li_pi_n_estado 		= tab_mnto.tabpage_1.dw_detalle.GetItemNumber(ll_fila,'n_estado')
		ls_pi_a_nomprg 	= 'W_MNTO_DCTRLDOCS' // Upper(parent.ClassName())
		ls_pi_a_usucre 		= gs_cod_usuario
		ls_pi_a_usumod	= gs_cod_usuario
		il_n_citemdetp  = ll_N_CITEMDETP
		IF MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'¿Desea grabar el registro?',Question!,YesNo!) = 1 THEN
			// Cambiar el Picture del Puntero
			SetPointer(HourGlass!)
			tab_mnto.tabpage_1.dw_detalle.SetRedraw(False)
			ll_codigo = ll_N_CITEMDETP
			IF is_adic_modif = 'A' THEN ll_codigo = 0

			//Validar Duplicidad de Registro
			//	JOC	li_return = wf_validar_duplicidad(ls_c_pcontratac,ll_codigo)
			//		If li_return >= 1 Then
			//			messagebox(dw_datos.title, 'Validar Duplicidad:~nCódigo de Proceso de Contratación ya registrado.',Exclamation!)
			//			dw_datos.setcolumn("c_pcontratac")
			//			dw_datos.setfocus()
			//			SetPointer(Arrow!)
			//			dw_datos.SetRedraw(True)
			//			Return
			//		End If

			IF is_adic_modif = 'A' THEN
				ls_spbd = "USP_INS_DCTRLDOCS"
				SQLCA.PKG_USP_INS_DCTRLDOCS(ls_pi_a_usucre,ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto,ll_n_codfasepr, ll_n_codprocpr, ls_c_pcontratac,ll_n_tipoorigen, ll_n_ctipodocco, ls_c_ndoccomun, ls_c_asuntodoco, ld_d_fecgendoc, ld_d_fecrecdoc, ld_d_fecaprdoc, ll_n_ctipodoccr, ls_c_ndoccomunr, ll_n_ndiasplazo, ld_d_ffinatedoc, ll_n_ndiasreal,  ld_d_ffinaterea, ls_c_dobs, ll_n_cunidadori, ll_n_cunidaddes, ll_n_indaprdoc,ll_n_codestado, il_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno)
				tab_mnto.tabpage_1.dw_detalle.retrieve(ll_n_cproyecto,il_n_citemdetp)
		    ELSE
				ls_spbd = "USP_UPD_DCTRLDOCS"
				//Validar Concurrencia
				//JOC			If wf_validar_concurrencia(ll_N_CITEMDETP)  = 0 Then 
				//				SetPointer(Arrow!)
				//				tab_mnto.tabpage_1.dw_detalle.SetRedraw(True)
				//				Return
				//			End If
				SQLCA.PKG_USP_UPD_DCTRLDOCS(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto,il_n_citemdetp ,ll_n_codfasepr,ll_n_codprocpr, ls_c_pcontratac,ll_n_tipoorigen, ll_n_ctipodocco, ls_c_ndoccomun, ls_c_asuntodoco, ld_d_fecgendoc, ld_d_fecrecdoc, ld_d_fecaprdoc, ll_n_ctipodoccr, ls_c_ndoccomunr, ll_n_ndiasplazo, ld_d_ffinatedoc, ll_n_ndiasreal,  ld_d_ffinaterea, ls_c_dobs, ll_n_cunidadori, ll_n_cunidaddes, ll_n_indaprdoc, ll_n_codestado, ls_po_valor_retorno, ls_po_msg_retorno)
				ll_po_N_CITEMDETP = il_n_citemdetp
				tab_mnto.tabpage_1.dw_detalle.retrieve(ll_n_cproyecto,ll_po_n_citemdetp)
			END IF

			li_sqlca = SQLCA.SQLCode

			IF li_sqlca = -1 THEN
				tab_mnto.tabpage_1.dw_detalle.TriggerEvent('dberror')
				ROLLBACK USING SQLCA;
				Return
			ELSEIF integer(ls_po_valor_retorno) < 0 THEN
				IF is_adic_modif = 'A' THEN
					ROLLBACK USING SQLCA;
					SetPointer(Arrow!)
					tab_mnto.tabpage_1.dw_detalle.SetRedraw(True)
					MessageBox(tab_mnto.tabpage_1.dw_detalle.title, "El código ya existe y/o Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
					tab_mnto.tabpage_1.dw_detalle.SetColumn('N_CITEMDETP')
				ELSE
					ROLLBACK USING SQLCA;
					SetPointer(Arrow!)
					tab_mnto.tabpage_1.dw_detalle.SetRedraw(True)
					MessageBox(tab_mnto.tabpage_1.dw_detalle.title, "Verificar Datos y/o Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
				END IF
				tab_mnto.tabpage_1.dw_detalle.SetFocus()
				Return
			END IF

			COMMIT USING SQLCA;
			SetPointer(Arrow!)
			tab_mnto.tabpage_1.dw_detalle.SetRedraw(True)
			tab_mnto.tabpage_1.dw_detalle.retrieve(w_mnto_dctrldocs.il_n_cproyecto,il_n_citemdetp)
			MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Se grabaron los datos correctamente.', Information!)

			//	Refresca la información en la ventana
			is_fila = mid(message.StringParm,3,6)
			IF IsValid(w_mnto_dctrldocs) = TRUE THEN 
				w_mnto_dctrldocs.tab_mnto.tp_mnto.dw_datos.Retrieve(w_mnto_dctrldocs.il_n_cproyecto, w_mnto_dctrldocs.il_n_codclasepr)
				IF is_adic_modif = 'M' THEN
					w_mnto_dctrldocs.tab_mnto.tabpage_1.dw_detalle.scrolltorow(long(is_fila))
					w_mnto_dctrldocs.tab_mnto.tabpage_1.dw_detalle.SetRow(long(is_Fila))
					w_mnto_dctrldocs.tab_mnto.tabpage_1.dw_detalle.SelectRow(0,false)
				ELSE
					w_mnto_dctrldocs.tab_mnto.tabpage_1.dw_detalle.scrolltorow(1)
					w_mnto_dctrldocs.tab_mnto.tabpage_1.dw_detalle.SetRow(1)
					w_mnto_dctrldocs.tab_mnto.tabpage_1.dw_detalle.SelectRow(0,false)
					w_mnto_dctrldocs.tab_mnto.tabpage_1.dw_detalle.SelectRow(1,true)
				 END IF
			END IF
			ii_return=1

			IF is_adic_modif = 'A' THEN
				tab_mnto.tabpage_2.enabled=False
				tab_mnto.tabpage_1.dw_detalle.Reset()
				ll_fila=tab_mnto.tabpage_1.dw_detalle.InsertRow(0)
				//ll_fila=tab_mnto.tabpage_1.dw_detalle.RowCount()
				tab_mnto.tabpage_1.dw_detalle.ScrollToRow(ll_fila)
				tab_mnto.tabpage_1.dw_detalle.SetFocus()
				tab_mnto.tabpage_1.dw_detalle.GetChild("n_codfasepr", idwc_faseproy)
				tab_mnto.tabpage_1.dw_detalle.GetChild("n_codprocpr", idwc_etapaproy)
				idwc_faseproy.settransobject(SQLCA)
				idwc_etapaproy.settransobject(SQLCA)
				idwc_faseproy.Retrieve(il_n_codclasepr)
				idwc_etapaproy.Retrieve(dw_filtro.object.n_codfasepr[1],il_n_codclasepr)				
				tab_mnto.tabpage_1.dw_detalle.object.n_cproyecto[ll_fila] = w_mnto_dctrldocs.il_n_cproyecto
				IF dw_filtro.object.n_codfasepr[1] > 0 THEN tab_mnto.tabpage_1.dw_detalle.object.n_codfasepr[ll_fila]  =  dw_filtro.object.n_codfasepr[1]
				IF dw_filtro.object.n_codprocpr[1] > 0 THEN tab_mnto.tabpage_1.dw_detalle.object.n_codprocpr[ll_fila]  =  dw_filtro.object.n_codprocpr[1]
				
				tab_mnto.tabpage_1.dw_detalle.SetItemStatus(1, 0, Primary!, notmodified!)
				Return
			END IF
		ELSE
			tab_mnto.tabpage_1.dw_detalle.SetFocus()
			Return
		END IF
	ELSE
		Messagebox(tab_mnto.tabpage_1.dw_detalle.title, 'No existe registros.',exclamation!)
		Return
	END IF
end event

type dw_detalle from datawindow within tabpage_1
event type long ue_tecla ( )
integer y = 8
integer width = 3173
integer height = 1616
integer taborder = 40
string title = "Control de Documentos Adjunos"
string dataobject = "dw_edt_dctrldocs"
boolean border = false
boolean livescroll = true
end type

event type long ue_tecla();/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento Procesar Enter - Procesar la ejecución de la tecla enter cuando ésta se ejecute 
de tal manera que se ejecute el dato editado se acepte asegurando que se ejecute el evento modified.
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
send (Handle (This) , 256, 9, Long (0,0))
RETURN 1
end event

event itemchanged;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento itemchanged - Procesar la ejecución del evento d edición de cualquier campo del dw
Fecha		    : 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jortegac		08-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
String ls_nulo
Long ll_null,ll_dato


tab_mnto.tabpage_1.dw_detalle.AcceptText()

Setnull(ll_null)
tab_mnto.tabpage_1.dw_detalle.GetChild("n_codfasepr", idwc_faseproy)
tab_mnto.tabpage_1.dw_detalle.GetChild("n_codprocpr", idwc_etapaproy)
idwc_faseproy.settransobject(SQLCA)
idwc_etapaproy.settransobject(SQLCA)


this.SetReDraw ( false )
CHOOSE CASE dwo.name
	
	CASE 'n_codfasepr'		
		idwc_etapaproy.Retrieve(this.object.n_codfasepr[1],il_n_codclasepr)
		this.object.n_codprocpr[1] = ll_null
	CASE 'n_codprocpr'

//	CASE 'n_tipoorigen'	
//		IF tab_mnto.tabpage_1.dw_detalle.object.n_tipoorigen[row] = 2 then
//			ib_flag = true
//		ELSE
//			ib_flag = false
//		END IF		
//	
//	CASE 'n_codestado'		
//		IF tab_mnto.tabpage_1.dw_detalle.object.n_codestado[row] = 1 then
//			ib_flag_recepcionado = true
//		ELSE
//			ib_flag_recepcionado = false
//		END IF		
//		
//		IF tab_mnto.tabpage_1.dw_detalle.object.n_codestado[row] = 2 then
//			ib_flag_atendido= true
//		ELSE
//			ib_flag_atendido = false
//		END IF	
//		
//		IF tab_mnto.tabpage_1.dw_detalle.object.n_codestado[row] = 3 then
//			ib_flag_aprobado= true
//		ELSE
//			ib_flag_aprobado = false
//		END IF
		
	CASE 'n_ctipodocco'
		ll_dato = long(data)
		SELECT NVL(N_NDATOSSEG,0)
		INTO :ll_reqsegtramite 
		FROM GPO_TIPODOCCOMUN 
		WHERE N_CTIPODOCCO = :ll_dato 
		USING SQLCA;
		IF ISNULL(ll_reqsegtramite) THEN ll_reqsegtramite = 0
		
		IF ll_reqsegtramite = 0 THEN
			
			wf_visible(False)
			
			
			f_protegecol(This,"n_tipoorigen","S","S")
			//f_protegecol(This,"d_fecgendoc","S","S")
			f_protegecol(This,"c_ndoccomun","S","S")
			f_protegecol(This,"n_cunidadori","S","S")
			f_protegecol(This,"n_cunidaddes","S","S")
			f_protegecol(This,"n_ctipodoccr","S","S")
			f_protegecol(This,"c_ndoccomunr","S","S")
			f_protegecol(This,"d_fecrecdoc","S","S")
			f_protegecol(This,"n_ndiasplazo","S","S")
			f_protegecol(This,"d_ffinatedoc","S","S")
			f_protegecol(This,"c_pcontratac","S","S")
			f_protegecol(This,"n_ndiasreal","S","S")
			f_protegecol(This,"d_ffinaterea","S","S")
			f_protegecol(This,"d_fecaprdoc","S","S")	
			f_protegecol(This,"n_indaprdoc","S","S")	
			
			
			
		ELSE
			
			dw_detalle.setitem(1,"n_tipoorigen","")
			//dw_detalle.setitem(1,"d_fecgendoc","")
			dw_detalle.setitem(1,"c_ndoccomun","")
			dw_detalle.setitem(1,"n_cunidadori","")
			dw_detalle.setitem(1,"n_cunidaddes","")
			dw_detalle.setitem(1,"n_ctipodoccr","")
			dw_detalle.setitem(1,"c_ndoccomunr","")
			dw_detalle.setitem(1,"d_fecrecdoc","")
			dw_detalle.setitem(1,"n_ndiasplazo","")
			dw_detalle.setitem(1,"d_ffinatedoc","")
			dw_detalle.setitem(1,"c_pcontratac","")
			dw_detalle.setitem(1,"n_ndiasreal","")
			dw_detalle.setitem(1,"d_ffinaterea","")
			dw_detalle.setitem(1,"d_fecaprdoc","")
			dw_detalle.setitem(1,"n_indaprdoc","")
			
			
			wf_visible(True)
			
			f_protegecol(This,"n_tipoorigen","N","S")
			//f_protegecol(This,"d_fecgendoc","N","S")
			f_protegecol(This,"c_ndoccomun","N","S")
			f_protegecol(This,"n_cunidadori","N","S")
			f_protegecol(This,"n_cunidaddes","N","S")
			f_protegecol(This,"n_ctipodoccr","N","S")
			f_protegecol(This,"c_ndoccomunr","N","S")
			f_protegecol(This,"d_fecrecdoc","N","S")
			f_protegecol(This,"n_ndiasplazo","N","S")
			f_protegecol(This,"d_ffinatedoc","N","S")
			f_protegecol(This,"c_pcontratac","N","S")
			f_protegecol(This,"n_ndiasreal","N","S")
			f_protegecol(This,"d_ffinaterea","N","S")
			f_protegecol(This,"d_fecaprdoc","N","S")	
			f_protegecol(This,"n_indaprdoc","N","S")				
		END IF		
		
END CHOOSE
 
this.SetReDraw ( true )
end event

event editchanged;Long ll_n_ndiasplazo,ll_dato

Date ld_fecha,ld_fecha_fin

tab_mnto.tabpage_1.dw_detalle.AcceptText()

CHOOSE CASE dwo.name

CASE 'n_ndiasplazo'
	
	ld_fecha_fin=RelativeDate (date(tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]),tab_mnto.tabpage_1.dw_detalle.object.n_ndiasplazo[1])
	tab_mnto.tabpage_1.dw_detalle.object.d_ffinatedoc[1]= ld_fecha_fin

	ll_n_ndiasplazo =DaysAfter(date(tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]),ld_fecha_fin)
	tab_mnto.tabpage_1.dw_detalle.object.n_ndiasplazo[1]= abs(ll_n_ndiasplazo)

CASE 'd_fecrecdoc'

	ld_fecha_fin=RelativeDate (date(tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]),tab_mnto.tabpage_1.dw_detalle.object.n_ndiasplazo[1])
	tab_mnto.tabpage_1.dw_detalle.object.d_ffinatedoc[1]= ld_fecha_fin

	ll_n_ndiasplazo =DaysAfter(date(tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]),ld_fecha_fin)
	tab_mnto.tabpage_1.dw_detalle.object.n_ndiasplazo[1]= ll_n_ndiasplazo
	
CASE 'd_ffinatedoc'

	ll_n_ndiasplazo =abs(DaysAfter(date(tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]),date(tab_mnto.tabpage_1.dw_detalle.object.d_ffinatedoc[1])))
	tab_mnto.tabpage_1.dw_detalle.object.n_ndiasplazo[1]= ll_n_ndiasplazo

Case 'n_ndiasreal'
		object.n_ndiasreal[row] = abs(dec(data))

END CHOOSE
 
end event

event itemfocuschanged;//long ll_dato
//String ls_dato
//Datetime ldt_fecha
////RECEPCIONADO
//IF ib_flag_recepcionado = true then
//	ldt_fecha = tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]
//
//	IF Isnull(ldt_fecha) THEN
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha de Recepción.', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('d_fecrecdoc')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF	
//	
//END IF	
//
////ATENDIDO
//IF ib_flag_atendido = true then
//	
//	ldt_fecha = tab_mnto.tabpage_1.dw_detalle.object.d_fecrecdoc[1]
//
//	IF Isnull(ldt_fecha) THEN
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha de Recepción.', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('d_fecrecdoc')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF	
//
//	ll_dato = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_ndiasplazo')
//
//	If IsNull( ll_dato) Then
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Plazo de Atención.', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_ndiasplazo')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF
//
//
//	ldt_fecha = tab_mnto.tabpage_1.dw_detalle.object.d_ffinatedoc[1]
//
//	IF Isnull(ldt_fecha) THEN
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha fin de Atención.', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('d_ffinatedoc')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF	
//
//	ll_dato = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_ndiasreal')
//
//	If IsNull( ll_dato) Then
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar No. Dias Reales..', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_ndiasreal')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF
//
//
//	ldt_fecha = tab_mnto.tabpage_1.dw_detalle.object.d_ffinaterea[1]
//
//	IF Isnull(ldt_fecha) THEN
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha fin Real Atención.', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('d_ffinaterea')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF
//
//
//END IF
//
////APROBADO
//
//IF ib_flag_aprobado = true then
//	
//	ll_dato = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_indaprdoc')
//
//	If IsNull( ll_dato) Then
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe Seleccionar Aprobado Doc..', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('n_indaprdoc')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF
//
//	ldt_fecha = tab_mnto.tabpage_1.dw_detalle.object.d_fecaprdoc[1]
//
//	IF Isnull(ldt_fecha) THEN
//		MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar la fecha de Aprobación.', Exclamation!)
//		tab_mnto.tabpage_1.dw_detalle.SetColumn('d_fecaprdoc')
//		tab_mnto.tabpage_1.dw_detalle.SetFocus()
//		Return 0
//	END IF
//	
//END IF
//
//IF	ib_flag = true then
//	ll_dato = tab_mnto.tabpage_1.dw_detalle.getitemnumber( 1, 'n_ctipodoccr')
//	IF IsNull(ll_dato) Then
//        	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar el Tipo de Documento Referencia.', Exclamation!)
//			tab_mnto.tabpage_1.dw_detalle.SetColumn('n_ctipodoccr')
//			tab_mnto.tabpage_1.dw_detalle.SetFocus()
//			Return 0
//	END IF
//		
//	ls_dato = trim(tab_mnto.tabpage_1.dw_detalle.GetItemString( 1, 'c_ndoccomunr'))
//	IF Len(trim(ls_dato)) =0 OR IsNull(ls_dato) THEN
//	   	MessageBox(tab_mnto.tabpage_1.dw_detalle.title,'Debe ingresar Num. Documento Referencia.', Exclamation!)
//	   	tab_mnto.tabpage_1.dw_detalle.SetColumn('c_ndoccomunr')
//	   	tab_mnto.tabpage_1.dw_detalle.SetFocus()
//	   	Return 0
//	 END IF
//END IF
//
//
end event

event itemerror;IF dwo.ColType  = 'datetime' THEN
	IF Date(data)<Date('01/01/2010') THEN
		MessageBox(This.Title,'Dato incorrecto.')
		RETURN 1
	ELSE
		RETURN 2
	END IF	
END IF	

end event

type tabpage_2 from userobject within tab_mnto
integer x = 18
integer y = 112
integer width = 4923
integer height = 1732
long backcolor = 15780518
string text = "Documentos Adjuntos"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
cb_previo cb_previo
cb_adjuntar cb_adjuntar
pb_2 pb_2
pb_1 pb_1
dw_adjunto dw_adjunto
end type

on tabpage_2.create
this.cb_previo=create cb_previo
this.cb_adjuntar=create cb_adjuntar
this.pb_2=create pb_2
this.pb_1=create pb_1
this.dw_adjunto=create dw_adjunto
this.Control[]={this.cb_previo,&
this.cb_adjuntar,&
this.pb_2,&
this.pb_1,&
this.dw_adjunto}
end on

on tabpage_2.destroy
destroy(this.cb_previo)
destroy(this.cb_adjuntar)
destroy(this.pb_2)
destroy(this.pb_1)
destroy(this.dw_adjunto)
end on

type cb_previo from commandbutton within tabpage_2
integer x = 3186
integer y = 128
integer width = 343
integer height = 100
integer taborder = 20
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Previo"
end type

event clicked;wf_archivo_preview()
end event

type cb_adjuntar from commandbutton within tabpage_2
integer x = 3186
integer y = 24
integer width = 343
integer height = 100
integer taborder = 40
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "Adjuntar"
end type

event clicked;wf_archivo_cargar()
end event

type pb_2 from picturebutton within tabpage_2
boolean visible = false
integer x = 1669
integer y = 1408
integer width = 411
integer height = 128
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string picturename = ".\imagenes\cancelar.jpg"
alignment htextalign = left!
end type

event clicked;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Funcion para validar cambios al salir sin grabar
Fecha		    : 10-11-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jortegac		11-11-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

integer li_rpta, li_fila

dwitemstatus ldws_status

ldws_status = tab_mnto.tabpage_2.dw_adjunto.getitemstatus(1 , 0, primary! )

for li_fila =1 to tab_mnto.tabpage_2.dw_adjunto.rowcount()
	ldws_status = tab_mnto.tabpage_2.dw_adjunto.getitemstatus(li_fila, 0, primary! )
	If ldws_status = newmodified! or ( ldws_status = new! and ii_insert =0 ) then
		li_rpta = Messagebox(tab_mnto.tabpage_2.dw_adjunto.Title,'Esta ingresando un nuevo registro.~n¿Desea cancelar la generación del registro?', Question!, YesNo!, 1)
		If li_rpta = 2 then
			Return 2
		ElseIf li_rpta = 1 then
			tab_mnto.tabpage_2.dw_adjunto.reset()
			tab_mnto.tabpage_2.dw_adjunto.retrieve(il_n_cproyecto, il_n_citemdetp)
			exit
		End If
	ElseIf ldws_status = datamodified! Then
		li_rpta = Messagebox(tab_mnto.tabpage_2.dw_adjunto.Title,'El registro ha sido modificado.~n¿Desea salir del modo edición?', Question!, YesNo!, 1)
		If li_rpta = 2 then
			Return 2
		ElseIf li_rpta = 1 then
			tab_mnto.tabpage_2.dw_adjunto.reset()
			tab_mnto.tabpage_2.dw_adjunto.retrieve(il_n_cproyecto, il_n_citemdetp)
			exit
		End If
	End If
Next

wf_control_edicion('TABSINI')

return 0
end event

type pb_1 from picturebutton within tabpage_2
integer x = 1225
integer y = 1408
integer width = 411
integer height = 128
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string picturename = ".\imagenes\grabar.jpg"
string disabledname = ".\imagenes\grabar_disable.jpg"
alignment htextalign = left!
end type

event clicked;/*
Autor		    					: Jose Ortega C.
Descripción / Objetivo 	: Evento Grabar - Grabar en base de datos los datos registrados de clase de proyecto
Fecha		   					: 08-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jortegac		08-11-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String 	ls_spbd, ls_pi_a_usucre, ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_msg_retorno, ls_po_valor_retorno, ls_c_dffileadj,ls_c_desfileadj
Long 		ll_fila, ll_numrowsc, ll_codigo, ll_null, ll_n_cproyecto,   ll_n_citemdetp, ll_n_numdocadj,ll_n_taccionadj,ll_n_tipofile, ll_n_fileexiste,ll_po_n_numdocadj,ll_file
Integer	li_pi_n_estado, li_return
blob  	     lb_b_dfilebd, lblb_temp 

Setnull(ll_null)

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)

tab_mnto.tabpage_2.dw_adjunto.AcceptText()

IF tab_mnto.tabpage_2.dw_adjunto.Rowcount() > 0 THEN
	//Para guardar debe haber modificado el registro
	ll_numrowsc = tab_mnto.tabpage_2.dw_adjunto.ModifiedCount()

	IF is_adic_modif <> 'A' THEN
		IF ll_numrowsc <= 0 OR ISNULL(ll_numrowsc) THEN
			MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Usuario no realizó ninguna modificación al registro.', Exclamation!)
			tab_mnto.tabpage_2.dw_adjunto.SetColumn('n_numdocadj')
			tab_mnto.tabpage_2.dw_adjunto.SetFocus()
			Return
		END IF
	END IF

	IF MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'¿Desea grabar el registro?',Question!,YesNo!) = 1 THEN 	
		SetPointer(HourGlass!)
		tab_mnto.tabpage_2.dw_adjunto.SetRedraw(False)

		FOR ll_fila = 1 TO tab_mnto.tabpage_2.dw_adjunto.rowcount()	
			IF wf_validar_campos_detadj(ll_fila) <> 1 THEN
				//ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
				RETURN // Validar campos obligatorios
			END IF

			//ll_fila  		     = tab_mnto.tabpage_2.dw_adjunto.getrow()
			ll_n_cproyecto 	 = tab_mnto.tabpage_1.dw_detalle.object.n_cproyecto[1]
			ll_n_citemdetp 	 = tab_mnto.tabpage_1.dw_detalle.object.n_citemdetp[1]
			ll_n_numdocadj = tab_mnto.tabpage_2.dw_adjunto.getitemnumber(ll_fila,'n_numdocadj')
			ls_c_desfileadj	 = tab_mnto.tabpage_2.dw_adjunto.getitemstring(ll_fila,'c_desfileadj')
			ll_n_taccionadj	 = tab_mnto.tabpage_2.dw_adjunto.getitemnumber(ll_fila,'n_taccionadj')
			ls_c_dffileadj	 = tab_mnto.tabpage_2.dw_adjunto.getitemstring(ll_fila,'c_dffileadj')

			/*
			ll_file = fileopen(ls_c_dffileadj, streammode!)
			IF ll_file <> -1 THEN
				do while fileread( ll_file, lblb_temp) > 0
					lb_b_dfilebd += lblb_temp
				loop
				fileclose(ll_file)
			END IF
			*/

			ll_n_tipofile=tab_mnto.tabpage_2.dw_adjunto.getitemnumber(ll_fila,'n_tipofile')                                                                                                                                                                                             
			ll_n_fileexiste=tab_mnto.tabpage_2.dw_adjunto.getitemnumber(ll_fila,'n_fileexiste')                                                                                                                                                                                        

			li_pi_n_estado 		= tab_mnto.tabpage_2.dw_adjunto.getitemnumber(ll_fila,'n_estado')                                                                                                                                                                                          
			ls_pi_a_nomprg 	= 'W_MNTO_DCTRLDOCS' //upper(parent.classname())                                                                                                                                                                                                                                  
			ls_pi_a_usucre 		= gs_cod_usuario
			ls_pi_a_usumod	= gs_cod_usuario

			ll_codigo 			= ll_n_numdocadj
			IF is_adic_modif 	= 'A' THEN ll_codigo = 0

			//Validar Duplicidad de Registro
			li_return = wf_validar_duplicidad(ls_c_desfileadj,ll_codigo)
			IF li_return >= 1 THEN
				messagebox(tab_mnto.tabpage_2.dw_adjunto.Title, 'Validar Duplicidad:~nDocumento adjunto ya registrado.',Exclamation!)
				tab_mnto.tabpage_2.dw_adjunto.setcolumn("c_desfileadj")
				tab_mnto.tabpage_2.dw_adjunto.setfocus()
				SetPointer(Arrow!)
				tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
				RETURN
			END IF
	
			IF is_adic_modif = 'A' THEN
				ls_spbd = "USP_INS_DCTRLDOCS_ADJ"
				SQLCA.PKG_USP_INS_DCTRLDOCS_ADJ(ls_pi_a_usucre,ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_n_citemdetp, ls_c_desfileadj, ll_n_taccionadj, ls_c_dffileadj, lb_b_dfilebd, ll_n_tipofile, ll_n_fileexiste, ll_po_n_numdocadj, ls_po_valor_retorno, ls_po_msg_retorno)		
				ll_n_numdocadj=ll_po_n_numdocadj
			ELSE
				ls_spbd = "USP_UPD_DCTRLDOCS_ADJ"
				SQLCA.PKG_USP_UPD_DCTRLDOCS_ADJ(ls_pi_a_usucre,ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_n_citemdetp,	ll_n_numdocadj,	ls_c_desfileadj, ll_n_taccionadj, ls_c_dffileadj, lb_b_dfilebd, ll_n_tipofile, ll_n_fileexiste, ls_po_valor_retorno, ls_po_msg_retorno)									
			END IF
	
			IF trim(ls_po_valor_retorno) = "" THEN ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
			IF trim(ls_po_msg_retorno) = "" THEN ls_po_msg_retorno 	=	SQLCA.sqlerrtext
	
			IF SQLCA.SQLCode <> 0 OR integer(ls_po_valor_retorno) < 0 THEN 
				IF is_adic_modif = 'A' THEN
					ROLLBACK USING SQLCA;
					SetPointer(Arrow!)
					tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
					MessageBox(tab_mnto.tabpage_2.dw_adjunto.title, "El código ya existe y/o Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
					tab_mnto.tabpage_2.dw_adjunto.SetColumn('c_desfileadj')
				ELSE
					ROLLBACK USING SQLCA;
					SetPointer(Arrow!)
					tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
					MessageBox(tab_mnto.tabpage_2.dw_adjunto.title, "Verificar Datos y/o Error en el Procedure " + ls_spbd + ".~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
				END IF
				tab_mnto.tabpage_2.dw_adjunto.SetFocus()
				RETURN
			END IF
		NEXT
		COMMIT USING SQLCA;
		SetPointer(Arrow!)
		tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
		tab_mnto.tabpage_2.dw_adjunto.retrieve(ll_n_cproyecto,ll_n_citemdetp)
		//@JAGT 06/02/2017
		FOR ll_fila=1 TO tab_mnto.tabpage_2.dw_adjunto.rowcount()
			IF tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = 0 THEN tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = ll_null
			tab_mnto.tabpage_2.dw_adjunto.SetItemStatus(ll_fila, 0, Primary!, notmodified!)
		NEXT
		MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Se grabaron los datos correctamente.', Information!)

		ii_return=1

	    IF is_adic_modif = 'A' THEN
			tab_mnto.tabpage_2.dw_adjunto.Reset()
			ll_fila = tab_mnto.tabpage_2.dw_adjunto.InsertRow(0)
			//ll_fila = tab_mnto.tabpage_2.dw_adjunto.RowCount()
			tab_mnto.tabpage_2.dw_adjunto.SetFocus()
			RETURN
		END IF
	ELSE
		tab_mnto.tabpage_2.dw_adjunto.SetFocus()
		RETURN
	END IF
ELSE
	Messagebox(tab_mnto.tabpage_2.dw_adjunto.title, 'No existe registros.',exclamation!)
	RETURN
END IF

tab_mnto.tp_mnto.Enabled = True
end event

type dw_adjunto from datawindow within tabpage_2
event type long ue_adicionar ( )
event type long ue_anular ( )
event type long ue_borrar ( )
integer x = 32
integer y = 28
integer width = 3145
integer height = 1364
integer taborder = 30
boolean bringtotop = true
string title = "Control de Documentos Adjunos"
string dataobject = "dw_edt_dctrldocsdet"
boolean hscrollbar = true
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event type long ue_adicionar();Long  ll_row, ll_fila, ll_n_cproyecto, ll_n_citemdetp, ll_n_taccionadj, ll_n_tipofile, ll_n_fileexiste, ll_po_n_numdocadj, ll_null
String ls_c_desfileadj, ls_c_dffileadj, ls_pi_a_nomprg, ls_pi_a_usucre, ls_po_valor_retorno, ls_po_msg_retorno
Integer li_pi_n_estado
blob lb_b_dfilebd

ls_po_valor_retorno = space(5)
ls_po_msg_retorno  = space(250)
Setnull(ll_null)

is_adic_modif='A'
ii_insert = 1

dwitemstatus ldws_status

this.accepttext( )

//IF tab_mnto.tabpage_1.dw_detalle.rowCount() = 0 THEN
//	MessageBox('Aviso', 'No puede añadir adjunto sin registrar detalle.', exclamation!)
//	RETURN 0
//END IF

//FOR ll_fila=1 TO tab_mnto.tabpage_2.dw_adjunto.rowcount()
//	ldws_status = tab_mnto.tabpage_2.dw_adjunto.getitemstatus(ll_fila, 0, primary! )
//	IF ldws_status = datamodified! THEN
//		MessageBox(this.title,'Debe grabar el cambio antes de agregar otro registro.', exclamation!)
//		Return 0
//	END IF
//NEXT

ll_fila  		     = this.InsertRow(0)
ll_n_cproyecto 	 = tab_mnto.tabpage_1.dw_detalle.object.n_cproyecto[1]
ll_n_citemdetp 	 = tab_mnto.tabpage_1.dw_detalle.object.n_citemdetp[1]
ls_c_desfileadj	 = this.getitemstring(ll_fila,'c_desfileadj')
ll_n_taccionadj	 = this.getitemnumber(ll_fila,'n_taccionadj')
ls_c_dffileadj	 = this.getitemstring(ll_fila,'c_dffileadj')
ll_n_tipofile       = this.getitemnumber(ll_fila,'n_tipofile')
ll_n_fileexiste    = this.getitemnumber(ll_fila,'n_fileexiste')
li_pi_n_estado 	  = this.getitemnumber(ll_fila,'n_estado')
ls_pi_a_nomprg  = 'W_MNTO_DCTRLDOCS' //upper(parent.classname())
ls_pi_a_usucre 	  = gs_cod_usuario

SQLCA.PKG_USP_INS_DCTRLDOCS_ADJ(ls_pi_a_usucre,ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_n_citemdetp, ls_c_desfileadj, ll_n_taccionadj, ls_c_dffileadj, lb_b_dfilebd, ll_n_tipofile, ll_n_fileexiste, ll_po_n_numdocadj, ls_po_valor_retorno, ls_po_msg_retorno)

if trim(ls_po_valor_retorno)	= "" then ls_po_valor_retorno 	=	string(SQLCA.sqlcode)
if trim(ls_po_msg_retorno) 	= "" then	ls_po_msg_retorno 	=	SQLCA.sqlerrtext

IF SQLCA.SQLCode <> 0 or integer(ls_po_valor_retorno) < 0 THEN
	IF is_adic_modif = 'A' THEN
		ROLLBACK USING SQLCA;
		SetPointer(Arrow!)
		this.SetRedraw(True)
		MessageBox(this.title, "El código ya existe y/o Error en el Procedure USP_INS_DCTRLDOCS_ADJ.~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
		this.SetColumn('c_destipobra')
	ELSE
		ROLLBACK USING SQLCA;
		SetPointer(Arrow!)
		this.SetRedraw(True)
		MessageBox(this.title, "Verificar Datos y/o Error en el Procedure USP_INS_DCTRLDOCS_ADJ.~r" + ls_po_valor_retorno + ": " + ls_po_msg_retorno, Stopsign!)
	END IF
	this.SetFocus()
	RETURN 0
ELSE
	COMMIT USING SQLCA;
	this.retrieve(ll_n_cproyecto,ll_n_citemdetp)
	//@JAGT 06/02/2017
	FOR ll_fila=1 TO tab_mnto.tabpage_2.dw_adjunto.rowcount()
		IF tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = 0 THEN tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = ll_null
		tab_mnto.tabpage_2.dw_adjunto.SetItemStatus(ll_fila, 0, Primary!, notmodified!)
	NEXT
	tab_mnto.tabpage_2.cb_adjuntar.visible = TRUE
	//tab_mnto.tabpage_2.cb_previo.visible = TRUE
	RETURN 1
END IF
end event

event type long ue_anular();/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Anular - Accion para anular el Detalle Estructura de Costos
Fecha		    : 22-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		22-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila, ll_po_n_count,ll_N_NUMDOCADJ,ll_N_CPROYECTO,ll_N_CITEMDETP
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno

dwitemstatus ldws_status

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)
    	
			
IF tab_mnto.tabpage_2.dw_adjunto.RowCount() > 0 THEN

	// Cambiar el Picture del Puntero
	SetPointer(HourGlass!)
	tab_mnto.tabpage_2.dw_adjunto.SetRedraw(False)

	ll_fila                   = tab_mnto.tabpage_2.dw_adjunto.GetRow()
	ll_N_CPROYECTO 	= tab_mnto.tabpage_1.dw_detalle.object.N_CPROYECTO[tab_mnto.tabpage_1.dw_detalle.getrow()]                                                                                                                                                                   
	ll_N_CITEMDETP 	= tab_mnto.tabpage_1.dw_detalle.object.N_CITEMDETP[tab_mnto.tabpage_1.dw_detalle.getrow()]                                                                                                                                                                   	
	ll_N_NUMDOCADJ	=tab_mnto.tabpage_2.dw_adjunto.GetItemNumber(ll_fila,'n_numdocadj')	                                                                                                                                                                                         
					
	li_pi_n_estado      = tab_mnto.tabpage_2.dw_adjunto.GetItemNumber(ll_fila,'n_estado')
	ls_pi_a_nomprg    = Upper(parent.classname( ))
	ls_pi_a_usumod    = gs_cod_usuario	
	ldws_status          = tab_mnto.tabpage_2.dw_adjunto.GetItemStatus (ll_fila, 0, primary! )

	IF li_pi_n_estado = 0 then
		MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Registro figura con estado "INACTIVO".', Exclamation!)
		tab_mnto.tabpage_2.dw_adjunto.SetFocus()
		SetPointer(Arrow!)
		tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
		Return 1
	END IF

	IF ldws_status = new! AND tab_mnto.tabpage_2.dw_adjunto.rowcount( ) > 1 AND isnull(ll_N_NUMDOCADJ) THEN
		tab_mnto.tabpage_2.dw_adjunto.DeleteRow(ll_fila)
		SetPointer(Arrow!)
		tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
         messagebox('deleterow','deleterow')
		Return 1
	ELSEIF ldws_status = newmodified! and this.rowcount( ) >1 THEN
		this.DeleteRow(ll_fila)
		SetPointer(Arrow!)
		tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
		 messagebox('newmodified','newmodified')
		Return 1
	ELSEIF ldws_status = newmodified! or ldws_status = notmodified! THEN

		IF MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'¿Ud. desea inactivar el registro?',Question!,YesNo!) = 1 THEN

			li_pi_n_estado = 0
			ls_po_valor_retorno = Space(5)
			ls_po_msg_retorno  = Space(250)
			SQLCA.PKG_USP_DEL_DCTRLDOCS_ADJ(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado,  ll_n_cproyecto,  ll_n_citemdetp, ll_n_numdocadj, ls_po_valor_retorno, ls_po_msg_retorno)
			li_sqlca = sqlca.sqlcode

			IF li_sqlca = -1 THEN
				tab_mnto.tabpage_2.dw_adjunto.TriggerEvent('dberror')
				ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
				Return 1
			ELSEIF integer(ls_po_valor_retorno) < 0 THEN
				ROLLBACK USING SQLCA;
				 MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Registro no se puede inactivar por error en el proceso~rUSP_DEL_PESTRCOSTOSD '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
				tab_mnto.tabpage_2.dw_adjunto.SetFocus()
				SetPointer(Arrow!)
				tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
				Return 1
			END IF

			COMMIT USING SQLCA;
			SetPointer(Arrow!)
			tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
			tab_mnto.tabpage_2.dw_adjunto.retrieve(ll_N_CPROYECTO,ll_N_CITEMDETP)
			This.TriggerEvent('ue_recuperar')
			MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Se inactivo el registro correctamente.', Information!)
		ELSE
			SetPointer(Arrow!)
			tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
		END IF
	END IF
END IF
end event

event type long ue_borrar();/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento borrar - Accion para borrar el Detalle Estructura de Costos
Fecha		    : 22-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		22-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Long ll_fila,   ll_po_n_count, ll_N_NUMDOCADJ,ll_N_CPROYECTO,ll_N_CITEMDETP, ll_null
Integer li_sqlca, li_pi_n_estado
string ls_pi_a_usumod, ls_pi_a_nomprg, ls_po_valor_retorno, ls_po_msg_retorno, ls_c_dffileadj
string ls_rutaadj

dwitemstatus ldws_status

ls_po_valor_retorno = Space(5)
ls_po_msg_retorno  = Space(250)
Setnull(ll_null)

IF tab_mnto.tabpage_2.dw_adjunto.RowCount() > 0 THEN

	// Cambiar el Picture del Puntero
	SetPointer(HourGlass!)
	tab_mnto.tabpage_2.dw_adjunto.SetRedraw(False)

	ll_fila                   = tab_mnto.tabpage_2.dw_adjunto.GetRow()
	ll_N_CPROYECTO 	= tab_mnto.tabpage_1.dw_detalle.object.N_CPROYECTO[tab_mnto.tabpage_1.dw_detalle.getrow()]                                                                                                                                                                   
	ll_N_CITEMDETP 	= tab_mnto.tabpage_1.dw_detalle.object.N_CITEMDETP[tab_mnto.tabpage_1.dw_detalle.getrow()]                                                                                                                                                                   
	ll_N_NUMDOCADJ	=tab_mnto.tabpage_2.dw_adjunto.GetItemNumber(ll_fila,'n_numdocadj')	                                                                                                                                                                                         
	ls_c_dffileadj	 = tab_mnto.tabpage_2.dw_adjunto.getitemstring(ll_fila,'c_dffileadj')					
	li_pi_n_estado      = tab_mnto.tabpage_2.dw_adjunto.GetItemNumber(ll_fila,'n_estado')
	ls_pi_a_nomprg    = Upper(parent.classname( ))
	ls_pi_a_usumod    = gs_cod_usuario	
	ldws_status          = tab_mnto.tabpage_2.dw_adjunto.GetItemStatus (ll_fila, 0, primary! )

	ls_rutaadj = f_parametro(6)
	ls_c_dffileadj = ls_rutaadj + ls_c_dffileadj


IF ldws_status = newmodified! OR ldws_status = notmodified! THEN

		IF MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'¿Ud. desea borrar el registro?',Question!,YesNo!) = 1 THEN

			li_pi_n_estado = 2
			ls_po_valor_retorno = Space(5)
			ls_po_msg_retorno  = Space(250)
			
			IF FileExists(ls_c_dffileadj) THEN
				FileDelete(ls_c_dffileadj)
			END IF
	
			SQLCA.PKG_USP_DEL_DCTRLDOCS_ADJ(ls_pi_a_usumod, ls_pi_a_nomprg, li_pi_n_estado,  ll_n_cproyecto,  ll_n_citemdetp, ll_n_numdocadj, ls_po_valor_retorno, ls_po_msg_retorno)
			li_sqlca = sqlca.sqlcode

			IF li_sqlca = -1 THEN
				tab_mnto.tabpage_2.dw_adjunto.TriggerEvent('dberror')
				ROLLBACK USING SQLCA;
				SetPointer(Arrow!)
				tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
				Return 1
			ELSEIF integer(ls_po_valor_retorno) < 0 THEN
				ROLLBACK USING SQLCA;
				MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Registro no se puede borrar por error en el proceso~rUSP_DEL_PESTRCOSTOSD '  + trim(ls_po_valor_retorno) + " : " + trim(ls_po_msg_retorno), Stopsign!)
				tab_mnto.tabpage_2.dw_adjunto.SetFocus()
				SetPointer(Arrow!)
				tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
				Return 1
			END IF

			COMMIT USING SQLCA;
			SetPointer(Arrow!)
			tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
			This.TriggerEvent('ue_recuperar')
			tab_mnto.tabpage_2.dw_adjunto.retrieve(ll_N_CPROYECTO,ll_N_CITEMDETP)

			//@JAGT 06/02/2017
			FOR ll_fila=1 TO tab_mnto.tabpage_2.dw_adjunto.rowcount()
				IF tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = 0 THEN tab_mnto.tabpage_2.dw_adjunto.object.n_tipofile[ll_fila] = ll_null
				tab_mnto.tabpage_2.dw_adjunto.SetItemStatus(ll_fila, 0, Primary!, notmodified!)
			NEXT
	
			IF tab_mnto.tabpage_2.dw_adjunto.RowCount() = 0 THEN
				// tab_mnto.tabpage_2.dw_adjuntodet.rESET()
			END IF
			
			MessageBox(tab_mnto.tabpage_2.dw_adjunto.title,'Se borró el registro correctamente.', Information!)

		ELSE
			SetPointer(Arrow!)
			tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
		END IF
	END IF
ELSE
//	tab_mnto.tabpage_2.dw_adjuntodet.rESET()
	SetPointer(Arrow!)
	tab_mnto.tabpage_2.dw_adjunto.SetRedraw(True)
END IF
RETURN 1
end event

event rowfocuschanged;dwItemStatus lis_status

IF currentRow=0 OR isNull(currentRow) THEN RETURN

lis_status = this.getItemStatus(currentRow, 0, Primary!) 
IF ( lis_status = New!) OR (lis_status = NewModified!) THEN RETURN
This.selectRow(0, FALSE)
This.selectRow(currentRow, TRUE)

is_adic_modif = 'M'
end event

event buttonclicked;/*
Autor		    : Jose Ortega C.
Descripción / Objetivo : Evento Buttonclicking - Acciones para el Detalle de Estructura de Costos
Fecha		    : 22-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		22-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

//Adicionar Detalle
if dwo.name='b_adicionar' then tab_mnto.tabpage_2.dw_adjunto.Triggerevent("ue_adicionar")

//Anular Detalle
if dwo.name='b_anular' then tab_mnto.tabpage_2.dw_adjunto.Triggerevent("ue_anular")

//Activar Detalle
if dwo.name='b_activar' then tab_mnto.tabpage_2.dw_adjunto.Triggerevent("ue_activar")

//Borrar Detalle
if dwo.name='b_borrar' then tab_mnto.tabpage_2.dw_adjunto.Triggerevent("ue_borrar")

//if dwo.name='b_preview' then wf_archivo_preview(ii_row) //@JAGT 06/02/2018




end event

event clicked;Long ll_len

IF ISNULL(row) OR row = 0 THEN RETURN
This.SelectRow(0, FALSE)
This.SelectRow(row, TRUE)
This.SetRow(row)

is_adic_modif='M'

ll_len = len(string(tab_mnto.tabpage_2.dw_adjunto.object.c_dffileadj[row]))
IF ll_len > 1 THEN
	tab_mnto.tabpage_2.cb_previo.visible = TRUE
ELSE
	tab_mnto.tabpage_2.cb_previo.visible = FALSE
END IF

this.modify("b_plantilla.enabled=1")
end event

type tabpage_3 from userobject within tab_mnto
integer x = 18
integer y = 112
integer width = 4923
integer height = 1732
long backcolor = 15780518
string text = "Tramite STDC"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_3 dw_3
tab_tramite tab_tramite
gb_1 gb_1
dw_tramite dw_tramite
gb_3 gb_3
end type

on tabpage_3.create
this.dw_3=create dw_3
this.tab_tramite=create tab_tramite
this.gb_1=create gb_1
this.dw_tramite=create dw_tramite
this.gb_3=create gb_3
this.Control[]={this.dw_3,&
this.tab_tramite,&
this.gb_1,&
this.dw_tramite,&
this.gb_3}
end on

on tabpage_3.destroy
destroy(this.dw_3)
destroy(this.tab_tramite)
destroy(this.gb_1)
destroy(this.dw_tramite)
destroy(this.gb_3)
end on

type dw_3 from datawindow within tabpage_3
integer x = 2706
integer y = 92
integer width = 2130
integer height = 840
integer taborder = 50
string title = "none"
string dataobject = "dw_edt_dctrldocssal"
boolean hscrollbar = true
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event clicked;string ls_nomarch, ls_tipo, ls_archivo, ls_ext, ls_rutaadj

IF dwo.name = 'c_adjunto' then
	
//IF tab_mnto.tabpage_2.dw_adjunto.accepttext()=-1 THEN RETURN  0

	ls_rutaadj = f_parametro(6)
	ls_nomarch =  tab_mnto.tabpage_3.dw_3.object.vubiarchivo[ tab_mnto.tabpage_3.dw_3.getRow()]
	ls_nomarch = ls_rutaadj + ls_nomarch
	ls_ext = upper(mid(ls_nomarch,  pos(ls_nomarch, '.', len(ls_nomarch)-5)+1)) 	
	
	IF ls_ext <> "RTF" and ls_ext<>'JPG' and ls_ext<>'BMP' and ls_ext<>'PNG' and ls_ext<>'DOC' and ls_ext<>'DOCX' and ls_ext<>'XLS' and ls_ext<>'XLSX' and ls_ext<>'PDF' and ls_ext<>'TXT' THEN
		MessageBox('Aviso', 'Tipo de archivo no permitido para visualizar.', exclamation!)
		RETURN 0
	END IF
	
	ls_archivo = ls_nomarch
	
	IF  FileExists(ls_archivo) = FALSE THEN
		messagebox("Aviso:","Verifique. El archivo no existe.",exclamation!)
	ELSE
		f_abrir_file_adjunto(ls_archivo)	
	END IF
	
	SetCurrentDirectoryA(gs_currentDirectory)

END IF
end event

type tab_tramite from tab within tabpage_3
integer x = 9
integer y = 1000
integer width = 4873
integer height = 716
integer taborder = 20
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
tabpage_seguimiento tabpage_seguimiento
end type

on tab_tramite.create
this.tabpage_seguimiento=create tabpage_seguimiento
this.Control[]={this.tabpage_seguimiento}
end on

on tab_tramite.destroy
destroy(this.tabpage_seguimiento)
end on

type tabpage_seguimiento from userobject within tab_tramite
integer x = 18
integer y = 104
integer width = 4837
integer height = 596
long backcolor = 15780518
string text = "Documento Seguimiento Entrada"
long tabtextcolor = 33554432
long tabbackcolor = 15780518
long picturemaskcolor = 536870912
dw_2 dw_2
end type

on tabpage_seguimiento.create
this.dw_2=create dw_2
this.Control[]={this.dw_2}
end on

on tabpage_seguimiento.destroy
destroy(this.dw_2)
end on

type dw_2 from datawindow within tabpage_seguimiento
integer width = 4823
integer height = 788
integer taborder = 10
string title = "none"
string dataobject = "dw_edt_dctrldocseg"
boolean hscrollbar = true
boolean vscrollbar = true
boolean border = false
boolean livescroll = true
end type

event constructor;this.settransobject( sqlca)
//this.retrieve()
end event

type gb_1 from groupbox within tabpage_3
integer x = 2670
integer y = 28
integer width = 2199
integer height = 948
integer taborder = 20
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 128
long backcolor = 15780518
string text = "Documento Salida"
end type

type dw_tramite from datawindow within tabpage_3
integer x = 46
integer y = 88
integer width = 2505
integer height = 860
integer taborder = 30
boolean bringtotop = true
string title = "none"
string dataobject = "dw_edt_dctrldocstram"
boolean border = false
boolean livescroll = true
end type

type gb_3 from groupbox within tabpage_3
integer x = 32
integer y = 28
integer width = 2542
integer height = 948
integer taborder = 40
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 128
long backcolor = 15780518
string text = "Documento Entrantes"
end type

type dw_filtro from datawindow within w_mnto_dctrldocs
integer x = 37
integer y = 12
integer width = 4279
integer height = 344
integer taborder = 10
boolean bringtotop = true
string title = "none"
string dataobject = "dw_ext_proyectos"
boolean border = false
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event buttonclicked;Long ll_count
datawindowchild ldwc_faseproy, ldwc_etapaproy, ldwc_clasdoc //@JAGT 06/02/2018

str_argumentos  lstr_arg

dw_filtro.accepttext( )

//@JAGT 06/02/2018
this.GetChild("n_codfasepr", ldwc_faseproy)
this.GetChild("n_codprocpr", ldwc_etapaproy)
this.GetChild("clasdoc", ldwc_clasdoc)
ldwc_faseproy.settransobject(SQLCA)
ldwc_etapaproy.settransobject(SQLCA)
ldwc_clasdoc.settransobject(SQLCA)

Choose case dwo.name
	case 'b_busqueda'
		lstr_arg.arg_string[1] = "Buscar Proyectos"
		lstr_arg.arg_string[2] = "dw_bqd_proyecto"

		SELECT COUNT(1) 
		INTO :ll_count 
		FROM GPO_PROYECTO WHERE N_ESTADO<>2
		USING SQLCA;

		IF ll_count = 0 THEN
			messagebox(tab_mnto.tp_mnto.dw_datos.title, 'No Existen Proyectos.',Exclamation!)
			Return
		END IF
 
		openwithparm ( w_bqd_proyecto, lstr_arg )
		lstr_arg = Message.PowerObjectParm

		IF lstr_arg.arg_string[1] = "C" THEN RETURN

		il_n_cproyecto  = long(lstr_arg.arg_string[1])
		is_desproy       = lstr_arg.arg_string[2]
		il_n_codclasepr = long(lstr_arg.arg_string[3])

		this.object.n_cproyecto[1] = il_n_cproyecto
		this.object.des_proyecto[1] = lstr_arg.arg_string[2]
		//@JAGT 06/02/2018
		ldwc_faseproy.Retrieve(lstr_arg.arg_string[3])
		ldwc_etapaproy.Retrieve(lstr_arg.arg_string[3], String(lstr_arg.arg_long[1]))		
		this.object.n_codclasepr[1] = Long(lstr_arg.arg_string[3])
		this.object.n_codfasepr[1] = lstr_arg.arg_long[1]
		this.object.n_codprocpr[1] = lstr_arg.arg_long[2]
		ldwc_clasdoc.retrieve( )
		
		//@JAGT 06/02/2018
		this.object.n_codfasepr.background.color = rgb(255,255,255) // Blanco
		this.object.n_codprocpr.background.color = rgb(255,255,255) // Blanco
		this.object.n_codfasepr.protect='0' // Desbloqueado
		this.object.n_codprocpr.protect='0' // Desbloqueado
		this.object.tipo_busq.background.color = '15780518'  //rgb(135,206,235) // MCZ 17.09.18
		this.object.nombre_busq.background.color = rgb(255,255,255) // MCZ 17.09.18
		this.object.clasdoc.background.color = rgb(255,255,255) // MCZ 17.09.18
		this.object.clasdoc.protect='0' // MCZ 17.09.18
		this.object.tipo_busq.protect='0' // MCZ 17.09.18
		this.object.nombre_busq.protect='0' // MCZ 17.09.18
		
		this.object.clasdoc[1] = 0
	   Parent.Triggerevent("ue_recuperar") //@JAGT 06/02/2018

end choose



end event

event constructor;THIS.SetTransObject(SQLCA)
THIS.InsertRow(0)

end event

event itemchanged;/*
Autor		    : Javier Gomero T.
Descripción / Objetivo : Evento itemchanged - Refrescar dddw en base a una seleccion anterior
Fecha		    : 06-02-2018
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona	Fecha		Descripción
--------------------------------------------------------------------------------------------------------------
jgomerot		06-02-2018		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

Integer li_len
String ls_filtro
Long ll_null, ll_n_codfasepr, ll_n_codprocpr, ll_clasdoc
datawindowchild ldwc_etapaproy //@JAGT 06/02/2018

dw_filtro.accepttext()

this.GetChild("n_codprocpr", ldwc_etapaproy)
ldwc_etapaproy.settransobject(SQLCA)
Setnull(ll_null)

ls_filtro = " 0 = 0"

//@JAGT INI 06/02/2018
CHOOSE CASE dwo.name
//	CASE 'n_codfasepr'
//		this.object.n_codprocpr[1] = ll_null
//		ldwc_etapaproy.reset()
//		ldwc_etapaproy.Retrieve(String(this.object.n_codclasepr[1]), data)
////		tab_mnto.tp_mnto.dw_datos.reset()
//		IF long(data) > 0 THEN ls_filtro += " AND (n_codfasepr =" + data + ")"
//		li_len = Len( ls_filtro)
//		IF li_len = 0 THEN
//			tab_mnto.tp_mnto.dw_datos.SetFilter("")
//			tab_mnto.tp_mnto.dw_datos.Filter()
//		ELSE
//			tab_mnto.tp_mnto.dw_datos.setfilter(ls_filtro)
//			tab_mnto.tp_mnto.dw_datos.filter( )
//		END IF
//		this.object.n_codprocpr.background.color = rgb(255,255,255) // Blanco
//		this.object.n_codprocpr.protect='0' // Desbloqueado
//
//		this.object.n_codprocpr[1] = 0
//		this.accepttext()
//
//		this.setcolumn("n_codprocpr")
//		this.setfocus( )
//
//	CASE 'n_codprocpr'
//		ll_n_codfasepr  = this.object.n_codfasepr[1]
//		ll_n_codprocpr  = Long(data)
//		IF ll_n_codfasepr > 0 THEN ls_filtro += " AND (n_codfasepr =" + String(ll_n_codfasepr) + ")"
//		IF ll_n_codprocpr > 0 THEN ls_filtro += " AND (n_codprocpr =" + String(ll_n_codprocpr) + ")"
//		li_len = Len( ls_filtro)
//		IF li_len = 0 THEN
//			tab_mnto.tp_mnto.dw_datos.SetFilter("")
//			tab_mnto.tp_mnto.dw_datos.Filter()
//		ELSE
//			tab_mnto.tp_mnto.dw_datos.setfilter(ls_filtro)
//			tab_mnto.tp_mnto.dw_datos.filter()
//		END IF
	CASE 'tipo_busq'
		this.setcolumn('nombre_busq')
	CASE 'clasdoc'
		ll_clasdoc = Long(data)
		IF ll_clasdoc = 0 THEN
			is_filtro1 = ""
			is_filtro3 = ""
			tab_mnto.tp_mnto.dw_tipo_origen.visible = FALSE
		ELSEIF ll_clasdoc = 1 THEN
			is_filtro1 = " (c_subcarpeta = '" + string(ll_clasdoc) + "')"
			is_origendoc = tab_mnto.tp_mnto.dw_tipo_origen.getitemstring(tab_mnto.tp_mnto.dw_tipo_origen.getrow(),'gpo_detcatalogo_c_ddcatalogo')
			is_filtro3 = "(c_ddcatalogo = '" + upper(is_origendoc) + "')"
			tab_mnto.tp_mnto.dw_tipo_origen.visible = TRUE
		ELSE
			is_filtro1 = " (c_subcarpeta = '" + string(ll_clasdoc) + "')"
			is_filtro3 = ""
			tab_mnto.tp_mnto.dw_tipo_origen.visible = FALSE
		END IF
		
		IF len(trim(is_filtro1)) > 0 THEN
			ls_filtro = is_filtro1
			IF len(trim(is_filtro2)) > 0 THEN
				ls_filtro = is_filtro1 + " AND " + is_filtro2
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro1 + " AND " + is_filtro2 + " AND " + is_filtro3
				ELSE
				ls_filtro = is_filtro1 + " AND " + is_filtro2
				END IF
			ELSE
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro1 + " AND " + is_filtro3
				ELSE
					ls_filtro = is_filtro1
				END IF				
			END IF
		ELSE
			IF len(trim(is_filtro2)) > 0 THEN
				ls_filtro = is_filtro2
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro2 + " AND " + is_filtro3
				ELSE
					ls_filtro = is_filtro2
				END IF
			ELSE
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro3
				ELSE
					ls_filtro = ""
				END IF
			END IF
		END IF
		
		tab_mnto.tp_mnto.dw_datos.SetFilter(ls_filtro)
		tab_mnto.tp_mnto.dw_datos.Filter()		
END CHOOSE
//@JAGT FIN 06/02/2018
end event

event editchanged;
Integer li_valor
String ls_nombre, ls_filtro

li_valor = this.object.tipo_busq[this.getrow()]
this.accepttext( )

Choose Case GetcolumnName()
	Case 'nombre_busq'
		ls_nombre = this.object.nombre_busq[this.getrow()]
		IF li_valor = 1 THEN
			IF isnull(ls_nombre) OR ls_nombre='' THEN
				is_filtro2 = ""
			ELSE
				is_filtro2 = "(c_asuntodoco like '%" + ls_nombre + "%')"
			END IF
		ELSE
			IF isnull(ls_nombre) OR ls_nombre='' THEN
				is_filtro2 = ""
			ELSE
				is_filtro2 = "(c_ndoccomun like '%" + ls_nombre + "%')"
			END IF
		END IF
		
		IF len(trim(is_filtro1)) > 0 THEN
			ls_filtro = is_filtro1
			IF len(trim(is_filtro2)) > 0 THEN
				ls_filtro = is_filtro1 + " AND " + is_filtro2
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro1 + " AND " + is_filtro2 + " AND " + is_filtro3
				ELSE
				ls_filtro = is_filtro1 + " AND " + is_filtro2
				END IF
			ELSE
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro1 + " AND " + is_filtro3
				ELSE
					ls_filtro = is_filtro1
				END IF				
			END IF
		ELSE
			IF len(trim(is_filtro2)) > 0 THEN
				ls_filtro = is_filtro2
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro2 + " AND " + is_filtro3
				ELSE
					ls_filtro = is_filtro2
				END IF
			ELSE
				IF len(trim(is_filtro3)) > 0 THEN
					ls_filtro = is_filtro3
				ELSE
					ls_filtro = ""
				END IF
			END IF
		END IF
		
End Choose
//inicio -- SED-FON-127
IF dwo.name <> 'anio' or dwo.name <> 'correlativo' Then
	tab_mnto.tp_mnto.dw_datos.SetFilter(ls_filtro)
	tab_mnto.tp_mnto.dw_datos.Filter()
	tab_mnto.tp_mnto.dw_datos.SetFilter(ls_filtro)
END IF
//Fin. --SED-FON-127

//	tab_mnto.tp_mnto.dw_datos.SetFilter(ls_filtro)
//	tab_mnto.tp_mnto.dw_datos.Filter()
//	tab_mnto.tp_mnto.dw_datos.SetFilter(ls_filtro)


end event

type cb_1 from commandbutton within w_mnto_dctrldocs
boolean visible = false
integer x = 3282
integer y = 744
integer width = 343
integer height = 100
integer taborder = 30
boolean bringtotop = true
integer textsize = -8
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
string text = "none"
end type

event clicked;Parent.Enabled = True

tab_mnto.tp_mnto.Enabled = True
end event

type pb_busqueda from picturebutton within w_mnto_dctrldocs
integer x = 4041
integer y = 228
integer width = 119
integer height = 92
integer taborder = 40
boolean bringtotop = true
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
boolean enabled = false
string picturename = "Custom062!"
alignment htextalign = left!
end type

event clicked;long 	ll_anio,ll_correlativo
string ls_numdocentr

//*SED-FON-127 19.01.2023*

ll_anio = dw_filtro.GetItemNumber(dw_filtro.GetRow(), 'anio')
ll_correlativo = dw_filtro.GetItemNumber(dw_filtro.GetRow(), 'correlativo')

IF Isnull(ll_anio) THEN	
	return 
END IF	 

IF Isnull(ll_correlativo) THEN	
	return 
END IF


tab_mnto.tabpage_3.dw_tramite.retrieve(ll_correlativo,ll_anio)

IF tab_mnto.tabpage_3.dw_tramite.rowcount() > 0 THEN 
	ls_numdocentr = string(ll_correlativo) + '-' + string(ll_anio)
	tab_mnto.tabpage_3.dw_3.retrieve(ls_numdocentr)
	tab_mnto.tabpage_3.tab_tramite.tabpage_seguimiento.dw_2.retrieve(ll_correlativo,ll_anio)
ELSE
	tab_mnto.tabpage_3.dw_tramite.reset()
	tab_mnto.tabpage_3.dw_tramite.insertrow(0)
	tab_mnto.tabpage_3.dw_3.reset()
	tab_mnto.tabpage_3.tab_tramite.tabpage_seguimiento.dw_2.reset()
END IF
end event

type gb_2 from groupbox within w_mnto_dctrldocs
integer x = 32
integer y = 28
integer width = 2647
integer height = 752
integer taborder = 40
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Arial"
long textcolor = 128
long backcolor = 15780518
string text = "Documento Entrantes"
end type

