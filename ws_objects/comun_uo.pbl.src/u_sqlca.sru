$PBExportHeader$u_sqlca.sru
$PBExportComments$User Object Transaction...
forward
global type u_sqlca from transaction
end type
end forward

global type u_sqlca from transaction
end type
global u_sqlca u_sqlca

type prototypes
 //SCCM - INI
//LINEA DE PRODUCTO
subroutine PKG_USP_INSERT_LINEA_PRODUCTO(ref long p_ncodlineaproducto, string p_vdescripcion, string p_vcodfor, integer p_nestado, string p_vrevision, string p_vaprobado, date p_dfecapro, string p_vrescre, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_INSERT_LINEA_PRODUCTO"
subroutine PKG_USP_UPDATE_LINEA_PRODUCTO(long p_ncodlineaproducto, string p_vdescripcion, string p_vcodfor, integer p_nestado, string p_vrevision, string p_vaprobado, date p_dfecapro, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_UPDATE_LINEA_PRODUCTO"
subroutine PKG_USP_DELETE_LINEA_PRODUCTO(long p_ncodlineaproducto, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_DELETE_LINEA_PRODUCTO"

//PRODUCTO
subroutine USP_PRODUCTO_INS_UPD(String p_tipo, Integer p_ncodlineaproducto, String p_vnombre, String p_vdescripcion, String p_vcodnorma, Integer p_nestado, String p_vrescre, ref Long p_ncodproducto, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_PRODUCTO_INS_UPD"
subroutine USP_ACCION_MUESTRA_ENSAYO( String p_accion, Long p_ncodlineaproducto, Long p_ncodproducto, Long p_ncodempresa, Long p_ncodlote, Long p_nperiodo, long p_ncodmuestra, long p_ncodensayo, Long p_ncodmuest_ensayo, String p_vrescre, ref String p_valor_retorno, ref String p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_ACCION_MUESTRA_ENSAYO" //@JAGT 27/07/2017

//EMPRESA
subroutine USP_EMPRESA_INS_UPD(String p_tipo, String p_vdescripcion, String p_vsiglas, Integer p_nestado, String p_vrescre, ref Long p_ncodempresa, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_EMPRESA_INS_UPD"
subroutine PKG_USP_INSERT_USUARIO_EMPRESA(long p_ncodempresa, string p_vcodusuario, integer p_nestado, string p_vrescre, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_INSERT_USUARIO_EMPRESA"
subroutine PKG_USP_UPDATE_USUARIO_EMPRESA(long p_vcodusuarioemp, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_UPDATE_USUARIO_EMPRESA"
subroutine PKG_USP_DELETE_USUARIO_EMPRESA(long p_vcodusuarioemp, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_DELETE_USUARIO_EMPRESA"

//ENSAYO
subroutine PKG_USP_INSERT_ENSAYO(ref long p_ncodensayo, string p_vdescripcion, long p_nmedida, decimal p_nreq_min, decimal p_nreq_max, string p_vreq_text, long p_nnro_orden, long p_nnro_decimal, integer p_nestado, string p_vrescre, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_INSERT_ENSAYO"
subroutine PKG_USP_UPDATE_ENSAYO(long p_ncodensayo, string p_vdescripcion, long p_nmedida,decimal p_nreq_min, decimal p_nreq_max, string p_vreq_text, long p_nnro_orden, long p_nnro_decimal, integer p_nestado, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_UPDATE_ENSAYO"
subroutine PKG_USP_DELETE_ENSAYO(long p_ncodensayo, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_DELETE_ENSAYO"

// LOTE
subroutine USP_LOTE_INS_UPD(String p_tipo, Long p_ncodlineaproducto, Long p_ncodproducto, Long p_ncodempresa, String p_vdescripcion, Integer p_nestado, DateTime p_dfec_fab_ini, DateTime p_dfec_fab_fin, DateTime p_dfec_insp_ini, DateTime p_dfec_insp_fin, Long p_ncantidad, String p_vnro_factura, DateTime p_dfecfactura, String p_vobservaciones, Long p_vinspeccionado_1, Long p_vinspeccionado_2, String p_vunidad, Long p_ncant_muestra, String p_vrescre, ref Long p_ncodlote, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_LOTE_INS_UPD"
subroutine PKG_USP_ELIMINAR_LOTE(Long p_ncodlineaproducto, Long p_ncodproducto, Long p_ncodempresa, Long p_ncodlote, DateTime p_dfeccre, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_ELIMINAR_LOTE"

//ENSAYO_PRODUCTO
subroutine PKG_USP_INSERT_ENSAYO_PRODUCTO(ref long p_ncodensprod, long p_ncodlineaproducto, long p_ncodproducto, long p_ncodensayo, integer p_nestado, string p_vrescre, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_INSERT_ENSAYO_PRODUCTO"//@JAG 27/07/2017
subroutine PKG_USP_UPDATE_ENSAYO_PRODUCTO(long p_ncodensayo_producto, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_UPDATE_ENSAYO_PRODUCTO"
subroutine PKG_USP_DELETE_ENSAYO_PRODUCTO(long p_ncodensayo_producto, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_DELETE_ENSAYO_PRODUCTO"

//NEW _ ENSAYO_PRODUCTO
subroutine PKG_USP_ASOCIAR_ENSAYO_PRODUCTO(Long p_ncodlineaproducto, Long p_ncodproducto, long p_ncodensayo, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_ASOCIAR_ENSAYO_PRODUCTO"
subroutine PKG_USP_ELIMINAR_ASOC_ENSAYO_PROD(Long p_ncodlineaproducto, Long p_ncodproducto, long p_ncodensayo, string p_vresact, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_ELIMINAR_ASOC_ENSAYO_PROD"

//REFERENCIAR PRODUCTO
subroutine PKG_USP_REFERENCIAR_PRODUCTO(long p_ncodlineaproducto, long p_ncodprodold, long p_ncodprodnew,string p_vrescre, ref string p_valor_retorno, ref string p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_REFERENCIAR_PRODUCTO"

// MUESTRA
subroutine USP_MUESTRA_INS_UPD( String p_tipo, Long p_ncodlineaproducto, Long p_ncodproducto, Long p_ncodempresa, Long p_ncodlote, Long p_nperiodo, Integer p_nestado, String p_vrescre, ref Long p_ncodmuestra, ref String p_valor_retorno, ref String p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_MUESTRA_INS_UPD"
subroutine USP_MUESTRA_ENSAYO_INS_UPD( String p_tipo, Long p_ncodlineaproducto, Long p_ncodproducto, Long p_ncodempresa, Long p_ncodlote, Long p_nperiodo, Long p_ncodmuestra, Long p_ncodensayo_producto, Long p_ncodensayo, String p_vmin_valor, String p_vmax_valor, String p_vpro_valor, Integer p_nindicador, String p_vobservaciones, Integer p_nestado, String p_vrescre, Long p_ncodmuestra_ensayo, ref String p_valor_retorno, ref String p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_MUESTRA_ENSAYO_INS_UPD"
subroutine USP_MUESTRA_DETALLE_INS_UPD( String p_tipo, Long p_ncodlineaproducto, Long p_ncodproducto, Long p_ncodempresa, Long p_ncodlote, Long p_nperiodo, Long p_ncodmuestra, Long p_ncodensayo_producto, Long p_ncodensayo, Long p_ncodmuestra_ensayo, Long p_ncodmuestra_detalle, String p_vdescripcion, String p_vmedida, String p_vtipo_col, String p_nrequisito, String p_vrequisito, Integer p_nestado, String p_vrescre, ref String p_valor_retorno, ref String p_msg_retorno) RPCFUNC ALIAS FOR "SGPO.PKG_MATERIALES.USP_MUESTRA_DETALLE_INS_UPD"
//SCCM - FIN

//CLASE DE PROYECTO
subroutine PKG_USP_INS_CLASEPROYECTO(string pi_a_usucre, date pi_a_feccre, string pi_a_nomprg, long pi_n_estado, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref long po_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_CLASEPROYECTO"
subroutine PKG_USP_UPD_CLASEPROYECTO(string pi_a_usumod, date pi_a_fecmod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, string pi_c_desclasepr, string pi_c_abrclasepr, string pi_c_normaref, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_CLASEPROYECTO"
subroutine PKG_USP_DEL_CLASEPROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_CLASEPROYECTO"

subroutine PKG_USP_INS_FASEPROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_codclasepr, string pi_c_desfasepr, long pi_n_numorden, ref long po_n_codfasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_FASEPROYECTO"
subroutine PKG_USP_UPD_FASEPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codfasepr, long pi_n_codclasepr, string pi_c_desfasepr, long pi_n_numorden, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_FASEPROYECTO"
subroutine PKG_USP_DEL_FASEPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codfasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_FASEPROYECTO"

subroutine PKG_USP_INS_PROCESOPROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_codfasepr, long pi_n_codclasepr, string pi_c_desprocpr, long pi_n_numorden, long pi_n_numordenxf, ref long po_n_codprocpr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_PROCESOPROYECTO"
subroutine PKG_USP_UPD_PROCESOPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codprocpr, long pi_n_codfasepr, long pi_n_codclasepr, string pi_c_desprocpr, long pi_n_numorden, long pi_n_numordenxf, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_PROCESOPROYECTO"
subroutine PKG_USP_DEL_PROCESOPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codprocpr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_PROCESOPROYECTO"

subroutine PKG_USP_INS_ACTIVIDADPROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_codclasepr, long pi_n_codfasepr, long pi_n_codprocpr, string pi_c_desactivpr, long pi_n_numorden, long pi_n_codtipoact, decimal pi_n_esfuerzoes, integer pi_n_reginicial, ref long po_n_codactpr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_ACTIVIDADPROYECTO"
subroutine PKG_USP_UPD_ACTIVIDADPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codactpr, long pi_n_codclasepr, long pi_n_codfasepr, long pi_n_codprocpr, string pi_c_desactivpr, long pi_n_numorden,  long pi_n_codtipoact, decimal pi_n_esfuerzoes, integer pi_n_reginicial, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_ACTIVIDADPROYECTO"
subroutine PKG_USP_DEL_ACTIVIDADPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codactpr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_ACTIVIDADPROYECTO"

subroutine PKG_USP_INS_TIPOPROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_destipopr, string pi_c_abrtipopr, ref long po_n_codtipopro, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_TIPOPROYECTO"
subroutine PKG_USP_UPD_TIPOPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipopro, string pi_c_destipopr, string pi_c_abrtipopr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_TIPOPROYECTO"
subroutine PKG_USP_DEL_TIPOPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipopro, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_TIPOPROYECTO"

subroutine PKG_USP_INS_TIPOOBRA(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_destipobra, string pi_c_abrtipobra, ref long po_n_codtipobra, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_TIPOOBRA"
subroutine PKG_USP_UPD_TIPOOBRA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipobra, string pi_c_destipobra, string pi_c_abrtipobra, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_TIPOOBRA"
subroutine PKG_USP_DEL_TIPOOBRA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipobra, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_TIPOOBRA"

subroutine PKG_USP_INS_TIPOPROGRAMAINV(string pi_a_usucre,  string pi_a_nomprg, integer pi_n_estado, string pi_c_destipprog, string pi_c_abrtipprog, ref long po_n_codtipprog, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_TIPOPROGRAMAINV"
subroutine PKG_USP_UPD_TIPOPROGRAMAINV(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipprog, string pi_c_destipprog, string pi_c_abrtipprog, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_TIPOPROGRAMAINV"
subroutine PKG_USP_DEL_TIPOPROGRAMAINV(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipprog, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_TIPOPROGRAMAINV"

subroutine PKG_USP_INS_TIPOFINANCIAMIENTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_destipofnc, string pi_c_abrtipofnc, ref long po_n_codtipofnc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_TIPOFINANCIAMIENTO"
subroutine PKG_USP_UPD_TIPOFINANCIAMIENTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipofnc, string pi_c_destipofnc, string pi_c_abrtipofnc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_TIPOFINANCIAMIENTO"
subroutine PKG_USP_DEL_TIPOFINANCIAMIENTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipofnc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_TIPOFINANCIAMIENTO"

subroutine PKG_USP_INS_ENTIDADFINANCIAMIENTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_dentfncmto, string pi_c_abrentfncm, string pi_c_ruc, string pi_c_dcontacto, string pi_c_demailcont, integer pi_n_fconvenio, ref long po_n_centfncmto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_ENTIDADFINANCIAMIENTO"
subroutine PKG_USP_UPD_ENTIDADFINANCIAMIENTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_centfncmto, string pi_c_dentfncmto, string pi_c_abrentfncm, string pi_c_ruc, string pi_c_dcontacto, string pi_c_demailcont, integer pi_n_fconvenio, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_ENTIDADFINANCIAMIENTO"
subroutine PKG_USP_DEL_ENTIDADFINANCIAMIENTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_centfncmto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_ENTIDADFINANCIAMIENTO"

subroutine PKG_USP_INS_ESTADOPROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_destadopry, string pi_c_abreviatur, ref long po_n_cestadopry, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_ESTADOPROYECTO"
subroutine PKG_USP_UPD_ESTADOPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cestadopry, string pi_c_destadopry, string pi_c_abreviatur, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_ESTADOPROYECTO"
subroutine PKG_USP_DEL_ESTADOPROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cestadopry, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_ESTADOPROYECTO"

//SED-FON-127 PKG_USP_INS_PROYECTO ll_ordensap,  docfasetec
subroutine PKG_USP_INS_PROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_abreviatur, string pi_c_dproyecto, string pi_c_djustifica, string pi_c_dresumenp, string pi_c_dobs, string pi_c_cproyecto, long pi_n_nprioridad, long pi_n_codclasepr, string pi_c_cproyecto2, double pi_n_costoestim, long pi_n_cestadopry, long pi_n_itfinext, long pi_n_codarea, long pi_n_codtipopro, long pi_n_unidadform, long pi_n_unidadejec, long pi_n_cnormaprio, long pi_n_codtipobra, long pi_n_codtipprog, long pi_n_ippmo, long pi_n_ippmi, long pi_n_iconvemvcs,  long pi_n_codequipo, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_csituacion, long pi_n_igpotarifa, string pi_c_cgpotarifa, date pi_d_finicioest, date pi_d_ffinest, long pi_n_jornadaest, string pi_c_dobjetivog, long pi_n_codproysap, long pi_n_aniosap, double pi_n_pppssanmto, double pi_n_pppsaguasu, double pi_n_pppsmonito, double pi_n_pppsgestio, string pi_c_codigopmo, double pi_n_avanceesti, double pi_n_avancereal,  double pi_n_avancepf, double pi_n_avanceef, double pi_n_avancepi, double pi_n_avanceei, string pi_c_dalias, long pi_n_pdirectae, long pi_n_pindirecte, long pi_n_ptotalest, string pi_c_ddesestima,long pi_c_ordensap , long pi_n_docfasetec ,ref long po_n_cproyecto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_PROYECTO" 
subroutine PKG_USP_UPD_PROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, string pi_c_abreviatur, string pi_c_dproyecto, string pi_c_djustifica, string pi_c_dresumenp, string pi_c_dobs, string pi_c_cproyecto, long pi_n_nprioridad, long pi_n_codclasepr, string pi_c_cproyecto2, double pi_n_costoestim, long pi_n_cestadopry, long pi_n_itfinext, long pi_n_codarea, long pi_n_codtipopro, long pi_n_unidadform, long pi_n_unidadejec, long pi_n_cnormaprio, long pi_n_codtipobra, long pi_n_codtipprog, long pi_n_ippmo, long pi_n_ippmi, long pi_n_iconvemvcs, long pi_n_codequipo, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_csituacion, long pi_n_igpotarifa, string pi_c_cgpotarifa, date pi_d_finicioest, date pi_d_ffinest, long pi_n_jornadaest, string pi_c_dobjetivog, long pi_n_codproysap, long pi_n_aniosap, double pi_n_pppssanmto, double pi_n_pppsaguasu, double pi_n_pppsmonito, double pi_n_pppsgestio, string pi_c_codigopmo, double pi_n_avanceesti, double pi_n_avancereal, double pi_n_avancepf, double pi_n_avanceef, double pi_n_avancepi, double pi_n_avanceei, string pi_c_dalias, long pi_n_pdirectae, long pi_n_pindirecte, long pi_n_ptotalest, string pi_c_ddesestima, long pi_c_ordensap, long pi_n_docfasetec ,ref string po_valor_retorno,  ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_PROYECTO"
subroutine PKG_USP_DEL_PROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_PROYECTO"
	//Detalle de Actividades
	subroutine PKG_USP_INS_DETACTIV_PROYECTO(string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codactpr, double pi_n_duracione, double pi_n_trabajoe, datetime pi_d_finicioe , datetime pi_d_ffine, string pi_c_npredeceso, double pi_n_duracionr, double pi_n_trabajor, datetime pi_d_finicior, datetime pi_d_ffinr, long pi_n_cunidad, long pi_n_codarea, long pi_n_codrecurso, double pi_n_avanceesti, double pi_n_avancereal, integer pi_n_codestado, string pi_c_dobs, double pi_n_costoestim, double pi_n_costoreal, long pi_n_lineabase, long pi_n_incencpce, long pi_n_incencpcr, ref long po_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETACTIV_PROYECTO"
	subroutine PKG_USP_UPD_DETACTIV_PROYECTO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, long pi_n_citemdetp, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codactpr, double pi_n_duracione, double pi_n_trabajoe, datetime pi_d_finicioe , datetime pi_d_ffine, string pi_c_npredeceso, double pi_n_duracionr, double pi_n_trabajor, datetime pi_d_finicior, datetime pi_d_ffinr, long pi_n_cunidad, long pi_n_codarea, long pi_n_codrecurso, double pi_n_avanceesti, double pi_n_avancereal, integer pi_n_codestado, string pi_c_dobs, double pi_n_costoestim, double pi_n_costoreal, long pi_n_lineabase, datetime pi_d_flineabase, long pi_n_incencpce, long pi_n_incencpcr, ref string po_valor_retorno,  ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETACTIV_PROYECTO"
	subroutine PKG_USP_DEL_DETACTIV_PROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETACTIV_PROYECTO" 
	//DETALLE DE poblaciones Beneficiada
	subroutine PKG_USP_INS_DETPOBLAF_PROYECTO( string pi_a_usucre, string pi_a_nomprg, long  pi_n_cproyecto,long   pi_n_codfasepr, long pi_n_codprocpr,long  pi_n_cdistrito, long  pi_n_clocalidad, long pi_n_csector, long pi_n_csectorhid, long pi_n_pdirectae,long  pi_n_pindirecte, long pi_n_ptotalest, long pi_n_pdirectar, long pi_n_pindirectr, long pi_n_ptotalreal, string pi_c_dobs, long pi_n_depto, long pi_n_provincia, ref long  po_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETPOBLAF_PROYECTO"
    subroutine PKG_USP_UPD_DETPOBLAF_PROYECTO(string pi_a_usumod, string pi_a_nomprg,integer pi_n_estado, long pi_n_cproyecto, long  pi_n_citemdetp,long pi_n_codfasepr, long pi_n_codprocpr,long pi_n_cdistrito, long pi_n_clocalidad, long pi_n_csector, long pi_n_csectorhid, long pi_n_pdirectae, long pi_n_pindirecte, long pi_n_ptotalest, long pi_n_pdirectar, long pi_n_pindirectr, long pi_n_ptotalreal, string pi_c_dobs, long pi_n_depto, long pi_n_provincia, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETPOBLAF_PROYECTO"
	subroutine PKG_USP_DEL_DETPOBLAF_PROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETPOBLAF_PROYECTO"
	subroutine PKG_USP_DEL_DETPOBLAF_PROYECTO_SEC(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_depto, long pi_n_provincia, long pi_n_distrito, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETPOBLAF_PROYECTO_SEC"
	// Detalle Meta Físicas
	subroutine PKG_USP_INS_DETTECNICO_PROYECTO( string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto,long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_componente, long pi_n_unidadmedi, long pi_n_unidadmed2, double pi_n_numcomponr, double pi_n_cantidadr, string pi_c_dobs, double pi_n_cantidade, ref long  po_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETTECNICO_PROYECTO"
    subroutine PKG_USP_UPD_DETTECNICO_PROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long  pi_n_citemdetp, long pi_n_componente, long pi_n_unidadmedi, long pi_n_unidadmed2, double pi_n_numcomponr, double pi_n_cantidadr, string pi_c_dobs, double pi_n_cantidade, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETTECNICO_PROYECTO"
	subroutine PKG_USP_DEL_DETTECNICO_PROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETTECNICO_PROYECTO"
	// Detalle Financiamiento
	subroutine PKG_USP_INS_DETFINANCMTO_PROYECTO( string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codtipofnc, long pi_n_centfncmto, long pi_n_codmoneda, double pi_n_tasacambio, double pi_n_tasaintere, double pi_n_importefin, ref long  po_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETFINANCMTO_PROYECTO"
    subroutine PKG_USP_UPD_DETFINANCMTO_PROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, long pi_n_citemdetp, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codtipofnc, long pi_n_centfncmto, long pi_n_codmoneda, double pi_n_tasacambio, double pi_n_tasaintere, double pi_n_importefin, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETFINANCMTO_PROYECTO"
	subroutine PKG_USP_DEL_DETFINANCMTO_PROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETFINANCMTO_PROYECTO"	
	// Estado del Detalle de la Situación
     subroutine PKG_USP_INS_DETSITUACION_PROYECTO(string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_csituacion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETSITUACION_PROYECTO"
	subroutine PKG_USP_UPD_DETSITUA_PROY_ESTAD_SI(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, long pi_n_codestado, string pi_c_dobs, string pi_c_dobs2, datetime pi_d_faprueba, datetime pi_d_fsupervisa, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETSITUA_PROY_ESTAD_SI"    					     
	 // Estado del Detalle del Equipo
     subroutine PKG_USP_INS_DETETAPAS_PROYECTO(string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_unidadresp, long pi_n_codequipor, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETETAPAS_PROYECTO"
	subroutine PKG_USP_UPD_DETETAPAS_PROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, double pi_n_avanceesti, double pi_n_avancereal, long pi_n_cestadoeta, datetime pi_d_finiresp, datetime pi_d_ffinresp, string pi_c_dobs, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETETAPAS_PROYECTO"
	// Detalle Convenios			
	subroutine PKG_USP_INS_DETCONVENIO_PROYECTO( string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_centfncmto, string pi_c_pcontratac, string pi_c_nconvenio, double pi_n_montoconve, string pi_c_referencia, string pi_c_objetivo, datetime pi_d_ffirmaconv, long pi_n_estadoconv, ref long  po_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETCONVENIO_PROYECTO"
    subroutine PKG_USP_UPD_DETCONVENIO_PROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, long pi_n_citemdetp, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_centfncmto, string pi_c_pcontratac, string pi_c_nconvenio, double pi_n_montoconve, string pi_c_referencia, string pi_c_objetivo, datetime pi_d_ffirmaconv, long pi_n_estadoconv, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETCONVENIO_PROYECTO"
	subroutine PKG_USP_DEL_DETCONVENIO_PROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETCONVENIO_PROYECTO"	
	// Detalle Convenios	- SEGUIMIENTO		
	subroutine PKG_USP_INS_DETCONVENIO_SEG_PROYEC( string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, datetime pi_d_sgmntoconv, string pi_c_estadoconv, double pi_n_imputiliza, double pi_n_impdevuelt, ref long  po_n_estadoconv, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETCONVENIO_SEG_PROYEC"
    subroutine PKG_USP_UPD_DETCONVENIO_SEG_PROYEC(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, long pi_n_citemdetp, long pi_n_estadoconv, datetime pi_d_sgmntoconv, string pi_c_estadoconv, double pi_n_imputiliza, double pi_n_impdevuelt, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETCONVENIO_SEG_PROYEC"
	subroutine PKG_USP_DEL_DETCONVENIO_SEG_PROYEC(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETCONVENIO_SEG_PROYEC"	
	// Detalle Contratos			
	subroutine PKG_USP_INS_DETCONTRATA_PROYECTO( string pi_a_usucre, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codmoneda, datetime pi_d_ffirmacont, long pi_n_plazoejecu, datetime pi_d_finicontra, datetime pi_d_ffincontra, string pi_c_ncontrato, double pi_n_montototal, datetime pi_d_ffinestim, datetime pi_d_ffinreal, double pi_n_costopsis, long pi_n_plazoadic1, datetime pi_d_ffincontr2, double pi_n_costoadic, string pi_c_dresolcont, datetime pi_d_fresolcont, double pi_n_avancepf, double pi_n_avanceef, double pi_n_avancepi, double pi_n_avanceei, double pi_n_cconvenio, ref long  po_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_INS_DETCONTRATA_PROYECTO"
    subroutine PKG_USP_UPD_DETCONTRATA_PROYECTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, long pi_n_citemdetp, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codmoneda, datetime pi_d_ffirmacont, long pi_n_plazoejecu, datetime pi_d_finicontra, datetime pi_d_ffincontra, string pi_c_ncontrato, double pi_n_montototal, datetime pi_d_ffinestim, datetime pi_d_ffinreal, double pi_n_costopsis, long pi_n_plazoadic1, datetime pi_d_ffincontr2, double pi_n_costoadic, string pi_c_dresolcont, datetime pi_d_fresolcont, double pi_n_avancepf, double pi_n_avanceef, double pi_n_avancepi, double pi_n_avanceei, double pi_n_cconvenio, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_DETCONTRATA_PROYECTO"
	subroutine PKG_USP_DEL_DETCONTRATA_PROYECTO(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_DEL_DETCONTRATA_PROYECTO"	
	
subroutine PKG_USP_VAL_INTEGRIDAD_REFERENCIAL(string pi_c_tabla, string pi_c_columna, long pi_n_dato, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_VAL_INTEGRIDAD_REFERENCIAL"
subroutine PKG_USP_VAL_INTEG_REF(string pi_c_tabla, string pi_c_pricol, string pi_c_segcol, long pi_n_pridato, long pi_n_segdato, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_VAL_INTEG_REF"

subroutine PKG_USP_SEL_COSTOINFORMEXPROYECTO(long pi_n_cproyecto, long pi_n_codclasepr, long pi_n_codfasepr, long pi_n_codprocpr, ref decimal po_costo_informe, ref string po_descripcion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_SEL_COSTOINFORMEXPROYECTO"

//Calcular y Actualizar Porcentajes para el proyecto según modificación en la ventana de Edición de Detalle de Actividades
subroutine PKG_USP_CALCULAR_PORCENTAJE_PROY(string pi_a_usumod, string pi_a_nomprg, long pi_n_cproyecto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_CALCULAR_PORCENTAJE_PROY"

//-----------------------------------------------------------------
subroutine PKG_USP_INS_ROLES(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado, string pi_c_desrol,long pi_n_cnivel, ref long po_n_codrol, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_ROLES"
subroutine PKG_USP_UPD_ROLES(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codrol, string pi_c_desrol, long pi_n_cnivel,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_ROLES"
subroutine PKG_USP_DEL_ROLES(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codrol, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_ROLES"

subroutine PKG_USP_INS_RECURSOS(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado, long pi_n_tiprecurso,long pi_n_interexter,long pi_n_codarea,long pi_n_numficha,string pi_c_drecurso,string pi_c_ruc,string pi_c_dni,string pi_c_colegiatur,long pi_n_cprofesion,ref long po_n_codrecurso, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_RECURSOS"
subroutine PKG_USP_UPD_RECURSOS(string pi_a_usumod,  string pi_a_nomprg, long pi_n_estado,long pi_n_codrecurso,long pi_n_tiprecurso,long pi_n_interexter,long pi_n_codarea,long pi_n_numficha,string pi_c_drecurso,string pi_c_ruc,string pi_c_dni,string pi_c_colegiatur,long pi_n_cprofesion,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_RECURSOS"
subroutine PKG_USP_DEL_RECURSOS(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_codrecurso, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_RECURSOS"

subroutine PKG_USP_INS_TIPODOCCOMUN(string pi_a_usucre,  string pi_a_nomprg, long pi_n_estado, string pi_c_dtipodocco,long pi_n_fplantilla, long pi_n_fctrlnumer, long pi_n_ndatosseg, string pi_c_subcarpeta, ref long po_n_ctipodocco, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_TIPODOCCOMUN"
subroutine PKG_USP_UPD_TIPODOCCOMUN(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_ctipodocco, string pi_c_dtipodocco, long pi_n_fplantilla, long pi_n_fctrlnumer, long pi_n_ndatosseg, string pi_c_subcarpeta, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_TIPODOCCOMUN"
subroutine PKG_USP_DEL_TIPODOCCOMUN(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_ctipodocco, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_TIPODOCCOMUN"

subroutine PKG_USP_INS_PARAMXTDCYA(string pi_a_usucre,  string pi_a_nomprg, long pi_n_estado,long pi_n_codcentro,long pi_n_codarea,string pi_c_ddirecarea,string pi_c_nfirmantea,string pi_c_cfirmantea,string pi_c_referencia,string pi_c_firmafmnte, ref long po_n_n_cparamxtda, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_PARAMXTDCYA"
subroutine PKG_USP_UPD_PARAMXTDCYA(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long ll_pi_n_cparamxtda , long ll_pi_n_codcentro , long ll_pi_n_codarea ,string ls_pi_c_ddirecarea ,string ls_pi_c_nfirmantea ,string ls_pi_c_cfirmantea ,string ls_pi_c_referencia ,string ls_pi_c_firmafmnte, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_PARAMXTDCYA"
subroutine PKG_USP_DEL_PARAMXTDCYA(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_cparamxtda, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_PARAMXTDCYA"

//TIPO ENTREGABLE
subroutine PKG_USP_INS_TIPOENTREGA(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_tentregabl, string pi_c_abreviatur, ref long po_n_tentregabl, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_TIPOENTREGA"
subroutine PKG_USP_UPD_TIPOENTREGA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_tentregabl, string pi_c_tentregabl, string pi_c_abreviatur, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_TIPOENTREGA"
subroutine PKG_USP_DEL_TIPOENTREGA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_tentregabl, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_TIPOENTREGA"

subroutine PKG_USP_INS_CONCEPTOINEG(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado, string pi_c_dconcepto,long pi_n_codclasepr ,long pi_n_codfasepr ,long pi_n_codprocpr,long pi_n_nivel ,long pi_n_estotal,long pi_n_tipoafecto ,string pi_c_codsap,ref long po_n_cconcepto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_CONCEPTOINEG"
subroutine PKG_USP_UPD_CONCEPTOINEG(string pi_a_usumod,  string pi_a_nomprg, long pi_n_estado, long pi_n_cconcepto , string pi_c_dconcepto,long pi_n_codclasepr,long pi_n_codfasepr,long pi_n_codprocpr,long pi_n_nivel,long pi_n_estotal,long pi_n_tipoafecto,string pi_c_codsap, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_CONCEPTOINEG"
subroutine PKG_USP_DEL_CONCEPTOINEG(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado,long pi_n_cconcepto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_CONCEPTOINEG"

subroutine PKG_USP_INS_SITUACIONPRY(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado,long pi_n_codclasepr,long pi_n_codfasepr,long pi_n_codprocpr,string pi_c_dsituacion,string pi_c_abreviatur,long pi_n_numorden, ref long po_n_csituacion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_SITUACIONPRY"
subroutine PKG_USP_UPD_SITUACIONPRY(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_csituacion,long pi_n_codclasepr,long pi_n_codfasepr,long pi_n_codprocpr,string pi_c_dsituacion,string pi_c_abreviatur,long pi_n_numorden, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_SITUACIONPRY"
subroutine PKG_USP_DEL_SITUACIONPRY(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_csituacion , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_SITUACIONPRY"

//PARAMETROS
subroutine PKG_USP_INS_PARAMETROS(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_parampadre, string pi_c_dparametro, string pi_c_abreviatur, string pi_c_valor, long pi_n_valor, ref long po_n_cparametro, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_PARAMETROS"
subroutine PKG_USP_UPD_PARAMETROS(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cparametro, long pi_n_parampadre, string pi_c_dparametro, string pi_c_abreviatur, string pi_c_valor, long pi_n_valor, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_PARAMETROS"
subroutine PKG_USP_DEL_PARAMETROS(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cparametro, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_PARAMETROS"

subroutine PKG_USP_INS_UNIDADES(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado,long pi_n_centidad,long pi_n_codarea,string pi_c_dunidad,string pi_c_abreviatur,string pi_c_ntelefono,string pi_c_nanexos,string pi_c_dcontacto,string pi_c_demailcont,long pi_n_fformula,long pi_n_fejecuta     , ref long po_n_csituacion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_UNIDADES"
subroutine PKG_USP_UPD_UNIDADES(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cunidad,long pi_n_centidad,long pi_n_codarea,string pi_c_dunidad,string pi_c_abreviatur,string pi_c_ntelefono,string pi_c_nanexos,string pi_c_dcontacto,string pi_c_demailcont,long pi_n_fformula,long pi_n_fejecuta    , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_UNIDADES"
subroutine PKG_USP_DEL_UNIDADES(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_cunidad , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_UNIDADES"

subroutine PKG_USP_INS_ENTIDADES(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado,string pi_c_dentidad ,string pi_c_abreviatur,long pi_n_interexter , ref long po_n_csituacion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_ENTIDADES"
subroutine PKG_USP_UPD_ENTIDADES(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_centidad  ,string pi_c_dentidad ,string pi_c_abreviatur, long pi_n_interexter, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_ENTIDADES"
subroutine PKG_USP_DEL_ENTIDADES(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_centidad , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_ENTIDADES"


subroutine PKG_USP_INS_TCOMPONENTEP(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado, string ls_pi_c_componente, string ls_pi_c_abreviatur,long ll_pi_n_tservicio,long ll_pi_n_numvalores,long ll_pi_n_visualiza, ref long po_n_componente, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_TCOMPONENTEP"
subroutine PKG_USP_UPD_TCOMPONENTEP(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado,  long ll_pi_n_componente, string ls_pi_c_componente, string ls_pi_c_abreviatur,long ll_pi_n_tservicio,long ll_pi_n_numvalores,long ll_pi_n_visualiza, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_TCOMPONENTEP"
subroutine PKG_USP_DEL_TCOMPONENTEP(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_componente , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_TCOMPONENTEP"

//ENTREGABLE X ACTIVIDAD
subroutine PKG_USP_INS_ENTREGABLEXA(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_codclasepr, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codactpr, long pi_n_tentregabl, string pi_c_entregable, ref long po_n_entregable, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_ENTREGABLEXA"
subroutine PKG_USP_UPD_ENTREGABLEXA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_entregable, long pi_n_codclasepr, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_codactpr, long pi_n_tentregabl, string pi_c_entregable, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_ENTREGABLEXA"
subroutine PKG_USP_DEL_ENTREGABLEXA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_entregable, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_ENTREGABLEXA"

subroutine PKG_USP_INS_PLANTILLATDC(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_ctipodocco, string pi_c_dplantilla, string pi_c_durlplanti, long pi_n_ctipofile ,blob lblb_archivo ,ref long po_n_cplantilla, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_PLANTILLATDC"
subroutine PKG_USP_UPD_PLANTILLATDC(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado,long pi_n_cplantilla, long pi_n_ctipodocco, string pi_c_dplantilla, string pi_c_durlplanti, long pi_n_ctipofile ,blob lblb_archivo, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_PLANTILLATDC"
subroutine PKG_USP_DEL_PLANTILLATDC(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cplantilla, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_PLANTILLATDC"

//PROVEEDORES
subroutine PKG_USP_INS_PROVEEDORES(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_cprovpadre, integer pi_n_tippersona, string pi_c_dproveedor, string pi_c_ruc, string pi_c_directorio, string pi_c_gerente, string pi_c_dreplegal1, string pi_c_dreplegal2, string pi_c_dreplegal3, string pi_c_dcontacto, &
string pi_c_direccion1, string pi_c_direccion2, string pi_c_ntelefono1, string pi_c_ntelefono2, string pi_c_demail1, string pi_c_demail2, string pi_c_durlweb, ref long po_n_cproveedor, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_PROVEEDORES"
subroutine PKG_USP_UPD_PROVEEDORES(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproveedor, long pi_n_cprovpadre, integer pi_n_tippersona, string pi_c_dproveedor, string pi_c_ruc, string pi_c_directorio, string pi_c_gerente, string pi_c_dreplegal1, string pi_c_dreplegal2, string pi_c_dreplegal3, string pi_c_dcontacto, &
string pi_c_direccion1, string pi_c_direccion2, string pi_c_ntelefono1, string pi_c_ntelefono2, string pi_c_demail1, string pi_c_demail2, string pi_c_durlweb, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_PROVEEDORES"
subroutine PKG_USP_DEL_PROVEEDORES(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproveedor, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_PROVEEDORES"

//ESTRUCTURA DE COSTOS
subroutine PKG_USP_INS_PESTRCOSTOS(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_dpeecc, string pi_c_abreviatur, long pi_n_codclasepr, ref long po_n_codpeecc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_PESTRCOSTOS"
subroutine PKG_USP_UPD_PESTRCOSTOS(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codpeecc, string pi_c_dpeecc, string pi_c_abreviatur, long pi_n_codclasepr, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_PESTRCOSTOS"
subroutine PKG_USP_DEL_PESTRCOSTOS(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codpeecc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_PESTRCOSTOS"
 
//DETALLE ESTRUCTURA DE COSTOS
subroutine PKG_USP_COUNT_PESTRCOSTOSD_BYID(long pi_n_codpeecc, ref long po_n_count, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_COUNT_PESTRCOSTOSD_BYID"
subroutine PKG_USP_INS_PESTRCOSTOSD(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_codpeecc, long pi_n_cconcepto, ref long po_n_citempeecc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_PESTRCOSTOSD"
subroutine PKG_USP_UPD_PESTRCOSTOSD(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codpeecc, long pi_n_citempeecc, long pi_n_cconcepto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_PESTRCOSTOSD"
subroutine PKG_USP_DEL_PESTRCOSTOSD(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codpeecc, long pi_n_citempeecc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_PESTRCOSTOSD"
subroutine PKG_USP_DEL_PESTRCOSTOSD_ALL(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codpeecc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_PESTRCOSTOSD_ALL"

//NORMAS PRIORIZADAS
subroutine PKG_USP_INS_NORMPRIORIZA(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_dnormaprio, string pi_c_abreviatur, string pi_c_durlnorma, ref long po_n_cnormaprio, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_NORMPRIORIZA"
subroutine PKG_USP_UPD_NORMPRIORIZA(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_cnormaprio, string pi_c_dnormaprio, string pi_c_abreviatur, string pi_c_durlnorma, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_NORMPRIORIZA"
subroutine PKG_USP_DEL_NORMPRIORIZA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cnormaprio, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_NORMPRIORIZA"

//PERIODO
subroutine PKG_USP_INS_PERIODO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, integer pi_n_tipopmo, string pi_c_dscpmo, string pi_c_dobs, string pi_c_resolaprob, long pi_n_aniopmoini, long pi_n_aniopmofin, integer pi_n_indcopia, date pi_d_feciniciov, &
date pi_d_fecfinv, integer pi_n_codestadov, date pi_d_fecinicio, date pi_d_fecfin, Integer pi_n_tipopmo_cop, Long pi_n_aniopmo_cop, Integer pi_n_codversion_cop, &
ref long po_n_aniopmo, ref integer po_n_codversion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_PERIODO"

subroutine PKG_USP_UPD_PERIODO(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, integer pi_n_tipopmo, long po_n_aniopmo, integer po_n_codversion, string pi_c_dscpmo, string pi_c_dobs, string pi_c_resolaprob, long pi_n_aniopmoini, long pi_n_aniopmofin, integer pi_n_indcopia, date pi_d_feciniciov, date pi_d_fecfinv, integer pi_n_codestadov, &
date pi_d_fecinicio, date pi_d_fecfin, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_PERIODO"
subroutine PKG_USP_DEL_PERIODO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, integer pi_n_tipopmo, long po_n_aniopmo, integer po_n_codversion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_PERIODO"
subroutine PKG_USP_VERSION_ANIO(integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, ref Long po_n_aniopmoini, ref Long po_n_aniopmofin, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_VERSION_ANIO"

//DETALLE DE RECURSOS
subroutine PKG_USP_INS_DETRECURSOS(string pi_a_usucre, datetime PI_A_FECCRE,string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO ,ref  long PO_N_CITEMDETP , long PI_N_CODRECURSO,long PI_N_CODROL,double PI_N_PCTJEDEDIC,string PI_C_DOBS,datetime PI_D_FINIASIGNA,datetime PI_D_FFINASIGNA ,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETRECURSOS"
subroutine PKG_USP_UPD_DETRECURSOS(string pi_a_usumod, datetime PI_A_FECMOD,string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO ,  long PI_N_CITEMDETP , long PI_N_CODRECURSO,long PI_N_CODROL,double PI_N_PCTJEDEDIC,string PI_C_DOBS,datetime PI_D_FINIASIGNA,datetime PI_D_FFINASIGNA , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETRECURSOS"
subroutine PKG_USP_DEL_DETRECURSO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETRECURSOS"
subroutine PKG_USP_DEL_DETRECURSO2(string pi_a_usumod, string pi_a_nomprg, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETRECURSOS2"


//DETALLE DE CONTRATACIONES
subroutine PKG_USP_INS_DETCONTRATA(String PI_A_USUCRE ,  datetime PI_A_FECCRE , String PI_A_USUMOD , datetime PI_A_FECMOD , String PI_A_NOMPRG , integer PI_N_ESTADO ,long  PI_N_CPROYECTO ,ref long PI_N_CITEMDETP  , long PI_N_CODFASEPR ,&
  long PI_N_CODPROCPR , string PI_C_PCONTRATAC , string PI_C_DCONTRATAC , datetime PI_D_FREMITEELC , long PI_N_COPERELC ,string  PI_C_COMITETITU , string PI_C_COMITESUPL , long PI_N_VALORESTIM ,long   PI_N_PLAZOESTIM ,  datetime PI_D_FCONVOCATO ,&
  datetime PI_D_FIREGPARTI , datetime PI_D_FFREGPARTI , datetime PI_D_FIFCONSOBS , datetime PI_D_FFFCONSOBS , datetime PI_D_FRPCONSOBS , datetime PI_D_FINTEBASES ,datetime  PI_D_FPROFERTAS , datetime PI_D_FIEVOFERTA , datetime PI_D_FFEVOFERTA , datetime PI_D_FBUENAPRO ,&
  long PI_N_COORDINADO , string  PI_C_POSTORADJU , long PI_N_CODMONEDA ,double  PI_N_VALORADJUD ,datetime  PI_D_FBUENAPROC ,  datetime PI_D_FFIRMACONT ,long  PI_N_PLAZOEJECU ,  datetime PI_D_FINICONTRA ,  datetime PI_D_FFINCONTRA , string PI_C_NCONTRATO ,&
  string PI_C_NCONTRATOM , string  PI_C_NCONTRATOA ,  long PI_N_CPROVEEDOR ,  string PI_C_SUPERVISOR ,  long PI_N_PLAZOADIC1 , datetime PI_D_FFINCONTR2 , double  PI_N_COSTOADIC , double  PI_N_DEDUCTIVOV , double PI_N_MONTOTOTAL , datetime PI_D_FFINESTIM ,&
  datetime PI_D_FFINREAL , datetime  PI_D_FRECEPCION , datetime  PI_D_FLIQUIDACI , datetime PI_D_FRESOLCONT , string PI_C_DRESOLCONT , double PI_N_AVANCEPF ,double PI_N_AVANCEPI ,double PI_N_AVANCEEF ,double PI_N_AVANCEEI , double pi_n_cconvenio, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETCONTRATA"

subroutine PKG_USP_UPD_DETCONTRATA(String PI_A_USUCRE ,  datetime PI_A_FECCRE , String PI_A_USUMOD , datetime PI_A_FECMOD , String PI_A_NOMPRG , integer PI_N_ESTADO ,long  PI_N_CPROYECTO , long PI_N_CITEMDETP  , long PI_N_CODFASEPR ,&
  long PI_N_CODPROCPR , string PI_C_PCONTRATAC , string PI_C_DCONTRATAC , datetime PI_D_FREMITEELC , long PI_N_COPERELC ,string  PI_C_COMITETITU , string PI_C_COMITESUPL , long PI_N_VALORESTIM ,long   PI_N_PLAZOESTIM ,  datetime PI_D_FCONVOCATO ,&
  datetime PI_D_FIREGPARTI , datetime PI_D_FFREGPARTI , datetime PI_D_FIFCONSOBS , datetime PI_D_FFFCONSOBS , datetime PI_D_FRPCONSOBS , datetime PI_D_FINTEBASES ,datetime  PI_D_FPROFERTAS , datetime PI_D_FIEVOFERTA , datetime PI_D_FFEVOFERTA , datetime PI_D_FBUENAPRO ,&
  long PI_N_COORDINADO , string  PI_C_POSTORADJU , long PI_N_CODMONEDA ,double  PI_N_VALORADJUD ,datetime  PI_D_FBUENAPROC ,  datetime PI_D_FFIRMACONT ,long  PI_N_PLAZOEJECU ,  datetime PI_D_FINICONTRA ,  datetime PI_D_FFINCONTRA , string PI_C_NCONTRATO ,&
  string PI_C_NCONTRATOM , string  PI_C_NCONTRATOA ,  long PI_N_CPROVEEDOR ,  string PI_C_SUPERVISOR ,  long PI_N_PLAZOADIC1 , datetime PI_D_FFINCONTR2 , double  PI_N_COSTOADIC , double  PI_N_DEDUCTIVOV , double PI_N_MONTOTOTAL , datetime PI_D_FFINESTIM ,&
  datetime PI_D_FFINREAL , datetime  PI_D_FRECEPCION , datetime  PI_D_FLIQUIDACI , datetime PI_D_FRESOLCONT , string PI_C_DRESOLCONT , double PI_N_AVANCEPF ,double PI_N_AVANCEPI ,double PI_N_AVANCEEF ,double PI_N_AVANCEEI, double pi_n_cconvenio , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETCONTRATA"

subroutine PKG_USP_DEL_DETCONTRATA(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETCONTRATA"
//
  
//DETALLE DE poblaciones afecTadas
/* SED055 - Inicio */
//subroutine PKG_USP_INS_DETPOBLAF( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, ref long  PI_N_CITEMDETP,long   PI_N_CODFASEPR, long PI_N_CODPROCPR,long  PI_N_CDISTRITO, &
// long  PI_N_CLOCALIDAD, long PI_N_CSECTOR, long PI_N_CSECTORHID, long PI_N_PDIRECTAE,long  PI_N_PINDIRECTE, long PI_N_PTOTALEST,long  PI_N_PDIRECTAR,long  PI_N_PINDIRECTR,long   PI_N_PTOTALREAL,   string PI_C_DOBS &
// ,long PI_N_DEPTO, long PI_N_PROVINCIA &
// ,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETPOBLAF"
 subroutine PKG_USP_INS_DETPOBLAF( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, ref long  PI_N_CITEMDETP,long   PI_N_CODFASEPR, long PI_N_CODPROCPR,long  PI_N_CDISTRITO, &
 long  PI_N_CLOCALIDAD, long PI_N_CSECTOR, long PI_N_CSECTORHID, long PI_N_PDIRECTAE,long  PI_N_PINDIRECTE, long PI_N_PTOTALEST,long  PI_N_PDIRECTAR,long  PI_N_PINDIRECTR,long   PI_N_PTOTALREAL,   string PI_C_DOBS &
 ,long PI_N_DEPTO, long PI_N_PROVINCIA, long PI_N_SECTURBA, string PI_C_LOCHABURBA, long PI_N_LOTEURBA &
 ,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETPOBLAF"

//subroutine PKG_USP_UPD_DETPOBLAF( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, long  PI_N_CITEMDETP,long   PI_N_CODFASEPR, long PI_N_CODPROCPR,long  PI_N_CDISTRITO, &
// long  PI_N_CLOCALIDAD, long PI_N_CSECTOR, long PI_N_CSECTORHID, long PI_N_PDIRECTAE,long  PI_N_PINDIRECTE, long PI_N_PTOTALEST,long  PI_N_PDIRECTAR,long  PI_N_PINDIRECTR,long   PI_N_PTOTALREAL, string PI_C_DOBS &
//  ,long PI_N_DEPTO, long PI_N_PROVINCIA &
// ,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETPOBLAF"
subroutine PKG_USP_UPD_DETPOBLAF( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, long  PI_N_CITEMDETP,long   PI_N_CODFASEPR, long PI_N_CODPROCPR,long  PI_N_CDISTRITO, &
 long  PI_N_CLOCALIDAD, long PI_N_CSECTOR, long PI_N_CSECTORHID, long PI_N_PDIRECTAE,long  PI_N_PINDIRECTE, long PI_N_PTOTALEST,long  PI_N_PDIRECTAR,long  PI_N_PINDIRECTR,long   PI_N_PTOTALREAL, string PI_C_DOBS &
  ,long PI_N_DEPTO, long PI_N_PROVINCIA, long PI_N_SECTURBA, string PI_C_LOCHABURBA, long PI_N_LOTEURBA &
 ,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETPOBLAF"
/* SED055 - Fin */

subroutine PKG_USP_DEL_DETPOBLAF(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETPOBLAF"
// 

//DETALLE DE finazamiento de proyectos
subroutine PKG_USP_INS_DETFINANCMTO( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, ref long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,long PI_N_CODTIPOFNC,long PI_N_CENTFNCMTO,long PI_N_CODMONEDA,double PI_N_TASACAMBIO,double PI_N_TASAINTERE,double PI_N_IMPORTEFIN,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETFINANCMTO"

subroutine PKG_USP_UPD_DETFINANCMTO( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,long PI_N_CODTIPOFNC,long PI_N_CENTFNCMTO,long PI_N_CODMONEDA,double PI_N_TASACAMBIO,double PI_N_TASAINTERE,double PI_N_IMPORTEFIN,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETFINANCMTO"

subroutine PKG_USP_DEL_DETFINANCMTO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETFINANCMTO"
// 

 //DETALLE DE situaciòn de proyectos
subroutine PKG_USP_INS_DETSITUACION( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO,ref long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,&
long PI_N_CSITUACION,string PI_C_DOBS,string PI_C_DOBS2,long PI_N_CODESTADO,datetime PI_D_FAPRUEBA,datetime  PI_D_FSUPERVISA,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETSITUACION"

subroutine PKG_USP_UPD_DETSITUACION( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,&
long PI_N_CSITUACION,string PI_C_DOBS,string PI_C_DOBS2,long PI_N_CODESTADO,datetime PI_D_FAPRUEBA,datetime  PI_D_FSUPERVISA,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETSITUACION"


subroutine PKG_USP_DEL_DETSITUACION(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETSITUACION"

 //DETALLE DE servicio tecnico de proyectos
subroutine PKG_USP_INS_DETTECNICO( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, ref long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,&
long PI_N_COMPONENTE,long PI_N_ANIO,long N_MES,double PI_N_NUMCOMPONE,long PI_N_UNIDADMEDI,double  PI_N_CANTIDADE,&
long PI_N_UNIDADMED2,double PI_N_CANTIDAD2E,double PI_N_NUMCOMPONR,double PI_N_CANTIDADR, double PI_N_CANTIDAD2R,string PI_C_DOBS,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETTECNICO"

subroutine PKG_USP_UPD_DETTECNICO( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO,  long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,&
long PI_N_COMPONENTE,long PI_N_ANIO,long N_MES,double PI_N_NUMCOMPONE,long PI_N_UNIDADMEDI,double  PI_N_CANTIDADE,&
long PI_N_UNIDADMED2,double PI_N_CANTIDAD2E,double PI_N_NUMCOMPONR,double PI_N_CANTIDADR, double PI_N_CANTIDAD2R,string PI_C_DOBS,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETTECNICO"

subroutine PKG_USP_DEL_DETTECNICO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETTECNICO"

 
 //DETALLE DE RESPONSABLES XACTIVIDAD de proyectos
subroutine PKG_USP_INS_DETRESPXACTIV( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,&
ref long PI_N_CODRESXACT,long PI_N_CODACTPR,long PI_N_CUNIDAD, long PI_N_CODAREA,long PI_N_TIPRESPONS ,long n_codclasepr,long n_codfasepr,long n_codprocpr,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETRESPXACTIV"

subroutine PKG_USP_UPD_DETRESPXACTIV( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,&
 long PI_N_CODRESXACT,long PI_N_CODACTPR,long PI_N_CUNIDAD, long PI_N_CODAREA,long PI_N_TIPRESPONS,long n_codclasepr,long n_codfasepr,long n_codprocpr,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETRESPXACTIV"

subroutine PKG_USP_DEL_DETRESPXACTIV(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CODRESXACT, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETRESPXACTIV"

 //DETALLE DE CONVENIOS de proyectos
subroutine PKG_USP_INS_DETCONVENIO( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO, ref long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,&
long PI_N_CENTFNCMTO,string PI_C_PCONTRATAC, string PI_C_NCONVENIO,double PI_N_MONTOCONVE,string PI_C_REFERENCIA,string PI_C_OBJETIVO,datetime PI_D_FFIRMACONV,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETCONVENIO"

subroutine PKG_USP_UPD_DETCONVENIO( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO,  long  PI_N_CITEMDETP,&
long PI_N_CODFASEPR,long PI_N_CODPROCPR,&
long PI_N_CENTFNCMTO,string PI_C_PCONTRATAC, string PI_C_NCONVENIO,double PI_N_MONTOCONVE,string PI_C_REFERENCIA,string PI_C_OBJETIVO,datetime PI_D_FFIRMACONV,&
 ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETCONVENIO"

subroutine PKG_USP_DEL_DETCONVENIO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETCONVENIO"

//////////////////////////////////////////////////////

//DETALLE DE ACTIVIDADES de proyectos
subroutine PKG_USP_INS_DETACTIVIDAD( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO,&
 ref long  PO_N_CITEMDETP, long PI_N_CODFASEPR,long PI_N_CODPROCPR,long PI_N_CODACTPR,double PI_N_DURACIONE,double  PI_N_TRABAJOE,datetime PI_D_FINICIOE,&
datetime PI_D_FFINE,string PI_C_NPREDECESO,double PI_N_DURACIONR,double PI_N_TRABAJOR,datetime PI_D_FINICIOR,datetime PI_D_FFINR,long PI_N_CUNIDAD,&
long  PI_N_CODAREA,long PI_N_CODRECURSO,double PI_N_AVANCEESTI,double PI_N_AVANCEREAL,long PI_N_CODESTADO,string PI_C_DOBS,double PI_N_COSTOESTIM,&
double PI_N_COSTOREAL,long PI_N_LINEABASE,datetime PI_D_FLINEABASE, long PI_n_incencpce, long PI_n_incencpcr &
,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_INS_DETACTIVIDAD"

subroutine PKG_USP_UPD_DETACTIVIDAD( string PI_A_USUCRE, datetime PI_A_FECCRE, string  PI_A_USUMOD, datetime PI_A_FECMOD, string PI_A_NOMPRG,integer  PI_N_ESTADO,long  PI_N_CPROYECTO,&
 long  PI_N_CITEMDETP, long PI_N_CODFASEPR,long PI_N_CODPROCPR,long PI_N_CODACTPR,double PI_N_DURACIONE,double  PI_N_TRABAJOE,datetime PI_D_FINICIOE,&
datetime PI_D_FFINE,string PI_C_NPREDECESO,double PI_N_DURACIONR,double PI_N_TRABAJOR,datetime PI_D_FINICIOR,datetime PI_D_FFINR,long PI_N_CUNIDAD,&
long  PI_N_CODAREA,long PI_N_CODRECURSO,double PI_N_AVANCEESTI,double PI_N_AVANCEREAL,long PI_N_CODESTADO,string PI_C_DOBS,double PI_N_COSTOESTIM,&
double PI_N_COSTOREAL,long PI_N_LINEABASE,datetime PI_D_FLINEABASE, long PI_n_incencpce, long PI_n_incencpcr &
,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_UPD_DETACTIVIDAD"

subroutine PKG_USP_DEL_DETACTIVIDAD(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_04.USP_DEL_DETACTIVIDAD"

//DATOS PMO
subroutine PKG_USP_DATOS_PMO(integer pi_n_tipopmo, Long pi_n_aniopmo, Integer pi_n_codversion, ref Long po_n_aniopmoini, ref Long po_n_aniopmofin, ref String po_c_dscpmo,  ref String po_c_dobs, ref Date po_d_feciniciov, ref Date po_d_fecfinv, ref Integer po_n_codestadov, ref integer po_n_indcopia, ref datetime po_d_fgencopia, ref String po_c_resolaprob, ref String po_valor_retorno, ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DATOS_PMO"
subroutine PKG_USP_ULTIMO_PMO(Integer pi_n_tipopmo, Long pi_n_aniopmo, Integer pi_n_codversion, Ref Integer po_n_tipopmo, Ref Integer po_n_codversion, Ref Integer po_n_codestadov, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_ULTIMO_PMO"
 
//DATOS PROYECTOS
subroutine PKG_USP_DATOS_PROYECTO( Long pi_n_cproyecto, Ref String po_c_dproyecto, Ref Long po_n_codfasepr, Ref Long po_n_codprocpr, Ref Long po_n_csituacion, Ref Long po_n_codtipprog, Ref String po_c_codigopmo, Ref Decimal po_n_costoestim, Ref String po_c_distrito, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DATOS_PROYECTO"
//subroutine PKG_USP_DATOS_PROYECTO( Long pi_n_cproyecto, Ref String po_c_dproyecto, ref Integer po_n_cestadopry, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DATOS_PROYECTO"
//@JAGT 16/01/2018

 //DETALLE PMO
// subroutine PKG_USP_INS_DETPMO( string pi_a_usucre, string pi_a_nomprg, Integer pi_n_estado, Long pi_n_aniopmo, Integer pi_n_codversion, Long pi_n_cproyecto, string pi_c_dobs, integer pi_n_tipopmo, ref Long po_n_coddetpmo, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_TMP_CATALOGOS_03.USP_INS_DETPMO"
subroutine PKG_USP_INS_DETPMO( string pi_a_usucre, string pi_a_nomprg, Integer pi_n_estado, Long pi_n_aniopmo, Integer pi_n_codversion, Long pi_n_cproyecto, string pi_c_dobs, integer pi_n_tipopmo, ref Long po_n_coddetpmo, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_DETPMO"
//@JAGT 16/01/2018

 subroutine PKG_USP_DEL_DETPMO( string pi_a_usumod, string pi_a_nomprg, Long pi_n_aniopmo, Integer pi_n_codversion, integer pi_n_tipopmo, Long pi_n_cproyecto, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_DETPMO"

 subroutine PKG_USP_INS_DCTRLDOCS(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado,long pi_n_cproyecto,long pi_n_codfasepr,long pi_n_codprocpr, string pi_c_pcontratac,long pi_n_tipoorigen, long pi_n_ctipodocco, string pi_c_ndoccomun, string pi_c_asuntodoco, datetime pi_d_fecgendoc, datetime pi_d_fecrecdoc, datetime pi_d_fecaprdoc, long pi_n_ctipodoccr, string pi_c_ndoccomunr, long pi_n_ndiasplazo, datetime pi_d_ffinatedoc, long pi_n_ndiasreal,  datetime pi_d_ffinaterea, string pi_c_dobs, long pi_n_cunidadori, long pi_n_cunidaddes, long pi_n_indaprdoc,  long pi_n_codestado, ref long po_n_citemdetp,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_DCTRLDOCS"
 subroutine PKG_USP_UPD_DCTRLDOCS(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long pi_n_cproyecto,long pi_n_citemdetp,long pi_n_codfasepr,long pi_n_codprocpr, string pi_c_pcontratac,long pi_n_tipoorigen, long pi_n_ctipodocco, string pi_c_ndoccomun, string pi_c_asuntodoco, datetime pi_d_fecgendoc, datetime pi_d_fecrecdoc, datetime pi_d_fecaprdoc, long pi_n_ctipodoccr, string pi_c_ndoccomunr, long pi_n_ndiasplazo, datetime pi_d_ffinatedoc, long pi_n_ndiasreal,  datetime pi_d_ffinaterea, string pi_c_dobs, long pi_n_cunidadori, long pi_n_cunidaddes, long pi_n_indaprdoc, long pi_n_codestado, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_DCTRLDOCS"
 subroutine PKG_USP_DEL_DCTRLDOCS(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_DCTRLDOCS"

 
 subroutine PKG_USP_INS_DCTRLDOCS_ADJ(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado,long pi_n_cproyecto, long pi_n_citemdetp, string ls_pi_c_desfileadj, long pi_n_taccionadj, string pi_c_dffileadj, blob lb_b_dfilebd, long pi_n_tipofile, long pi_n_fileexiste, ref long po_n_numdocadj,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_DCTRLDOCS_ADJ"
 subroutine PKG_USP_UPD_DCTRLDOCS_ADJ(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado,long pi_n_cproyecto, long pi_n_citemdetp,long ll_n_numdocadj, string ls_pi_c_desfileadj, long pi_n_taccionadj, string pi_c_dffileadj, blob lb_b_dfilebd, long pi_n_tipofile, long pi_n_fileexiste,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_DCTRLDOCS_ADJ"
 subroutine PKG_USP_DEL_DCTRLDOCS_ADJ(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, long pi_n_citemdetp,long ll_n_numdocadj, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_DCTRLDOCS_ADJ"

//DETALLE ESTADO POR PROYECTO
subroutine PKG_USP_INS_DETESTADOS(String pi_a_usucre, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Integer pi_n_cestadopry, String pi_c_dobs, Date pi_d_faprueba, Date pi_d_fsupevisa, ref Long po_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_DETESTADOS"
subroutine PKG_USP_UPD_DETESTADOS(String pi_a_usucre, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, Integer pi_n_cestadopry, String pi_c_dobs, Date pi_d_faprueba, Date pi_d_fsupevisa, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_DETESTADOS"
subroutine PKG_USP_DEL_DETESTADOS(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_DETESTADOS"

//DATOS PROYECTOS
//subroutine PKG_USP_DATOS_PROYECTO( Long pi_n_cproyecto, ref string po_c_darea, ref string po_c_cproyecto2, ref string po_c_cproyecto, ref string po_c_dproyecto, ref string po_c_destipprog, ref Integer po_n_estado, ref decimal po_c_costoestim, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DATOS_PROYECTO"
 
  //ACTIVIDADES X SITUACION
 subroutine PKG_USP_INS_ACTIVXSITUAC( String pi_a_usucre, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_csituacion, Long pi_n_codactpr, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_ACTIVXSITUAC"
 subroutine PKG_USP_DEL_ACTIVXSITUAC( Long pi_n_csituacion, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_ACTIVXSITUAC"
 
//CONTROL ENTREGABLE
subroutine PKG_USP_INS_CONTROLENTREGABLE(String pi_a_usucre, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, Long pi_n_tentregabl, String pi_c_dentregabl, String pi_c_dfentregab, String pi_c_dfrespuest, String pi_c_dobs, Integer pi_n_codestadoe, DateTime pi_d_entregable, Decimal pi_n_costopryto, Ref Long po_n_citemdetda, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_INS_CONTROLENTREGABLE"
subroutine PKG_USP_UPD_CONTROLENTREGABLE(String pi_a_usumod, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, Long pi_n_citemdetda, Long pi_n_tentregabl, String pi_c_dentregabl, String pi_c_dfentregab, String pi_c_dfrespuest, String pi_c_dobs, Integer pi_n_codestadoe, DateTime pi_d_entregable, Decimal pi_n_costopryto, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_UPD_CONTROLENTREGABLE"
subroutine PKG_USP_DEL_CONTROLENTREGABLE(String pi_a_usumod, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, Long pi_n_citemdetda, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_DEL_CONTROLENTREGABLE"
subroutine PKG_USP_VAL_INTEG_REF(String pi_c_tabla, String pi_c_pricol, String pi_c_segcol , String pi_c_tercol, Long pi_n_pridato, Long pi_n_segdato, Long pi_n_terdato, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_VAL_INTEG_REF"

//RESUMEN AVANCE DEL PROYECTO
subroutine PKG_USP_INS_RESUMAVANCEPROY(String pi_a_usucre, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_codfasepr, Long pi_n_codprocpr, Long pi_n_responsabl, Integer pi_n_tipresumen, DateTime pi_d_fsegavance, String pi_c_dsegavance, String pi_c_impedimentos, String pi_c_dffileevi1, String pi_c_dffileevi2, String pi_c_dffileevi3, Integer pi_n_incenrpt, Ref Long po_n_citemdetp, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_INS_RESUMAVANCEPROY"
subroutine PKG_USP_UPD_RESUMAVANCEPROY(String pi_a_usumod, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, Long pi_n_codfasepr, Long pi_n_codprocpr, Long pi_n_responsabl, Integer pi_n_tipresumen, DateTime pi_d_fsegavance, String pi_c_dsegavance, String pi_c_impedimentos, String pi_c_dffileevi1, String pi_c_dffileevi2, String pi_c_dffileevi3, Integer pi_n_incenrpt, String po_valor_retorno, String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_UPD_RESUMAVANCEPROY"
subroutine PKG_USP_DEL_RESUMAVANCEPROY(String pi_a_usumod, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, String po_valor_retorno, String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_DEL_RESUMAVANCEPROY"

//RIESGO DEL PROYECTO
subroutine PKG_USP_INS_RIESGOPROY(String pi_a_usucre, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_codfasepr, Long pi_n_codprocpr, String pi_c_dtitriesgo, Long pi_n_propietari, Long pi_n_reasignado, Integer pi_n_codestado, Integer pi_n_categoria, DateTime pi_d_fvcmto, Integer pi_n_probabilid, Integer pi_n_impacto, Decimal pi_n_impcosto, String pi_c_resumen, String pi_c_mitigacion, String pi_c_contingenc, Integer pi_n_tdesencade, String pi_c_vdesencade, Integer pi_n_incenrpt, Ref Long po_n_citemdetp, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_INS_RIESGOPROY"
subroutine PKG_USP_UPD_RIESGOPROY(String pi_a_usumod, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, Long pi_n_codfasepr, Long pi_n_codprocpr, String pi_c_dtitriesgo, Long pi_n_propietari, Long pi_n_reasignado, Integer pi_n_codestado, Integer pi_n_categoria, DateTime pi_d_fvcmto, Integer pi_n_probabilid, Integer pi_n_impacto, Decimal pi_n_impcosto, String pi_c_resumen, String pi_c_mitigacion, String pi_c_contingenc, Integer pi_n_tdesencade, String pi_c_vdesencade, Integer pi_n_incenrpt, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_UPD_RIESGOPROY"
subroutine PKG_USP_DEL_RIESGOPROY(String pi_a_usumod, String pi_a_nomprg, Integer pi_n_estado, Long pi_n_cproyecto, Long pi_n_citemdetp, Ref String po_valor_retorno, Ref String po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_05.USP_DEL_RIESGOPROY"

subroutine PKG_USP_INS_DTRANSFCONVE(string pi_a_usucre, string pi_a_nomprg, long pi_n_estado,long pi_n_cproyecto ,long pi_n_citemdetp,REF long po_n_codtransfc,long pi_n_cconcepto , string pi_c_comprobant, datetime pi_d_transaccio, long pi_n_codmoneda ,decimal pi_n_tasacambio,decimal pi_n_importe ,  ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_DTRANSFCONVE"
subroutine PKG_USP_UPD_DTRANSFCONVE(string pi_a_usumod, string pi_a_nomprg, long pi_n_estado, long ll_pi_n_cproyecto , long ll_pi_n_citemdetp, long ll_pi_n_codtransfc, long ll_pi_n_cconcepto , string ls_c_comprobant,  datetime ld_d_transaccio, long ll_pi_n_codmoneda , double ll_pi_n_tasacambio, double ll_pi_n_importe ,long pi_n_citemdetp_old, long pi_n_codtransfc_old, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_DTRANSFCONVE"
subroutine PKG_USP_DEL_DTRANSFCONVE(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long ll_pi_n_cproyecto , long ll_pi_n_citemdetp, long ll_pi_n_codtransfc, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_DTRANSFCONVE"

// PROGRAMACIONES
subroutine PKG_USP_INS_DETPEIRFDE( string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, long pi_n_cproyecto, integer pi_n_tipoprog, integer pi_n_tiporesult, long  pi_n_codfasepr, &
long  pi_n_codprocpr, long pi_n_codftefmto, long pi_n_cposprspto, Long pi_n_tipocompon, long pi_n_anio, integer pi_n_mes, decimal pi_n_importe, integer pi_n_indcopia, date pi_d_fgencopia, Integer pi_n_tipodp, String pi_c_posipresup, String pi_c_fondopre, &
String pi_c_sunass, long  pi_n_numcopiap, long pi_n_codtipofnc, string pi_c_secactsap,ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_INS_DETPEIRFDE"
subroutine PKG_USP_UPD_DETPEIRFDE( string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, long pi_n_cproyecto, long pi_n_tipoprog, Long pi_n_tipocompon, long pi_n_anio, &
integer pi_n_mes, decimal pi_n_importe, Integer pi_n_tipodp, String pi_c_posipresup, String pi_c_fondopre, String pi_c_sunass, Long pi_n_numcopiap, Long pi_n_codtipofnc, string pi_c_secactsap, ref string po_valor_retorno, ref string po_msg_retorno) &
RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_DETPEIRFDE"
subroutine PKG_USP_DEL_DETPEIRFDE(string pi_a_usumod, string pi_a_nomprg, integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, long pi_n_cproyecto, Long pi_n_tipoprog, Integer pi_n_tipodp, Long pi_n_numcopiap, string pi_c_secactsap, &
ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_DETPEIRFDE"

subroutine PKG_USP_DEL_MASIVOPROG(integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_DEL_MASIVOPROG"
subroutine PKG_USP_VALPROGRAMACION(integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, long pi_n_cproyecto, ref long po_count, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_VALPROGRAMACION"

//COPIA BASE SAP
subroutine PKG_USP_COPIABASE_SAP(string pi_a_usucre, string pi_a_nomprg, integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, long pi_n_cproyecto, long pi_n_numcopiap, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_COPIABASE_SAP"

subroutine PKG_USP_INS_DETETAPAS(string pi_a_usucre, datetime PI_A_FECCRE,string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO ,REF long PO_N_CITEMDETP ,long PI_N_CODFASEPR,long PI_N_CODPROCPR,long PI_N_UNIDADRESP,long PI_N_CODEQUIPOR,datetime PI_D_FINIRESP,datetime PI_D_FFINRESP,long PI_N_AVANCEESTI,long PI_N_AVANCEREAL,long PI_N_CESTADOETA,String PI_ls_C_DOBS, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_INS_DETETAPAS"
subroutine PKG_USP_UPD_DETETAPAS(string pi_a_usumod, datetime PI_A_FECMOD,string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO ,  long PI_N_CITEMDETP, long PI_N_CODFASEPR ,long PI_N_CODPROCPR ,long PI_N_UNIDADRESP,long PI_N_CODEQUIPOR,datetime PI_D_FINIRESP  ,datetime PI_D_FFINRESP  ,long PI_N_AVANCEESTI,long PI_N_AVANCEREAL,long PI_N_CESTADOETA,string PI_C_DOBS , ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_UPD_DETETAPAS"
subroutine PKG_USP_DEL_DETETAPAS(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long PI_N_CPROYECTO, long PI_N_CITEMDETP, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_02.USP_DEL_DETETAPAS"

//APROBACION
subroutine PKG_USP_UPD_APROBACPMO(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estadoapr, date pi_d_aprobacion, string pi_c_dobs, integer pi_n_tipopmo, long pi_n_aniopmo, integer pi_n_codversion, Long pi_n_codaprob, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS_03.USP_UPD_APROBACPMO"

//INI SED-115
//SP PARA OBRAS DE TERCEROS
//TIPO OBRA
subroutine PKG_USP_INS_TIPOOBRA_TERC(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_destipobra, ref long po_n_codtipobra, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_INS_TIPOOBRA_TERC"
subroutine PKG_USP_UPD_TIPOOBRA_TERC(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipobra, string pi_c_destipobra, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_UPD_TIPOOBRA_TERC"
subroutine PKG_USP_DEL_TIPOOBRA_TERC(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_codtipobra, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_DEL_TIPOOBRA_TERC"

//TIPO HABILITACION
subroutine PKG_USP_INS_TIPOHABIL_TERC(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_destiphabil, integer pi_n_orden, ref string po_c_codtiphabil, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_INS_TIPOHABIL_TERC"
subroutine PKG_USP_UPD_TIPOHABIL_TERC(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, string pi_c_codtiphabil, string pi_c_destiphabil, integer pi_n_orden, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_UPD_TIPOHABIL_TERC"
subroutine PKG_USP_DEL_TIPOHABIL_TERC(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, string pi_c_codtiphabil, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_DEL_TIPOHABIL_TERC"


// INI - SED-FON-127 *************************** 
// Modificaciones en USP Terceros // 19.01.2023 
//OBRAS DE TERCEROS 
subroutine PKG_USP_INS_PROYECTO_TERC(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, string pi_c_abreviatur, string pi_c_dproyecto, string pi_c_djustifica, string pi_c_dresumenp, string pi_c_dobs, string pi_c_cproyecto, long pi_n_nprioridad, long pi_n_codclasepr, string pi_c_cproyecto2, double pi_n_costoestim, long pi_n_cestadopry, long pi_n_itfinext, long pi_n_codarea, long pi_n_codtipopro, long pi_n_unidadform, long pi_n_unidadejec, long pi_n_cnormaprio, long pi_n_codtipobra, long pi_n_codtipprog, long pi_n_ippmo, long pi_n_ippmi, long pi_n_iconvemvcs,  long pi_n_codequipo, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_csituacion, long pi_n_igpotarifa, string pi_c_cgpotarifa, date pi_d_finicioest, date pi_d_ffinest, long pi_n_jornadaest, string pi_c_dobjetivog, long pi_n_codproysap, long pi_n_aniosap, double pi_n_pppssanmto, double pi_n_pppsaguasu, double pi_n_pppsmonito, double pi_n_pppsgestio, string pi_c_codigopmo, double pi_n_avanceesti, double pi_n_avancereal,  double pi_n_avancepf, double pi_n_avanceef, double pi_n_avancepi, double pi_n_avanceei, string pi_c_dalias, long pi_n_pdirectae, long pi_n_pindirecte, long pi_n_ptotalest, string pi_c_ddesestima, string pi_c_explet, string pi_c_habilit, date pi_d_frecexp,  date pi_d_frecobra, long pi_n_esquineros, long pi_n_lotes, long pi_n_tipored, long pi_n_tipoobra, string pi_c_proced, string pi_c_contrato, string pi_c_nroprosel, string pi_c_ruc_cont, long pi_n_cod_insp, long pi_n_cod_super, string pi_c_cod_gis, date pi_d_fec_congis, string pi_c_obs_obra, long pi_n_conagua, long pi_n_condesa, long pi_n_cproyprop, string pi_n_codproyref, string pi_c_flg_apro, string pi_c_obs_apro, long pi_equiporemitente,date pi_d_fechaaprobacion, string pi_c_usuarioaprobador,ref long po_n_cproyecto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_INS_PROYECTO_TERC"
subroutine PKG_USP_UPD_PROYECTO_TERC(string pi_a_usucre, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyprop, string pi_c_abreviatur, string pi_c_dproyecto, string pi_c_djustifica, string pi_c_dresumenp, string pi_c_dobs, string pi_c_cproyecto, long pi_n_nprioridad, long pi_n_codclasepr, string pi_c_cproyecto2, double pi_n_costoestim, long pi_n_cestadopry, long pi_n_itfinext, long pi_n_codarea, long pi_n_codtipopro, long pi_n_unidadform, long pi_n_unidadejec, long pi_n_cnormaprio, long pi_n_codtipobra, long pi_n_codtipprog, long pi_n_ippmo, long pi_n_ippmi, long pi_n_iconvemvcs, long pi_n_codequipo, long pi_n_codfasepr, long pi_n_codprocpr, long pi_n_csituacion, long pi_n_igpotarifa, string pi_c_cgpotarifa, date pi_d_finicioest, date pi_d_ffinest, long pi_n_jornadaest, string pi_c_dobjetivog, long pi_n_codproysap, long pi_n_aniosap, double pi_n_pppssanmto, double pi_n_pppsaguasu, double pi_n_pppsmonito, double pi_n_pppsgestio, string pi_c_codigopmo, double pi_n_avanceesti, double pi_n_avancereal, double pi_n_avancepf, double pi_n_avanceef, double pi_n_avancepi, double pi_n_avanceei, string pi_c_dalias, long pi_n_pdirectae, long pi_n_pindirecte, long pi_n_ptotalest, string pi_c_ddesestima, string pi_c_explet, string pi_c_habilit, date pi_d_frecexp,  date pi_d_frecobra, long pi_n_esquineros, long pi_n_lotes, long pi_n_tipored, long pi_n_tipoobra, string pi_c_proced, string pi_c_contrato, string pi_c_nroprosel, string pi_c_ruc_cont, long pi_n_cod_insp, long pi_n_cod_super, string pi_c_cod_gis, date pi_d_fec_congis, string pi_c_obs_obra, long pi_n_conagua, long pi_n_condesa, long pi_n_cproyecto, string pi_n_codproyref, string pi_c_flg_apro, string pi_c_obs_apro, long pi_equiporemitente,date pi_d_fechaaprobacion, string pi_c_usuarioaprobador, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_UPD_PROYECTO_TERC"
subroutine PKG_USP_DEL_PROYECTO_TERC(string pi_a_usumod, string pi_a_nomprg, integer pi_n_estado, long pi_n_cproyecto, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_PROY_TERC.USP_DEL_PROYECTO_TERC"
//FIN SED-115

//Creación de USP Informe // Control Cambio N°6 INFORME MENSUAL // 08/03/2023
subroutine PKG_USP_UPD_INFPROY_MENSUAL(long pi_n_anio,long pi_n_mes,  long pi_n_cproyprop,  long pi_n_estado,string pi_a_usucre, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_UPD_INFPROY_MENSUAL" 
subroutine PKG_USP_GEN_INFPROY_MENSUAL(long pi_n_anio,long pi_n_mes, string pi_a_usucre, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_GEN_INFPROY_MENSUAL"
subroutine PKG_USP_ACT_INFPROY_MENSUAL( long pi_n_anio, long pi_n_mes, string pi_a_usucre,long pi_n_estado, ref string po_valor_retorno, ref string po_msg_retorno) RPCFUNC ALIAS FOR "PKG_GPO_CATALOGOS.USP_ACT_INFPROY_MENSUAL"

//FIN - SED-FON-127 19.01.2023********************
end prototypes
on u_sqlca.create
call super::create
TriggerEvent( this, "constructor" )
end on

on u_sqlca.destroy
TriggerEvent( this, "destructor" )
call super::destroy
end on

