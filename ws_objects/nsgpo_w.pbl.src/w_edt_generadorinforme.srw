$PBExportHeader$w_edt_generadorinforme.srw
forward
global type w_edt_generadorinforme from window
end type
type pb_imprimir from picturebutton within w_edt_generadorinforme
end type
type dw_cantidad_registro from datawindow within w_edt_generadorinforme
end type
type dw_cantid_sect from datawindow within w_edt_generadorinforme
end type
type dw_prueba from datawindow within w_edt_generadorinforme
end type
type sle_nombre from singlelineedit within w_edt_generadorinforme
end type
type st_1 from statictext within w_edt_generadorinforme
end type
type cb_saveas from commandbutton within w_edt_generadorinforme
end type
type cb_grabar from commandbutton within w_edt_generadorinforme
end type
type rte_resumen from richtextedit within w_edt_generadorinforme
end type
end forward

global type w_edt_generadorinforme from window
integer width = 3200
integer height = 1748
boolean titlebar = true
string title = "Visor del Informe Ejecutivo"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
long backcolor = 67108864
string icon = "AppIcon!"
boolean center = true
pb_imprimir pb_imprimir
dw_cantidad_registro dw_cantidad_registro
dw_cantid_sect dw_cantid_sect
dw_prueba dw_prueba
sle_nombre sle_nombre
st_1 st_1
cb_saveas cb_saveas
cb_grabar cb_grabar
rte_resumen rte_resumen
end type
global w_edt_generadorinforme w_edt_generadorinforme

type variables
Long il_n_cproyecto, il_n_codfasepr, il_n_codprocpr, il_n_ctipodocco, il_n_csituacion
String is_tipo_doc, is_modelo, is_pathname, is_nombre, is_fechaelab, is_rutaplantilla
Date idt_fechaelab
Datawindow idw_resumen
end variables

on w_edt_generadorinforme.create
this.pb_imprimir=create pb_imprimir
this.dw_cantidad_registro=create dw_cantidad_registro
this.dw_cantid_sect=create dw_cantid_sect
this.dw_prueba=create dw_prueba
this.sle_nombre=create sle_nombre
this.st_1=create st_1
this.cb_saveas=create cb_saveas
this.cb_grabar=create cb_grabar
this.rte_resumen=create rte_resumen
this.Control[]={this.pb_imprimir,&
this.dw_cantidad_registro,&
this.dw_cantid_sect,&
this.dw_prueba,&
this.sle_nombre,&
this.st_1,&
this.cb_saveas,&
this.cb_grabar,&
this.rte_resumen}
end on

on w_edt_generadorinforme.destroy
destroy(this.pb_imprimir)
destroy(this.dw_cantidad_registro)
destroy(this.dw_cantid_sect)
destroy(this.dw_prueba)
destroy(this.sle_nombre)
destroy(this.st_1)
destroy(this.cb_saveas)
destroy(this.cb_grabar)
destroy(this.rte_resumen)
end on

event resize;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Resize
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
rte_resumen.x=0;
rte_resumen.y=124;
rte_resumen.width = w_edt_generadorinforme.width -100
rte_resumen.height = w_edt_generadorinforme.height -300
end event

event open;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Open
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
Cguerra      04/09/2018       Habilitaciones de Anexo.
cayauja		20.03.23			SED-FON-127 (RSIS23,RSIS41)
--------------------------------------------------------------------------------------------------------------
*/ 

Integer	li_result, li_file, li_ext, li_row, li_amplplazo, li_adicional, li_evalamb, li_total,li_totallocal
Blob		lblb_documento_modelo
Long		ll_codtip, ll_codpla, ll_n_cplantilla, ll_n_ctipofile, ll_n_codclasepr
String		ls_msg_err, ls_ext, ls_name, ls_data, ls_anio, ls_periodo, ls_resumen, ls_pobladir, ls_poblanodir, ls_poblatotal
//SED-055 Inicio
String   ls_canta, ls_local,ls_adicional, ls_elaboradopor=""
Integer li_sector, li_row2, li_conta_registro,li_valor
//SED-055 Fin
Ulong 	lul_handle, lul_class
OLEObject lole_object
Datastore lds_datosproy, lds_datoscomp, lds_datoscont, lds_poblabenef, lds_datosfin, lds_datosampladic, lds_datoshaburb, lds_datoconta, lds_datostable
Datastore lds_datosampladic_act //SED-FON-127
str_argumentos lstr_argumentos

rte_resumen.SetParagraphSetting(LeftMargin!, 3000)
rte_resumen.SetParagraphSetting(RightMargin!, 3000)

if isValid(message.powerobjectparm) then
	lstr_argumentos = message.powerobjectparm
	
	il_n_cproyecto	= Long(lstr_argumentos.arg_string[1])
	ll_n_cplantilla	= Long(lstr_argumentos.arg_string[2])
	ls_resumen		= lstr_argumentos.arg_string[3]
	ll_n_ctipofile 	= Long(lstr_argumentos.arg_string[4])
	is_tipo_doc		= lstr_argumentos.arg_string[5]
	il_n_ctipodocco = Long(lstr_argumentos.arg_string[6])
	is_fechaelab		= lstr_argumentos.arg_string[7]
	idw_resumen	= lstr_argumentos.arg_dw[1]
	idt_fechaelab = Date(is_fechaelab)

	if isnull(ll_n_cplantilla) or ll_n_cplantilla = 0 or trim(string(ll_n_cplantilla))="" then
		messagebox("Aviso","No se pudo recuperar la plantilla para el resumen ejecutivo.")
		close(this)
		return
	end if
else
	messagebox("Aviso","No se pudo recuperar los parametros de búsqueda.")
	close(this)
	return
end if

try
	lole_object = CREATE OleObject
	li_result = lole_object.ConnectToNewObject("word.application")
	IF li_result <> 0 THEN
		SetCurrentDirectoryA(gs_currentDirectory) 
		ls_msg_err = "No fué posible conectar con MS Word."
		MessageBox( "OLE Error", ls_msg_err)
		SetPointer(Arrow!)
		Return
	END IF
	
	is_nombre = "PLANTILLARESUMEJEC_" + String(Date(is_fechaelab),"ddmmyyyy")
	is_modelo = is_nombre + "." + is_tipo_doc
	is_rutaplantilla = gs_currentDirectory + "\Documentos\"  //ProfileString('ngspo.ini','Parametros','RUTAPLANTILLA','') 
	
	IF trim(is_rutaplantilla) = "" OR isnull(is_rutaplantilla) THEN is_rutaplantilla = "D:\"
	
	is_pathname = is_rutaplantilla + is_modelo
	
	IF FileExists(is_pathname) THEN
		FileDelete(is_pathname)
	END IF
	
	SELECTBLOB b_fplantilla
			  INTO :lblb_documento_modelo 
			 FROM GPO_PLANTILLATDC
		    WHERE n_cplantilla = :ll_n_cplantilla 
			 USING SQLCA;
	
	li_file = FileOpen( is_pathname, StreamMode!, Write!, LockWrite!, Replace! )
	IF li_file = -1 THEN
		ls_msg_err = "No se pudo aperturar la plantilla del resumen ejecutivo, posiblemente el documento se encuentre abierto."
		SetCurrentDirectoryA(gs_currentDirectory) 
		MessageBox( "Error", ls_msg_err )
		lole_object.quit(0) 
		lole_object.disconnectobject( )
		close(this)
		return
	END IF
	
	FileWriteEx( li_file, lblb_documento_modelo)
	FileClose( li_file )
	
	//Abrir el documento
	TRY
		lole_object.documents.open(is_pathname)
		lole_object.Visible = false
	CATCH ( runtimeerror c1 )
		ls_msg_err = "No fué posible abrir la plantilla del resumen ejecutivo. "
		SetCurrentDirectoryA(gs_currentDirectory) 
		MessageBox( "Aviso", ls_msg_err)
		lole_object.quit(0) 
		lole_object.disconnectobject( )
		close(this)
		return
	END TRY
	
	//Recuperamos la información
	lds_datosproy 	= create datastore
	lds_datoscomp = create datastore
	lds_datoscont	= create datastore
	lds_poblabenef	= create datastore
	lds_datosfin		= create datastore
	lds_datosampladic = create datastore
	lds_datoshaburb	= create datastore
	
	lds_datosampladic_act = create datastore //SED-FON-127
	
	lds_datosproy.dataobject 	= "dw_edt_generadorinforme_datosproy"
	lds_datoscomp.dataobject 	= "dw_edt_generadorinforme_datoscomp"
	lds_datoscont.dataobject		= "dw_edt_generadorinforme_datoscont"
	lds_poblabenef.dataobject 	= "dw_edt_generadorinforme_totalpoblacion"
	lds_datosfin.dataobject		= "dw_edt_generadorinforme_datosfin"
	lds_datosampladic.dataobject = "dw_edt_generadorinforme_datosampladic"
	lds_datoshaburb.dataobject = "dw_edt_generadorinforme_datoshaburb"
	
	lds_datosampladic_act.dataobject = "dw_edt_generadorinforme_datosampladic_act"//SED-FON-127
	
    //SED-055 Inicio
	dw_cantidad_registro.SetTransObject(SQLCA)
	dw_cantid_sect.SetTransObject(SQLCA)
	//SED-055 Fin	
	lds_datosproy.settransobject(sqlca)
	lds_datoscomp.settransobject(sqlca)
	lds_datoscont.settransobject(sqlca)
	lds_poblabenef.settransobject(sqlca)
	lds_datosfin.settransobject(sqlca)
	lds_datosampladic.settransobject(sqlca)
	lds_datoshaburb.settransobject(sqlca)
	
	lds_datosampladic_act.settransobject(sqlca)//SED-FON-127
	
	lds_datosproy.retrieve(il_n_cproyecto)
	lds_datosfin.retrieve(il_n_cproyecto)
	lds_datoshaburb.retrieve(il_n_cproyecto)
	//SED-055 Inicio
	dw_cantidad_registro.Retrieve(il_n_cproyecto)
	dw_cantid_sect.Retrieve(il_n_cproyecto)
	//SED-055 Fin		
	if lds_datosproy.rowcount( ) <= 0 then
		ls_msg_err = "No se recuperaron datos del proyecto."
		SetCurrentDirectoryA(gs_currentDirectory) 
		MessageBox( "Aviso", ls_msg_err)
		lole_object.quit(0) 
		lole_object.disconnectobject( )
		close(this)
		return
	end if
	
	il_n_codfasepr	= lds_datosproy.object.n_codfasepr[1]
	il_n_codprocpr	= lds_datosproy.object.n_codprocpr[1]
	ll_n_codclasepr	= lds_datosproy.object.n_codclasepr[1]
	il_n_csituacion	= lds_datosproy.object.n_csituacion[1]
	li_amplplazo		= Integer(lds_datosproy.object.amplplazo[1])
	li_adicional		= Integer(lds_datosproy.object.adicional[1])
	li_evalamb		= Integer(lds_datosproy.object.evalamb[1])

	lds_poblabenef.retrieve(il_n_cproyecto,ll_n_codclasepr)
	lds_datoscomp.retrieve(il_n_cproyecto,il_n_codfasepr,il_n_codprocpr)

	//--IDPROY
	ls_data = ""
	ls_data = String(il_n_cproyecto)
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("IDPROY").Select 
	lole_object.Selection.typetext(ls_data) 	
	
	//--FECHA_ELAB
	ls_data = ""
	ls_data = is_fechaelab
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("FECHA_ELAB").Select 
	lole_object.Selection.typetext(ls_data) 
	
	//--TITULO1
	ls_data = ""
	ls_data = String(lds_datosproy.object.titulo1[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("TITULO1").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)  //SED-FON-127 08.02.2023
	
	//--NOMBRE_PROY
	ls_data = ""
	ls_data = String(lds_datosproy.object.nombre_proy[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("NOMBRE_PROY").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)  //SED-FON-127 08.02.2023
	
	//TIPO_INV
	ls_data = ""
	ls_data = String(lds_datosproy.object.tipo_inv[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("TIPO_INV").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	
	//--CODIGO_SNIP
	ls_data = ""
	ls_data = String(lds_datosproy.object.codigo_snip[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("CODIGO_SNIP").Select 
	lole_object.Selection.typetext(ls_data) 
	
	//--DISTRITO
	ls_data = ""
	ls_data = String(lds_datosproy.object.distrito[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("DISTRITO").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023	
	
	//--NIVEL_PROY
	ls_data = ""
	ls_data = String(lds_datosproy.object.nivel_proy[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("NIVEL_PROY").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	
	//--ESTADO
	ls_data = ""
	ls_data = String(lds_datosproy.object.estado[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("ESTADO").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023

	//--OBJETIVO
	ls_data = ""
	ls_data = String(lds_datosproy.object.objetivo[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("OBJETIVO").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	
	//Si la etapa es obra
	if il_n_codprocpr = Integer(lds_datosproy.object.proyobra[1]) then
		//--CONSULTOR_ETIQUETA
		ls_data = ""
		ls_data = "CONTRATISTA"  //"CONSULTOR"
		lole_object.ActiveDocument.Bookmarks.item("CONSULTOR_ETIQUETA").Select 
//		lole_object.Selection.typetext(ls_data)
		lole_object.Selection.typetext(ls_data)  //MCZ 15.04.2019
	
		//--CONSULTOR
		ls_data = ""
		ls_data = String(lds_datosproy.object.contratista[1])  //ls_data = String(lds_datosproy.object.consultor[1])
		if isNull(ls_data) then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("CONSULTOR").Select 
//		lole_object.Selection.typetext(ls_data)
//		lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
		lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	else
		//--CONSULTOR_ETIQUETA
		ls_data = ""
		ls_data = "CONSULTOR"  //"CONTRATISTA"
		lole_object.ActiveDocument.Bookmarks.item("CONSULTOR_ETIQUETA").Select 
//		lole_object.Selection.typetext(ls_data)
		lole_object.Selection.typetext(ls_data)  //MCZ 15.04.2019
		
		//--CONTRATISTA
		ls_data = ""
		ls_data = String(lds_datosproy.object.consultor[1])
		if isNull(ls_data) then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("CONSULTOR").Select   //"CONSULTOR"
//		lole_object.Selection.typetext(ls_data)
		lole_object.Selection.typetext(ls_data)  //MCZ 15.04.2019
	end if		

	//--SUPERVICION
	ls_data = ""
	ls_data = String(lds_datosproy.object.supervicion[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("SUPERVICION").Select 
//	lole_object.Selection.typetext(ls_data)
	lole_object.Selection.typetext(ls_data)  //MCZ 15.04.2019

	if lds_poblabenef.rowcount( ) > 0 then
		
		//--POBLA_BEN
		ls_data = ""; ls_pobladir = "0"; ls_poblanodir = "0"; ls_poblatotal = "0"
		
		//Validamos si el proyecto se encuentra en FASE: INVERSION, ETAPA: OBRA, SITUACIÓN: OBRA RECEPCIONADA
		//Para mostrar los valores reales, caso contrario los valores estimados.
			
		//Valores estimados
		if not isNull(lds_poblabenef.object.total_directa_est[1]) then
		ls_pobladir = String(lds_poblabenef.object.total_directa_est[1])
		end if
	
		if not isNull(lds_poblabenef.object.total_indirecta_est[1]) then
			ls_poblanodir = String(lds_poblabenef.object.total_indirecta_est[1])
		end if
		
		if not isNull(lds_poblabenef.object.total_est[1]) then
			ls_poblatotal = String(lds_poblabenef.object.total_est[1])
		end if

		ls_data = "Directa: " + char(10) + ls_pobladir + " hab. aprox" + char(10)+char(10)//SED-FON-127 
		ls_data = ls_data + "Indirecta: " + char(10) + ls_poblanodir + " hab. aprox" + char(10)+char(10) //SED-FON-127 
		ls_data = ls_data + "Total: " + char(10) + ls_poblatotal + " hab. aprox" //SED-FON-127 

		if isNull(ls_data) then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("POBLA_BEN").Select 
		lole_object.Selection.typetext(ls_data)
	end if
	
	//--ASENT_BENEF
	//SED-055 Inicio
		/*
	if lds_datoshaburb.rowcount( ) > 0 then
		ls_data = ""
			for li_row = 1 to lds_datoshaburb.rowcount( )
			if not isnull(trim(lds_datoshaburb.object.c_localidad[li_row])) then
				ls_data = ls_data + trim(lds_datoshaburb.object.c_localidad[li_row])
				ls_data = ls_data + char(10)
			end if
		next
		lole_object.ActiveDocument.Bookmarks.item("ASENT_BENEF").Select 
		lole_object.Selection.typetext(ls_data) 
	end if
	*/
//Adcional N° 5 Anexo Habilitaciones 	 
	SELECT c_valor
	INTO :li_valor
	FROM gpo_parametros 
	WHERE c_valor = '10'
  AND n_cparametro = 43;
  
  SELECT COUNT(*)
  into :li_totallocal
        FROM gpo_dpoblacionaf a
       WHERE a.n_cproyecto = :il_n_cproyecto
         AND a.n_citemdetp > 0
        AND a.n_estado = 1
        AND   a.n_estado IS NOT NULL
         AND a.c_lochaburba IS NOT NULL
       ORDER BY a.n_secturba,
                a.c_lochaburba;
	
	lds_datosampladic.retrieve(il_n_cproyecto, 5) //--SED-FON-127  QA - n° 1
			

		
IF lds_datosampladic.rowcount( ) > 0 THEN
		For li_row = 1 to lds_datosampladic.rowcount( )

			IF NOT isNull(String(lds_datosampladic.object.c_dsegavance[li_row])) THEN
				ls_adicional = ls_adicional + String(lds_datosampladic.object.c_dsegavance[li_row])+char(13)+char(13)
			END IF
         NEXT
      END IF
	    li_conta_registro = dw_cantidad_registro.GetItemNumber(1, 'cantidad')
	IF li_conta_registro <= int(li_valor) THEN
			ls_data = ""		
			lole_object.ActiveDocument.Bookmarks.item("ASENT_BENEF").SELECT 
	
	For  li_row = 1 To  dw_cantid_sect.RowCount( ) 			
			li_sector = dw_cantid_sect.GetItemNumber(li_row, 'n_secturba')			
				dw_prueba.SetTransObject(SQLCA)
					dw_prueba.Retrieve(il_n_cproyecto,li_sector)			
						lole_object.Selection.TypeText('~r~r')		
							lole_object.selection.Paragraphs.Alignment = 1
								lole_object.Selection.TypeText('Habilitaciones Beneficiadas en el Sector'+" "+String(li_sector))				
									lole_object.Selection.Font.Size =9
										lole_object.ActiveDocument.Tables.Add(lole_object.Selection.Range ,dw_prueba.rowcount( ) ,3)  	
					                  	// Inicio Titulo			
										lole_object.Selection.Font.Bold = True			
											lole_object.Selection.TypeText('Nro')
												lole_object.Selection.MoveRight(12) 
													lole_object.Selection.Font.Bold = True					
														lole_object.Selection.TypeText('Nombre de Habilitación')
															lole_object.Selection.MoveRight(12) 
																lole_object.Selection.Font.Bold = True					
																	lole_object.Selection.TypeText('Total Lotes')
																		lole_object.Selection.MoveRight(12) 
																			lole_object.Selection.Font.Size = 10
				  
	FOR li_row2 = 1  to dw_prueba.rowcount( )			
		IF NOT isnull(trim(dw_prueba.object.c_lochaburba[li_row2])) THEN					
			ls_canta = String(li_row2)
				lole_object.Selection.Font.Bold = False						
					lole_object.Selection.TypeText(ls_canta)
						lole_object.Selection.MoveRight(12) 
		
			ls_local =trim(dw_prueba.object.c_lochaburba[li_row2])
				lole_object.Selection.Font.Bold = False				
					lole_object.Selection.typetext(ls_local) 
						lole_object.Selection.MoveRight(12) 
			
			ls_data = trim(String(dw_prueba.object.n_loteurba[li_row2]))
				lole_object.Selection.Font.Bold = False				
					lole_object.Selection.typetext(ls_data)
						lole_object.Selection.MoveRight(12) 
		END IF
	NEXT	
		ls_data = trim(String(dw_prueba.object.compute_1[li_row2]))
			lole_object.Selection.Font.Bold = True	
				lole_object.Selection.TypeText('Total Lotes')
					lole_object.Selection.MoveRight(12) 
						lole_object.Selection.Font.Size = 10
							lole_object.Selection.TypeText(' ')
								lole_object.Selection.MoveRight(12) 
									lole_object.Selection.Font.Size = 10	
							      		lole_object.Selection.Font.Bold = True	
										    lole_object.Selection.TypeText(ls_data)
											    lole_object.ActiveDocument.Bookmarks.item("ASENT_BENEF").SELECT 
		NEXT
	ELSE 
			ls_data = "Ver Anexo 01 adjunto"
				lole_object.ActiveDocument.Bookmarks.item("ASENT_BENEF").SELECT 
					lole_object.Selection.typetext(ls_data) 				
     //Arma Anexo 1
IF NOT isnull(ls_data) THEN  			
			lole_object.ActiveDocument.Bookmarks.item("ANEXO").SELECT 
		For  li_row = 1 To  dw_cantid_sect.RowCount( ) 			
			li_sector = dw_cantid_sect.GetItemNumber(li_row, 'n_secturba')			
				dw_prueba.SetTransObject(SQLCA)
					dw_prueba.Retrieve(il_n_cproyecto,li_sector)			
						lole_object.Selection.TypeText('~r~r')		
							lole_object.selection.Paragraphs.Alignment = 1
								lole_object.Selection.TypeText('Habilitaciones Beneficiadas en el Sector'+" "+String(li_sector))				
									lole_object.Selection.Font.Size =9
										lole_object.ActiveDocument.Tables.Add(lole_object.Selection.Range , dw_prueba.rowcount( ) ,3)  	
			
		// Inicio Titulo			
			lole_object.Selection.Font.Bold = True			
				lole_object.Selection.TypeText('Nro')
					lole_object.Selection.MoveRight(12) 
						lole_object.Selection.Font.Bold = True					
							lole_object.Selection.TypeText('Nombre de Habilitación')
								lole_object.Selection.MoveRight(12) 
									lole_object.Selection.Font.Bold = True					
										lole_object.Selection.TypeText('Total Lotes')
											lole_object.Selection.MoveRight(12) 
												lole_object.Selection.Font.Size = 10
				  
	FOR li_row2 = 1  to dw_prueba.rowcount( )	
		IF NOT isnull(trim(dw_prueba.object.c_lochaburba[li_row2])) THEN					
			ls_canta = String(li_row2)
				lole_object.Selection.Font.Bold = False						
					lole_object.Selection.TypeText(ls_canta)
						lole_object.Selection.MoveRight(12) 

			ls_local =trim(dw_prueba.object.c_lochaburba[li_row2])
				lole_object.Selection.Font.Bold = False				
					lole_object.Selection.typetext(ls_local) 
						lole_object.Selection.MoveRight(12) 
			ls_data = trim(String(dw_prueba.object.n_loteurba[li_row2]))
				lole_object.Selection.Font.Bold = False				
					lole_object.Selection.typetext(ls_data)
						lole_object.Selection.MoveRight(12) 							
										
		END IF
	NEXT	
	//TOTAL
	     	ls_data = trim(String(dw_prueba.object.compute_1[li_row2]))
				lole_object.Selection.Font.Bold = True	
					lole_object.Selection.TypeText('Total Lotes')
						lole_object.Selection.MoveRight(12) 
							lole_object.Selection.Font.Size = 10
		                       	 li_total =  li_total+integer(ls_data)
			lole_object.Selection.TypeText(' ')
				lole_object.Selection.MoveRight(12) 
					lole_object.Selection.Font.Size = 10
	
      		lole_object.Selection.Font.Bold = True	
		   		 lole_object.Selection.TypeText(ls_data)						 
				    lole_object.ActiveDocument.Bookmarks.item("ANEXO").SELECT 				
		NEXT		
			lole_object.Selection.Font.Size =11	
				lole_object.selection.Paragraphs.Alignment = 1
					lole_object.Selection.Font.Bold = TRUE	
						lole_object.Selection.TypeText('Anexo 01')		
							lole_object.Selection.Font.Bold = FALSE			
								lole_object.Selection.Font.Size =9
									lole_object.Selection.TypeText('~r~r')		
										lole_object.Selection.TypeText(ls_adicional)				
        END IF	
			lole_object.ActiveDocument.Bookmarks.item("TOTAL_C").SELECT
				lole_object.Selection.Font.Bold = TRUE	
					lole_object.Selection.TypeText('Total de Habilitaciones:'+' '+String(li_totallocal))
						lole_object.Selection.TypeText('~r')	
							lole_object.Selection.TypeText('Total de Lotes:'+' '+String(li_total))
								lole_object.Selection.Font.Size = 10
 END IF
//SED-055 Fin

	//--CONEXIONES
	ls_data = ""

	if lds_datoscomp.rowcount( ) > 0 then
		
		//Valores estimados
		for li_row = 1 to lds_datoscomp.rowcount( )
			ls_data = ls_data + String(lds_datoscomp.object.componente[li_row]) + ":  " + String(lds_datoscomp.object.cant_componente[li_row])
			if not isnull(lds_datoscomp.object.unidad_medida2[li_row]) then
				ls_data = ls_data + " " + String(lds_datoscomp.object.unidad_medida2[li_row])
				ls_data = ls_data + char(10)
			else
				ls_data = ls_data + char(10)
			end if
		next
	end if
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("CONEXIONES").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	
	//--DESCRIP_PROY
	ls_data = ""
	ls_data = String(lds_datosproy.object.c_dproyecto[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("DESCRIP_PROY").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	//--TIPO_FIN
	ls_data = ""
	if lds_datosfin.rowcount( )> 0 then
		
		for li_row = 1 to lds_datosfin.rowcount( )
			
			//Etapa:
			ls_data = ls_data + "ETAPA: " 
			if not isnull(lds_datosfin.object.etapa[li_row]) then
				ls_data = ls_data + String(lds_datosfin.object.etapa[li_row]) +  ", "
			end if
			
			//Financiamiento:
			ls_data = ls_data + "FINANCIAMIENTO: "
			if not isnull(lds_datosfin.object.tipo_finan[li_row]) then
				ls_data = ls_data + String(lds_datosfin.object.tipo_finan[li_row])
			end if
			ls_data = ls_data + char(10)
		next
		
		if isNull(ls_data) then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("TIPO_FIN").Select 
//		lole_object.Selection.typetext(ls_data)
//		lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
		lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	end if
	
	//--COSTO_ESTIM
	ls_data = ""
	ls_data = String(lds_datosproy.object.costo_estim[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("COSTO_ESTIM").Select 
	lole_object.Selection.typetext(ls_data)
	
	//--FECHA_VIABLE  //SED-FON-127 15.02.2023/16.02.2023
	date ld_finicior
	SELECT  S.D_FVIABILIDAD 
	INTO :ld_finicior
	FROM GPO_PROYECTO S
	WHERE S.N_CPROYECTO = :il_n_cproyecto
	AND S.N_ESTADO = 1;
	
	IF isNull(ld_finicior) then 
		ls_data = ""
	ELSE
		ls_data = String(ld_finicior,"dd/mm/yyyy")
	END IF
	//if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("FECHA_VIABLE").Select 
	lole_object.Selection.typetext(ls_data)
	
	//--TECNICO_RESP
	ls_data = ""
	ls_data = String(lds_datosproy.object.tecnico_resp[1])
	ls_elaboradopor = ls_data
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("TECNICO_RESP").Select 
//	lole_object.Selection.typetext(ls_data)
	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	
	//--INTERVENCION_RESP
	ls_data = ""
	ls_data = trim(lds_datosproy.object.intervencion_resp[1])
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("INTERVENCION_RESP").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
	
	lds_datoscont.retrieve(il_n_cproyecto, il_n_codfasepr,  il_n_codprocpr)
	if lds_datoscont.rowcount( ) > 0 then
		
		//if il_n_codfasepr = Integer(lds_datosproy.object.proyejec[1]) and il_n_codprocpr = Integer(lds_datosproy.object.proyobra[1]) then
		
			//--PROCESO_SELEC	
			ls_data = ""
			ls_data = String(lds_datoscont.object.proceso_selec[1])
			if isNull(ls_data) then ls_data = ""
			lole_object.ActiveDocument.Bookmarks.item("PROCESO_SELEC").Select 
			lole_object.Selection.typetext(ls_data) 
		//end if
		string ls_nro_contrato,ls_fecha_contrato
		
		//--NRO_CONTRATO --SED-FON-127
		ls_data = ""
		//ls_data = String(lds_datoscont.object.nro_contrato[1])
		ls_nro_contrato =  String(lds_datoscont.object.nro_contrato[1])
		ls_fecha_contrato = String(lds_datoscont.object.fecha_contrato[1],"dd/mm/yyyy")
		
		if isNull(ls_nro_contrato) then ls_nro_contrato = ""
		if isNull(ls_fecha_contrato) OR ls_fecha_contrato= '31/12/2999' then ls_fecha_contrato = ""
		ls_data = ls_nro_contrato + Char(9) + Char(9) + '/' + ls_fecha_contrato
	//	ls_data = String(lds_datoscont.object.nro_contrato[1]) + Char(9) + Char(9)+ '/' + String(lds_datoscont.object.fecha_contrato[1],"dd/mm/yyyy")
		
		lole_object.ActiveDocument.Bookmarks.item("NRO_CONTRATO").Select 
		lole_object.Selection.typetext(ls_data) 
	
		//--FECHA_CONTRATO
		//INICIO -SED-FON-127
		//ls_data = ""
		//ls_data = String(lds_datoscont.object.fecha_contrato[1],"dd/mm/yyyy")
		//if isNull(ls_data) OR ls_data= '31/12/2999' then ls_data = ""
		//lole_object.ActiveDocument.Bookmarks.item("FECHA_CONTRATO").Select 
		//lole_object.Selection.typetext(ls_data) 
		//FIN -SED-FON-127

		//--MONTO_CONTRATO
		ls_data = ""
		ls_data = String(lds_datoscont.object.monto_contrato[1])
		if isNull(ls_data) or ls_data = "0.00" then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("MONTO_CONTRATO").Select 
		lole_object.Selection.typetext(ls_data) 
		
		//--MONTO_CONTRATO_ADIC
		ls_data = ""
		ls_data = String(lds_datoscont.object.monto_contrato_adic[1])
		if isNull(ls_data) then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("MONTO_CONTRATO_ADIC").Select 
		lole_object.Selection.typetext(ls_data) 
		
		//--FECHA_INICIO
		ls_data = ""
		ls_data = String(lds_datoscont.object.fecha_inicio[1],"dd/mm/yyyy")
		if isNull(ls_data) OR ls_data= '31/12/2999' then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("FECHA_INICIO").Select 
		lole_object.Selection.typetext(ls_data) 
		
		//--FECHA_TERMINO
		ls_data = ""
		ls_data = String(lds_datoscont.object.fecha_termino[1],"dd/mm/yyyy")
		if isNull(ls_data) OR ls_data= '31/12/2999' then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("FECHA_TERMINO").Select 
		lole_object.Selection.typetext(ls_data) 
		
		//--FECHA_FINCONTR  //SED-FON-127 15.02.2023
		date ld_fecha_fin
		SELECT d.d_ffincontr2
		   into :ld_fecha_fin
		  FROM GPO_DCONTRATACIO D
		  WHERE d.N_CPROYECTO= :il_n_cproyecto
		  and d.n_estado = 1
		  ORDER BY D.N_CITEMDETP DESC OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;
		  
		ls_data = ""
		ls_data = string(ld_fecha_fin,'dd/mm/yyyy')
		if isNull(ls_data) then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("FECHA_FINCONTR").Select 
		lole_object.Selection.typetext(ls_data)
	
		//--PLAZO_EJECUCION
		ls_data = ""
		ls_data = String(lds_datoscont.object.plazo_ejecucion[1])
		if isNull(ls_data) or ls_data = "0" then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("PLAZO_EJECUCION").Select 
		lole_object.Selection.typetext(ls_data) 
		
		//--FECHA_TERMINO_REAL
		ls_data = ""
		ls_data = String(lds_datoscont.object.fecha_termino_real[1],"dd/mm/yyyy")
		if isNull(ls_data) OR ls_data = '31/12/2999' then ls_data = ""  //MCZ 23.04.19
		lole_object.ActiveDocument.Bookmarks.item("FECHA_TERMINO_REAL").Select 
		lole_object.Selection.typetext(ls_data) 
		
		//--RESOL_CONTRATO
		//INICIO SED-FON-127
		//ls_data = ""
		//ls_data = String(lds_datoscont.object.fecha_resol_contrato[1],"dd/mm/yyyy")
		//if isNull(ls_data) OR ls_data = '31/12/2999' then ls_data = ""  //MCZ 08.03.19
		//lole_object.ActiveDocument.Bookmarks.item("RESOL_CONTRATO").Select 
		//lole_object.Selection.typetext(ls_data) 
		//FIN SED-FON-127
		
		//--AVANCE FÍSICO Y PROGRAMADO
			ls_data = ""
			ls_data = "AVANCE FÍSICO" + char(10)
			ls_data = ls_data + "Programado: "
		
			if not isnull(String(lds_datoscont.object.avance_prg_fisica[1])) then
				ls_data = ls_data + String(lds_datoscont.object.avance_prg_fisica[1]) + " %"		
			end if
			ls_data = ls_data + char(10)
			ls_data = ls_data + "Ejecutado: "
			
			if not isnull(String(lds_datoscont.object.avance_eje_fisica[1])) then
				ls_data = ls_data + String(lds_datoscont.object.avance_eje_fisica[1]) + " %"
			end if
			ls_data = ls_data + char(10)+ char(10)
			
			ls_data = ls_data + "AVANCE FINANCIERO" + char(10)
			ls_data = ls_data + "Programado: "
			
			if not isnull(String(lds_datoscont.object.avance_prg_financ[1])) then
				ls_data = ls_data + String(lds_datoscont.object.avance_prg_financ[1]) + " %"
			end if
			ls_data = ls_data + char(10)
			ls_data = ls_data + "Ejecutado: "
			
			if not isnull(String(lds_datoscont.object.avance_eje_financ[1])) then
				ls_data = ls_data + String(lds_datoscont.object.avance_eje_financ[1]) + " %"
			end if
		
			if isNull(ls_data) then ls_data = ""
			lole_object.ActiveDocument.Bookmarks.item("AVANCE").Select 
			lole_object.Selection.typetext(ls_data) 

			//--RESOL_LIQUIDACIÓN
			ls_data = ""
			ls_data = String(lds_datoscont.object.resol_liq[1])
//			if isNull(ls_data) then ls_data = ""
			if isNull(ls_data) OR ls_data = '31/12/2999' then ls_data = ""  //MCZ 03.04.19
			lole_object.ActiveDocument.Bookmarks.item("RESOL_LIQ").Select 
			lole_object.Selection.typetext(ls_data)
	
	end if
	
	//--ADICIONAL
	ls_data = ""
	lds_datosampladic_act.retrieve(il_n_cproyecto, li_adicional,il_n_codfasepr,il_n_codprocpr) //--SED-FON-127  NCC - n° 1
		
	if lds_datosampladic_act.rowcount( ) > 0 then
		for li_row = 1 to lds_datosampladic_act.rowcount( )

			if not isNull(String(lds_datosampladic_act.object.c_dsegavance[li_row])) then
				ls_data = ls_data + String(lds_datosampladic_act.object.c_dsegavance[li_row])+char(13)+char(13)
			end if

		next
	end if
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("ADICIONAL").Select 
//	lole_object.Selection.typetext(ls_data)
	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	
	//--AMPLPLAZO
	ls_data = ""
	lds_datosampladic.retrieve(il_n_cproyecto, li_amplplazo)
	if lds_datosampladic.rowcount( ) > 0 then
		for li_row = 1 to lds_datosampladic.rowcount( )
			
			if not isNull(String(lds_datosampladic.object.c_dsegavance[li_row])) then
				ls_data = ls_data + String(lds_datosampladic.object.c_dsegavance[li_row]) + char(10) + char(10)
			end if

		next
	end if
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("AMP_PLAZO").Select 
//	lole_object.Selection.typetext(ls_data)
//	lole_object.Selection.typetext(WordCap(ls_data))  //MCZ 15.04.2019
	lole_object.Selection.typetext(ls_data)//SED-FON-127 08.02.2023
		
	//--SITUA_EVAL
	ls_data = ""
	lds_datosampladic.retrieve(il_n_cproyecto, li_evalamb) 
	if lds_datosampladic.rowcount( ) > 0 then
		for li_row = 1 to lds_datosampladic.rowcount( )

			if not isNull(String(lds_datosampladic.object.c_dsegavance[li_row])) then
				ls_data = ls_data + String(lds_datosampladic.object.c_dsegavance[li_row])+char(10)+char(10)
			end if

		next

		if isNull(ls_data) then ls_data = ""
		lole_object.ActiveDocument.Bookmarks.item("SITUA_EVAL").Select 
		lole_object.Selection.typetext(ls_data)
	end if
	
	//--DETALLE_ACTUAL
	Long ll_total,ll_count
	string ls_dato
	long ln_tiporesumen
	string ls_cabecera, ls_situacion,ls_cabecera_ant
	
	ll_total = idw_resumen.rowcount( )
	ls_dato=""
	lole_object.ActiveDocument.Bookmarks.item("DETALLE_ACTUAL").Select 
	for ll_count = 1 to ll_total
		if Integer(idw_resumen.object.n_check[ll_count]) = 1 then
			ls_cabecera = idw_resumen.object.tipo[ll_count]
			ls_situacion = idw_resumen.object.c_dsegavance[ll_count]
			ln_tiporesumen = idw_resumen.object.N_TIPRESUMEN[ll_count]
			
			//PINTAR CABECERA
			IF ln_tiporesumen = 1 or ln_tiporesumen = 6 or ln_tiporesumen = 7 then
				IF ls_cabecera <> ls_cabecera_ant THEN
					//ls_dato = ls_dato + ls_cabecera + char(10) +  ls_situacion + char(10)+char(10)
					ls_dato = Char(9)+Char(9)+Char(9)+ ls_cabecera + char(10)
					lole_object.Selection.Font.Bold = True
					lole_object.Selection.Font.Size = 9
//					lole_object.Selection.Font.Underline = true
					lole_object.Selection.typetext( ls_dato)
				END IF
				//PINTAR DETALLE
				IF ls_situacion <> '' OR Not Isnull(ls_situacion )  then
					//ls_dato = ls_dato + ls_situacion + char(10) + char(10)
					ls_dato = ls_situacion + char(10) + char(10)
		//			lole_object.Selection.Font.Underline = false
					lole_object.Selection.Font.Size = 8
					lole_object.Selection.Font.Bold = false
					lole_object.Selection.typetext(ls_dato)
				END IF
			END IF
		end if
			ls_cabecera_ant = ls_cabecera
	next

	//---------
	//lole_object.Selection.typetext( 'EJEMPLO')
	//--DETALLE_ACTUAL
	//---------
	//ls_data = ""
	//ls_data = ls_resumen
	//lole_object.ActiveDocument.Bookmarks.item("DETALLE_ACTUAL").Select 
	//lole_object.Selection.typetext(ls_data)
	
	
	
	//--ELABORADOR_POR
	ls_data = ""
	ls_data = ls_elaboradopor  //gs_nom_usuario
	if isNull(ls_data) then ls_data = ""
	lole_object.ActiveDocument.Bookmarks.item("ELABORADO_POR").Select 
//	lole_object.Selection.typetext(ls_data)
	lole_object.Selection.typetext(ls_data)  //MCZ 15.04.2019
		
	lole_object.ActiveDocument.Save()
	lole_object.quit(0) 
	lole_object.disconnectobject( ) 
	
	rte_resumen.insertdocument( is_pathname, true)
	sle_nombre.text = is_nombre


CATCH ( runtimeerror c2 )
	lole_object.quit(0) 
	lole_object.disconnectobject( ) 
	messagebox("Aviso","Se produjo un error al elaborar el informe. Es posible que la plantilla seleccionada no sea la correcta." + char(10) + c2.text)
	close(this)
FINALLY
	destroy lole_object 
	destroy lds_datosproy
	destroy lds_datoscomp
	destroy lds_datoscont
END TRY
end event

event key;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Key
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
IF KeyDown(27) THEN
	Close(This)
END IF
end event

event close;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Close
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

if isvalid(w_mnto_generadorinforme) then
	w_mnto_generadorinforme.event ue_buscar(0)
end if
end event

type pb_imprimir from picturebutton within w_edt_generadorinforme
integer x = 795
integer y = 12
integer width = 110
integer height = 96
integer taborder = 40
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
boolean originalsize = true
string picturename = "Print!"
alignment htextalign = right!
string powertiptext = "Imprimir"
end type

event clicked;
If Messagebox("Imprimir","¿Confirmar Operación?",Question!,YesNo!) = 1 Then
	rte_resumen.Print(1, "", FALSE, TRUE)
End If

end event

type dw_cantidad_registro from datawindow within w_edt_generadorinforme
boolean visible = false
integer x = 2295
integer y = 1392
integer width = 302
integer height = 148
integer taborder = 40
string title = "none"
string dataobject = "dw_canti_sect_regist"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type dw_cantid_sect from datawindow within w_edt_generadorinforme
boolean visible = false
integer x = 2267
integer y = 1364
integer width = 347
integer height = 172
integer taborder = 30
string title = "none"
string dataobject = "dw_cantidad_sectores"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type dw_prueba from datawindow within w_edt_generadorinforme
boolean visible = false
integer x = 2254
integer y = 1344
integer width = 375
integer height = 204
integer taborder = 20
string title = "none"
string dataobject = "dw_canti_anexo"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type sle_nombre from singlelineedit within w_edt_generadorinforme
integer x = 1664
integer y = 8
integer width = 1449
integer height = 96
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
textcase textcase = upper!
integer limit = 50
borderstyle borderstyle = stylelowered!
end type

type st_1 from statictext within w_edt_generadorinforme
integer x = 946
integer y = 20
integer width = 686
integer height = 84
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "Nombre del Documento:"
alignment alignment = right!
boolean focusrectangle = false
end type

type cb_saveas from commandbutton within w_edt_generadorinforme
integer x = 320
integer width = 457
integer height = 112
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "G&uardar como"
end type

event clicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Clicked
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String ls_path, ls_file
Integer li_rc

li_rc = GetFileSaveName ( "Seleccionar Ruta",  ls_path, ls_file, "Plantilla", "Todos los documentos(*."+is_tipo_doc+"),*."+is_tipo_doc , "",  32770)

IF li_rc = 1 THEN   
	li_rc = rte_resumen.savedocument(ls_path)
	if li_rc = -1 then
		Messagebox("Aviso","Se produjo un error al guardar el archivo en la ruta seleccionada.")
		return
	end if
	
	Messagebox("Aviso","El archivo se guardó con éxito.")
END IF

end event

type cb_grabar from commandbutton within w_edt_generadorinforme
integer width = 315
integer height = 112
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "&Grabar"
end type

event clicked;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Clicked
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/

String ls_pi_a_usucre, ls_pi_a_nomprg, ls_c_pcontratac, ls_c_ndoccomun, ls_c_asuntodoco, ls_c_ndoccomunr, ls_c_dobs, ls_po_valor_retorno, ls_po_msg_retorno
String ls_c_desfileadj, ls_c_dffileadj
Long ll_n_cproyecto, ll_n_codfasepr, ll_n_codprocpr, ll_n_tipoorigen, ll_n_ctipodocco, ll_n_ndiasreal, ll_n_ctipodoccr, ll_n_ndiasplazo, ll_n_cunidadori, ll_n_cunidaddes, ll_n_indaprdoc, ll_n_codestado, ll_po_n_citemdetp, ll_n_citemdetp, ll_file, ll_n_taccionadj, ll_po_n_numdocadj, ll_n_tipofile, ll_n_fileexiste
Integer li_pi_n_estado, li_rc
DateTime ld_d_fecgendoc, ld_d_fecrecdoc, ld_d_fecaprdoc, ld_d_ffinatedoc, ld_d_ffinaterea
blob lb_b_dfilebd //, lblb_temp
Integer li_row

Integer li_retorno
String   ls_n_citemdetp
String   ls_adjunto_destino, ls_adjunto_origen
String	   ls_ext,ls_rutaadj,ls_msg = ' ', ls_subdirectorioproyecto, ls_rutarelativaadj
String   ls_codint, ls_tipodoc, ls_tipoorigen, ls_archivo1,  ls_archivo2, ls_secuencia

ls_po_valor_retorno  = Space(5)
ls_po_msg_retorno = Space(250)

IF not isvalid(w_mnto_generadorinforme) THEN
	ROLLBACK USING SQLCA;
	Messagebox("Generador de Informe Ejecutivo","No se puede ajuntar el archivo si la ventana de generación ha sido cerrada")
	return
END IF

IF trim(sle_nombre.text) = "" THEN
	ROLLBACK USING SQLCA;
	Messagebox("Generador de Informe Ejecutivo","Debe asingar un nombre al informe ejecutivo")
	return
END IF

is_nombre = Trim(sle_nombre.text)

//PKG_USP_INS_DCTRLDOCS
ls_pi_a_usucre 		= gs_cod_usuario
ls_pi_a_nomprg 	= Upper(parent.ClassName())
li_pi_n_estado		= 1
ll_n_cproyecto		= il_n_cproyecto
ll_n_codfasepr		= il_n_codfasepr
ll_n_codprocpr		= il_n_codprocpr
ls_c_pcontratac		= " "
ll_n_tipoorigen		= 3
ll_n_ctipodocco		= il_n_ctipodocco
ls_c_ndoccomun	= " "
ls_c_asuntodoco	= "INFORME RESUMEN EJECUTIVO - " + is_fechaelab
ld_d_fecgendoc		= Datetime(idt_fechaelab) //DateTime(f_fechasis("N"))
ld_d_fecrecdoc		= DateTime("31/12/2999")
ld_d_fecaprdoc		= DateTime("31/12/2999")
ll_n_ctipodoccr		= il_n_ctipodocco
ls_c_ndoccomunr	= " "
ll_n_ndiasplazo		= 0
ld_d_ffinatedoc		= DateTime("31/12/2999")
ll_n_ndiasreal		= 0
ld_d_ffinaterea		= DateTime("31/12/2999")
ls_c_dobs			= "ELABORACIÓIN AUTOMÁTICA INFORME RESUMEN EJECUTIVO - " + is_fechaelab
ll_n_cunidadori		= 0
ll_n_cunidaddes	= 0
ll_n_indaprdoc		= 0
ll_n_codestado		= 1
ll_po_n_citemdetp	= 0
SQLCA.PKG_USP_INS_DCTRLDOCS(ls_pi_a_usucre,ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto,ll_n_codfasepr, ll_n_codprocpr, ls_c_pcontratac,ll_n_tipoorigen, ll_n_ctipodocco, ls_c_ndoccomun, ls_c_asuntodoco, ld_d_fecgendoc, ld_d_fecrecdoc, ld_d_fecaprdoc, ll_n_ctipodoccr, ls_c_ndoccomunr, ll_n_ndiasplazo, ld_d_ffinatedoc, ll_n_ndiasreal,  ld_d_ffinaterea, ls_c_dobs, ll_n_cunidadori, ll_n_cunidaddes, ll_n_indaprdoc,ll_n_codestado, ll_po_n_citemdetp, ls_po_valor_retorno, ls_po_msg_retorno)
IF SQLCA.SQLCode = -1 or Integer(ls_po_valor_retorno) < 0 THEN
	ROLLBACK USING SQLCA;
	Messagebox("Aviso","Se produjo un error al registrar los datos, PKG_USP_INS_DCTRLDOCS: " + ls_po_msg_retorno)
	Return
END IF

ls_pi_a_usucre			= gs_cod_usuario
ls_pi_a_nomprg		= Upper(parent.ClassName())
li_pi_n_estado			= 1
ll_n_cproyecto			= il_n_cproyecto
ll_n_citemdetp			= ll_po_n_citemdetp
ls_c_desfileadj			= is_nombre + "." + is_tipo_doc
ls_c_dffileadj			= is_pathname
ll_n_taccionadj			= 1

IF FileExists(ls_c_dffileadj) THEN
	FileDelete(ls_c_dffileadj)
END IF

ls_c_dffileadj = is_rutaplantilla + ls_c_desfileadj // + '\' + ls_c_desfileadj
IF FileExists(ls_c_dffileadj) THEN
	FileDelete(ls_c_dffileadj)
END IF

li_rc = rte_resumen.savedocument(ls_c_dffileadj)
IF li_rc = -1 THEN
	ROLLBACK USING SQLCA;
	Messagebox("Aviso","Se produjo un error al guardar una copia del archivo.")
	return
END IF

ll_file = fileopen(ls_c_dffileadj, streammode!)
IF ll_file <> -1 THEN                                                                                                                                                                                                                                                        
	setnull(lb_b_dfilebd)
	fileclose(ll_file)
ELSE
	ROLLBACK USING SQLCA;
	Messagebox("Aviso","Se produjo un error al abrir la copia del archivo.")
	return
END IF

ll_n_tipofile				= il_n_ctipodocco
ll_n_fileexiste			= 0

ls_po_valor_retorno	= ""
ls_po_msg_retorno	= ""
ls_po_valor_retorno  	= Space(5)
ls_po_msg_retorno 	= Space(250)

SQLCA.PKG_USP_INS_DCTRLDOCS_ADJ(ls_pi_a_usucre,ls_pi_a_nomprg, li_pi_n_estado, ll_n_cproyecto, ll_n_citemdetp, ls_c_desfileadj, ll_n_taccionadj, ls_c_dffileadj, lb_b_dfilebd, ll_n_tipofile, ll_n_fileexiste, ll_po_n_numdocadj, ls_po_valor_retorno, ls_po_msg_retorno)
IF SQLCA.SQLCode = -1 or Integer(ls_po_valor_retorno) < 0 THEN
	ROLLBACK USING SQLCA;
	Messagebox("Aviso","Se produjo un error al anexar el documento, PKG_USP_INS_DCTRLDOCS_ADJ: " + ls_po_msg_retorno)
	Return
END IF

ls_rutaadj = f_parametro(6)

IF LEN(TRIM(ls_c_dffileadj)) > 0 AND NOT IsNull(ls_c_dffileadj) THEN
	ls_adjunto_origen  = ls_c_dffileadj
	ls_ext = mid(ls_adjunto_origen,  pos(ls_adjunto_origen, '.', len(ls_adjunto_origen)-5))

	ls_codint     		= STRING(ll_n_cproyecto,"00000000;(00000000);*******;empty")
	ls_tipodoc    	= STRING(ll_n_ctipodocco,"000;(000);***;empty")
	ls_tipoorigen 	= STRING(2,"000;(000);***;empty")
	ls_n_citemdetp = STRING(ll_n_citemdetp,"000;(000);***;empty")
	ls_secuencia   	= STRING(ll_po_n_numdocadj,"000;(000);***;empty")
	ls_archivo1   	= ls_codint + ls_tipodoc + ls_tipoorigen + ls_n_citemdetp + ls_secuencia+ls_ext
	ls_subdirectorioproyecto = f_crea_carpetabase_proyecto(ll_n_cproyecto)	
	ls_archivo2   	= ls_rutaadj + ls_subdirectorioproyecto + ls_archivo1
	
	ls_adjunto_destino = ls_archivo2
	
	ls_rutarelativaadj = ls_subdirectorioproyecto + ls_archivo1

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
		Messagebox ("Control de Documentos Adjunos", "Error al copiar el fichero. " + ls_msg, StopSign!)
	ELSE
		CHOOSE CASE MID(UPPER(ls_ext),2)
			CASE 'PDF'
				ll_n_tipofile = 1
			CASE 'DOC', 'DOCX'
				ll_n_tipofile = 2
			CASE 'XLS', 'XLSX'
				ll_n_tipofile = 3
			CASE 'JPG', 'PNG', 'BMP'
				ll_n_tipofile = 4
			CASE ELSE	
				ll_n_tipofile = 5
		END CHOOSE
	END IF
END IF

UPDATE GPO_DCTRLDOCSDET
SET c_dffileadj = :ls_rutarelativaadj,
n_tipofile =  :ll_n_tipofile
WHERE n_Cproyecto = :ll_n_cproyecto 
AND n_citemdetp = :ll_n_citemdetp 
AND n_numdocadj = :ll_po_n_numdocadj 
USING SQLCA;


SetCurrentDirectoryA(gs_currentDirectory)   


IF idw_resumen.rowcount( ) > 0 THEN
	for li_row = 1 to idw_resumen.rowcount( )
		if idw_resumen.object.n_check[li_row] = 1 and idw_resumen.object.n_incuiresej[li_row] = 0 then
			
			ll_n_cproyecto = idw_resumen.object.n_cproyecto[li_row]
			ll_n_citemdetp = idw_resumen.object.n_citemdetp[li_row]
			
			update gpo_dresumavance
			     set n_incuiresej = 1
			where n_cproyecto = :ll_n_cproyecto
			    and n_citemdetp = :ll_n_citemdetp
		     using sqlca;
			 
			 if sqlca.sqlcode <> 0 then
				rollback using sqlca;
				messagebox("Aviso","Se produjo un error al registrar los resumenes como data histórico")
				return
			 end if
		end if
	next
END IF

COMMIT USING SQLCA;
Messagebox("Aviso","Se adjuntó con éxito el archivo en el repositorio de documentos adjuntos por proyecto.")


end event

type rte_resumen from richtextedit within w_edt_generadorinforme
integer y = 124
integer width = 2999
integer height = 1220
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
boolean init_hscrollbar = true
boolean init_vscrollbar = true
boolean init_rulerbar = true
boolean init_tabbar = true
boolean init_toolbar = true
boolean init_headerfooter = true
boolean init_popmenu = true
long init_leftmargin = 2
long init_topmargin = 3
long init_rightmargin = 2
long init_bottommargin = 3
borderstyle borderstyle = stylelowered!
end type

event key;/*
Autor		    : James Tomasto
Descripción / Objetivo : Evento Key
Fecha		    : 29-09-2017
--------------------------------------------------------------------------------------------------------------
Modificaciones:
Id.	Persona 	Fecha		         Descripción
--------------------------------------------------------------------------------------------------------------
jtomastoa	29-09-2017		Versión inicial
--------------------------------------------------------------------------------------------------------------
*/
IF KeyDown(27) THEN
	Close(parent)
END IF
end event

