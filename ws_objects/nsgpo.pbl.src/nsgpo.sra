$PBExportHeader$nsgpo.sra
$PBExportComments$Generated Application Object
forward
global type nsgpo from application
end type
global u_sqlca sqlca
global dynamicdescriptionarea sqlda
global dynamicstagingarea sqlsa
global error error
global message message
end forward

global variables
String gs_cod_usuario, gs_pwd_usuario, gs_nom_usuario, gs_cod_perfil, gs_nom_sistema, gs_cod_terminal, gs_version, gs_cod_sistema, gs_empresa='01', gs_nom_empresa, gs_contacto, gs_correo
Datastore gds_opciones, gds_acciones
String gs_ArrayMenuSeg[]
String gs_ArrayAccionesMenuSeg[]
String gs_wservice
String gs_ruta
String gs_cod_usuario_bd, gs_pwd_usuario_bd
String gs_fecha_version
String gs_cod_zona, gs_nom_zona
String gs_rutafileserver
String gs_currentdirectory
Integer gi_conexion_bd
Integer gi_cod_sistema
Integer gi_cod_area
Integer gi_cod_gerencia
Integer gi_cod_perfil
Long gi_num_ficha  //MCZ 20.11.18
Date gd_fecactual, gd_fechoy
Datetime gdt_fecactual, gdt_fechoy
Application ga_apl

//Variables para objetos ancestros de tipo dw
String gs_tipo_bd
Integer gi_anno_w
Integer gi_anno
boolean gb_ver_sql
datawindow gdw_activo
long gl_color_registros = 16777165
w_principal g_wMicroHelpWindow     //MDI frame window reference

String gs_window[10], gs_window_title[10] // Variables utilizadas en los TAB-Detalles del Registro del Proyecto

//Variables Propias del SCCM
String gs_flag
integer gi_admintot, gi_adminaten, gi_adminoaten, gi_adminarch, gi_diasaten  //MCZ 29.09.06
integer gi_pernanvp, gi_pernapv, gi_peraten, gi_perdiasaten, gi_prenanvp, gi_facnanvp
integer gi_prenapv, gi_facnapv, gi_preaten, gi_facaten, gi_prediasaten, gi_facdiasaten


CONSTANT ulong GENERIC_ACCESS = 268435456  //  &H10000000
CONSTANT ulong EXCLUSIVE_ACCESS = 0
CONSTANT ulong OPEN_EXISTING = 3


end variables

global type nsgpo from application
string appname = "nsgpo"
string microhelpdefault = "SISTEMA DE GESTION DE PROYECTOS Y OBRAS"
string displayname = "SISTEMA DE GESTION DE PROYECTOS Y OBRAS"
string themepath = "C:\Program Files (x86)\Appeon\PowerBuilder 19.0\IDE\theme"
string themename = "Do Not Use Themes"
boolean nativepdfvalid = false
boolean nativepdfincludecustomfont = false
string nativepdfappname = ""
long richtextedittype = 2
long richtexteditx64type = 3
long richtexteditversion = 1
string richtexteditkey = ""
string appicon = "imagenes\sistemas.ico"
string appruntimeversion = "19.2.0.2779"
end type
global nsgpo nsgpo

type prototypes
FUNCTION boolean ShowWindow( ulong winhandle,int wincommand ) Library "user32"
FUNCTION boolean BringWindowToTop(  ulong  HWND) Library "user32"
FUNCTION long FindWindowA(ulong  Winhandle, string wintitle) Library "user32" alias for "FindWindowA;Ansi"
FUNCTION boolean GetComputerNameA(ref string cname,ref long nbuf) LIBRARY "Kernel32.dll" alias for "GetComputerNameA;Ansi"
FUNCTION Long WinExec(String lpCmdLine, Long nCmdShow) Library "kernel32" Alias For "WinExec;Ansi"

//Function boolean SetCurrentDirectoryA (ref string directoryname ) library "KERNEL32.DLL"
FUNCTION ulong SetCurrentDirectoryA(ref string dirtext) library "kernel32.dll" alias for "SetCurrentDirectoryA;Ansi"
FUNCTION ulong GetCurrentDirectoryA(ulong BufferLen, ref string currentdir) LIBRARY "Kernel32.dll"  alias for "GetCurrentDirectoryA;Ansi"

FUNCTION long ShellExecuteA( long hWnd, &
REF String ls_Operation, &
REF String ls_File, &
REF String ls_Parameters, &
REF String ls_Directory, INT nShowCmd ) library 'shell32.dll' alias for "ShellExecuteW"

//FUNCTION ulong FindWindowA(ulong classname,string windowname) LIBRARY "User32.dll" alias for "FindWindowA;Ansi"

//FUNCTION boolean GetComputerNameA(ref string cname,ref long nbuf) LIBRARY "Kernel32.dll" alias for "GetComputerNameA;Ansi"

FUNCTION boolean GetUserNameA(ref string uname, ref ulong slength) LIBRARY "ADVAPI32.DLL" alias for "GetUserNameA;Ansi"

//FUNCTION ulong GetCurrentDirectoryA(ulong BufferLen, ref string currentdir) LIBRARY "Kernel32.dll" alias for "GetCurrentDirectoryA;Ansi"

//FUNCTION uint WinExec(ref string filename, uint wstyle) LIBRARY "kernel32.dll" alias for "WinExec;Ansi"

FUNCTION long mciSendStringA(string cmd, REF string rtn, long size, long wnd) LIBRARY "winmm.dll" alias for "mciSendStringA;Ansi"

FUNCTION Long CreateToolhelp32Snapshot(Long dwFlags,Long th32ProcessID) LIBRARY "KERNEL32.DLL" 
FUNCTION Long CloseHandle(Long hObject) LIBRARY "KERNEL32.DLL" 
FUNCTION Long TerminateProcess(Long hProcess,Long uExitCode) LIBRARY "KERNEL32.DLL" 
FUNCTION Long OpenProcess(Long dwDesiredAccess,Long bInheritHandle,Long dwProcessId) LIBRARY "KERNEL32.DLL" 
FUNCTION Long GetLastError() LIBRARY "KERNEL32.DLL" 
FUNCTION Boolean Process32First(Long hSnapshot,REF PROCESSENTRY32 lppe) LIBRARY "KERNEL32.DLL" 
FUNCTION Boolean Process32Next(Long hSnapshot,REF PROCESSENTRY32 lppe) LIBRARY "KERNEL32.DLL"

FUNCTION Long CreateFile(ref string lpszName, long fdwAccess, long fdwShareMode, long lpsa, &
long fdwCreate, long fdwAttrsAndFlags, long hTemplateFile) LIBRARY "Kernel32.dll" &
ALIAS FOR "CreateFileA;Ansi"

FUNCTION ulong GetFileAttributesA (ref string filename) library "KERNEL32.DLL"

end prototypes

on nsgpo.create
appname="nsgpo"
message=create message
sqlca=create u_sqlca
sqlda=create dynamicdescriptionarea
sqlsa=create dynamicstagingarea
error=create error
end on

on nsgpo.destroy
destroy(sqlca)
destroy(sqlda)
destroy(sqlsa)
destroy(error)
destroy(message)
end on

event open;///*	OBJETIVO:	Se conecta a la Base de Datos y carga la ventana de control de accesos a la base de datos y 
//la ventana de los sistemas a los cuales el	usuario tiene acceso.  */
//String ls_app_path, ls_nombreapp, ls_mensajeaux, ls_titulomod
//String ls_filepath, ls_filepathserver, ls_installpath, ls_app_install, ls_ruta
//Datetime ldt_exelocal, ldt_exeserver
//Integer li_version, li_version_local, li_rc
//Long ll_row, li_fileaux
//nvo_xap_fileInfo lnvo_finfo
//
////@JAGT INI 15/09/2017
//ulong lu_buffer
//lu_buffer = 1000
//gs_currentdirectory=space(lu_buffer)
//GetCurrentDirectoryA(lu_buffer, gs_currentdirectory)
////@JAGT FIN 15/09/2017
//
//// CADA VEZ QUE SE COMPILA DEBE CAMBIARSE DE VERSION
//li_version_local = 1
//ToolbarText =True
//
//// el cliente es sqlncli.msi 
//// Se obtienen los parámetros de conección
//
//String ls_TypeConnect, ls_fecha, ls_tipo
//date ld_fecha
//DECIMAL lde_tipo_cambio
//
//
//
Open(w_principal)
//open(w_fondo)
//gs_nom_sistema = 'SISTEMA DE GESTION DE PROYECTOS Y OBRAS'
//
//Gs_Cod_Usuario = ProfileString("ngspo.ini","Accesos_BD","ULTIMO_USUARIO","")
//Gs_empresa = ProfileString("ngspo.ini","Accesos_BD","ULTIMA_EMPRESA","")
//gs_cod_usuario_bd = ProfileString('ngspo.ini','Database','UserBD','')
//gs_pwd_usuario_bd = ProfileString('ngspo.ini','Database','ClaveBD','')
//gi_cod_sistema = integer(ProfileString('ngspo.ini','Parametros','Sistema',''))
//gs_fecha_version = "20190430" //"20180927" // "20141117"  //"20140401"  //"20110615"  //"20181217"
//ga_apl = This
//
////Conexión para validar nueva versión del sistema
//ls_TypeConnect	= ProfileString('ngspo.ini','TypeConnect','Type','') // se establece por el archivo ini a qué base de datos se conectará
//sqlca.dbms			= ProfileString('ngspo.ini','Database','DBMS','') //"SNC SQL Native Client(OLE DB)"								// DBMS
//sqlca.Autocommit	= True																	// Autocommit=False
//
//Choose case ls_TypeConnect
//	Case 'DE' 
//		sqlca.logid			= ProfileString('ngspo.ini','Database','UserBD','') // usuario de base de datos 
//		sqlca.logpass		= ProfileString('ngspo.ini','Database','ClaveBD','') // clave de base de datos
//		sqlca.servername	= ProfileString('ngspo.ini','Database','Servername','')
//		sqlca.database		= ProfileString('ngspo.ini','Database','Database','')
//		sqlca.DBParm		= ProfileString('ngspo.ini','Database','DBParm','')
//		//sqlca.DBParm		= "DATABASE='BD_GESTOR',MARS_connection='yes',StaticBind=0,DisableBind=1"		// Parametros adicionales de conexión
//	Case 'PR'
//		sqlca.logid			= ProfileString('ngspo.ini','Database','UserBD','') // usuario de base de datos
//		sqlca.logpass		= ProfileString('ngspo.ini','Database','ClaveBD','') //f_encdes('D',ProfileString('ngspo.ini','connectPR','pswdb',''))		// clave de base de datos (encriptada)
//	//	sqlca.servername	= 'S3Rv3R-sql'		// servidor	S3Rv3R-sql
//		sqlca.servername	= ProfileString('ngspo.ini','Database','Servername','')
//		sqlca.database		= ProfileString('ngspo.ini','Database','Database','')
//		sqlca.DBParm		= ProfileString('ngspo.ini','Database','DBParm','') //"DATABASE='BD_GESTOR',MARS_connection='yes',StaticBind=0,DisableBind=1"		// Parametros adicionales de conexión
//End Choose
//
//CONNECT USING SQLCA;
//
//// Verifica la conección a la BD
//IF (SQLCA.SQLCode = 0) THEN
//	gi_conexion_bd = 1
//ELSE
//	gi_conexion_bd = 0
//	MessageBox('Error',"La conección con la Base de Datos no se pudo realizar. "+sqlca.sqlerrtext+' Código: '+string(sqlca.sqlcode), stopsign! )			
//	HALT CLOSE
//END IF
//
////VALIDA LA VERSION EN LA BD
////li_version = INTEGER(ProfileString("ngspo.ini","APLICACION","VERSION",""))
//
////SELECT CONVERT(INT,TABDES_VALOR)
////INTO :LI_VERSION 
////FROM DETALLE_TABLA (NOLOCK)
////WHERE TABCOD_CODIGO = '1'  AND TABCOD_DETALLE = 1;
//
//gs_version = right('000'+string(li_version_local),3)
//
///*
//if li_version_local <> li_version then
//// actualiza version
//		//VALIDACION VERSION A ACTUALIZAR 
//		lnvo_finfo = create nvo_xap_fileInfo
//		// Ruta de la Aplicacion
//		ls_app_path=GetCurrentDirectory( )
//		IF ISNULL(ls_app_path) OR LEN(ls_app_path) = 0 THEN
//			ls_app_path=ProfileString('ngspo.ini','Aplicacion','AppPath','')	
//		END IF
//		IF ISNULL(ls_app_path) OR LEN(ls_app_path) = 0 THEN
//			ls_app_path = "C:\GESTOR"
//		END IF
//		//Verifica si debe validar la version del sistema
//		//Valida la version de la aplicacion (Fecha de Modifiacion de exe)
//		ls_installpath = ProfileString('ngspo.ini','Aplicacion','RUTAINSTALADOR','')
//		ls_app_install = ProfileString('ngspo.ini','Aplicacion','INSTALADOR','')
//		ls_app_install = ls_installpath + ls_app_install
//		
//		li_fileaux = FileOpen("EXECINSTTGN.BAT", LineMode!, Write!, Shared!, Replace! )
//		FileWrite(li_fileaux, ls_app_install)	
//		FileWrite(li_fileaux, "exit")
//		FileClose(li_fileaux)
//		
//		ls_nombreapp='GESTOR'
//		ls_filepath = ls_app_path + "\" + ls_nombreapp + ".exe"
//		ls_filepathserver = ls_installpath + ls_nombreapp + ".exe"
//			
//		lnvo_finfo.GetfileInfo(ls_filepath,ldt_exelocal)
//		lnvo_finfo.GetfileInfo(ls_filepathserver,ldt_exeserver)
//			
//		Messagebox('Hay una nueva versión del sistema!','Por favor cierre todos los módulos abiertos del sistema antes de proceder con la actualización.')
//		WinExec("EXECINSTTGN.BAT",0)
//		halt
//		return
//
//		destroy lnvo_finfo
//
//end if
//*/
//
//// Llama a la ventana para ingresar el usuario y su clave
//Open (w_coneccion_bd)
//
//// valida que sólo se ejecute una vez la ventana de conexión
//n_cst_win32sdk  lnv_sdk
//long  ll_winhandle
//string ls_ventana
//If Not IsValid( lnv_sdk ) Then
//   lnv_sdk = Create n_cst_win32sdk
//End if  
////ls_ventana = Gs_Nom_empresa + " - " + gs_version +  " - "  + GS_nom_Usuario +  " - " + gs_nom_sistema
//ls_ventana = Gs_Nom_empresa + " - " + gs_version +  " - " + gs_nom_sistema
//ll_winhandle = lnv_sdk.of_FindWindowByTitle(ls_ventana)
//
//
//If ll_winhandle > 0 Then
//   lnv_sdk.of_BringToTop( ll_winhandle )
//   lnv_sdk.of_ShowWindow( ll_winhandle )
//   destroy lnv_sdk
//   Return
//End If
//
//// Se obtiene el nombre la PC	
//Long ll_buffer
//ll_buffer = 25
//gs_cod_terminal = space(ll_buffer)
//GetComputerNameA(gs_cod_terminal, ll_buffer)
//
//// Se muestran los sistemas a los cuales el usuario tiene acceso
//IF Message.DoubleParm  = 5 THEN
//	Open(w_principal)
//	//Obtener datos de tablas SAP : INI
////	oleobject objbapicontrol
////	oleobject iole_connection
////	boolean lb_result
////	Integer li_rfc
////	String ls_applicationserver,ls_destination,ls_system,ls_systemnumber,ls_Client,ls_User,ls_Password,ls_Language
////
////	objbapicontrol = create oleobject
////	li_rfc = objbapicontrol.connecttonewobject("SAP.Functions")
////	
////	If Not isvalid(iole_connection) Then
////		  iole_connection = CREATE OLEObject
////		  iole_connection = objbapicontrol.Connection()
////	End If
////	
////	iole_connection.applicationserver = f_conexion_sgpo_sap('applicationserver')
////	iole_connection.Destination = f_conexion_sgpo_sap('destination')
////	iole_connection.System = f_conexion_sgpo_sap('system')
////	iole_connection.SystemNumber = f_conexion_sgpo_sap('systemnumber')
////	iole_connection.Client = f_conexion_sgpo_sap('client')
////	iole_connection.User = f_conexion_sgpo_sap('user')
////	iole_connection.Password = f_conexion_sgpo_sap('password')
////	iole_connection.Language = f_conexion_sgpo_sap('language')
////	iole_connection.AutoLogon = True
////
////	lb_result = iole_connection.Logon(0,True)
////	DESTROY objbapicontrol
////	DESTROY iole_connection
////		
////	IF lb_result = TRUE THEN
////		f_get_datos_sap_fmfint()
////		f_get_datos_sap_fmcit() 
////		f_get_datos_sap_z4actinv("MFN")
////		f_get_datos_sap_z4actinv("MFS")
////		f_get_datos_sap_z4actinv("FLJ")	
////		f_get_datos_sap_z4ayuda("04")
////	END IF
////	//Obtener datos de tablas SAP : FIN
//ELSE
//	HALT CLOSE
//END IF
///*
//IF Message.DoubleParm  = 5 THEN
//	SetProfileString("ngspo.ini","Accesos_BD","ULTIMO_USUARIO",Gs_Cod_Usuario)
//	SetProfileString("ngspo.ini","Accesos_BD","ULTIMA_EMPRESA",Gs_empresa)
//	
//	//se copia imagen del logo de la empresa para los reportes
//	ls_filepath = Profilestring("ngspo.ini","Imagenes","FOTOS","") +'logo'+gs_empresa + ".jpg"
//	ls_ruta ="c:\GESTOR\IMAGENES\rpt_logo.jpg"
//	li_rc = FileCopy (ls_filepath , ls_ruta, TRUE)
//
//	/*IF li_rc = -1 then
//		messagebox(gs_nom_sistema, 'Error al Abrir el archivo de origen, revisar el archivo jpg  seleccionado!')
//		return
//	ELSE
//		IF li_rc = -2 THEN
//			messagebox(gs_nom_sistema, 'Error al grabar el archivo destino en su pc, revisar permisos de la carpeta c:\GESTOR !')
//			return
//		END IF
//	END IF*/
//	// fin de imagen
//
//	Open(w_principal)	
//ELSE
//	HALT CLOSE
//END IF
//*/
//
end event

