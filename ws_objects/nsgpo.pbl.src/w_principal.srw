$PBExportHeader$w_principal.srw
$PBExportComments$Ventana principal del sistema
forward
global type w_principal from window
end type
type mdi_1 from mdiclient within w_principal
end type
end forward

global type w_principal from window
integer width = 3168
integer height = 1540
boolean titlebar = true
string title = "Ventana Principal"
string menuname = "m_principal"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowtype windowtype = mdihelp!
windowstate windowstate = maximized!
long backcolor = 67108864
string icon = "imagenes\sistemas.ico"
boolean center = true
mdi_1 mdi_1
end type
global w_principal w_principal

forward prototypes
public subroutine wf_center ()
end prototypes

public subroutine wf_center ();	// Center a window based on the screen dimensions.

environment le_env
int screenheight, screenwidth
 
/* get screen measurements */
 
GetEnvironment(le_env)
screenheight = PixelsToUnits(le_env.screenheight,YPixelsToUnits!)
screenwidth = PixelsToUnits(le_env.screenwidth,XPixelsToUnits!)
 
/* now position window */
 

This.Width	= screenwidth 
This.Height	= screenheight - 100

this.Move( (ScreenWidth - this.Width) / 2, (ScreenHeight - this.Height) / 2 )

end subroutine

on w_principal.create
if this.MenuName = "m_principal" then this.MenuID = create m_principal
this.mdi_1=create mdi_1
this.Control[]={this.mdi_1}
end on

on w_principal.destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.mdi_1)
end on

event closequery;IF MessageBox(GS_Nom_sistema,'¿Desea salir del Sistema?',Question!,YesNo!) = 1 THEN
	Return(0)
END IF
Return(1)

end event

event key;IF KeyDown(27) THEN
	Close(This)
END IF
end event

event open;Integer li_contador, li_x, li_y
environment env

This.Title = Gs_Nom_empresa + " - " + gs_version +  " - " + gs_nom_sistema  //+  " - "  + GS_nom_Usuario

// valida accesos al sistema
//f_activa_opciones_menu() //Activar para producción o desarrollo cuando ya esté integrado con WS Seguridad

//m_principal.SHOWTEXT = TRUE
//M_PRINCIPAL.ToolbarText =True 
This.Function wf_Center()
	//Opensheet(w_fondo,This,0,Layered!)
	This.SetRedraw(False)

end event

type mdi_1 from mdiclient within w_principal
long BackColor=268435456
end type

