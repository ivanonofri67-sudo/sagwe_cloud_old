<style type="text/css">
	.rig_mini {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 1px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_mini2 {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 0px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_mini:hover {
		background:#8ea52b;
		color:#ffffff
	}
	
	.rig_minisel {
		cursor:pointer;
		background:#66ffcc;
	}
	.tasto_base {
		position:absolute;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 0px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:center
	}
	.tasto_base:hover {
		background:#8ea52b;
		color:#ffffff
	}
</style>
<div style="position:relative;">



<%
act=cint("0" & Request.querystring("act"))

msanagrafico="<font color=""#FF9900"">da verificare</font>"
msArchDocu="<font color=""#FF9900"">da verificare</font>"
msArchFat="<font color=""#FF9900"">da verificare</font>"
msBanca="<font color=""#FF9900"">da verificare</font>"
msBanca1="<font color=""#FF9900"">da verificare</font>"
msBanca2="<font color=""#FF9900"">da verificare</font>"
msCesDitte="<font color=""#FF9900"">da verificare</font>"
msChiusureFiscali="<font color=""#FF9900"">da verificare</font>"
msDaAv="<font color=""#FF9900"">da verificare</font>"
msDDTClie1="<font color=""#FF9900"">da verificare</font>"
msDDTClie2="<font color=""#FF9900"">da verificare</font>"
msDipendenti="<font color=""#FF9900"">da verificare</font>"
msDiscoGenerale="<font color=""#FF9900"">da verificare</font>"
msDiscoSerata="<font color=""#FF9900"">da verificare</font>"
msDiscoSerataParametri="<font color=""#FF9900"">da verificare</font>"
msDitte="<font color=""#FF9900"">da verificare</font>"
msElementi="<font color=""#FF9900"">da verificare</font>"
msFatClie1="<font color=""#FF9900"">da verificare</font>"
msFatClie2="<font color=""#FF9900"">da verificare</font>"
msFatGenere="<font color=""#FF9900"">da verificare</font>"
msFatture="<font color=""#FF9900"">da verificare</font>"
msFinanziamenti="<font color=""#FF9900"">da verificare</font>"
msFinanziarie="<font color=""#FF9900"">da verificare</font>"
msListini="<font color=""#FF9900"">da verificare</font>"
msMarca="<font color=""#FF9900"">da verificare</font>"
msMastro="<font color=""#FF9900"">da verificare</font>"
msMerce="<font color=""#FF9900"">da verificare</font>"
msMovCli="<font color=""#FF9900"">da verificare</font>"
msProggressivi="<font color=""#FF9900"">da verificare</font>"
msProtesti="<font color=""#FF9900"">da verificare</font>"
msRelFat="<font color=""#FF9900"">da verificare</font>"
msScheda="<font color=""#FF9900"">da verificare</font>"
msTipo="<font color=""#FF9900"">da verificare</font>"
msSysConn="<font color=""#FF9900"">da verificare</font>"
msSysConnRel="<font color=""#FF9900"">da verificare</font>"
msSysUtenti="<font color=""#FF9900"">da verificare</font>"
msSysAcceUte="<font color=""#FF9900"">da verificare</font>"
msweblis="<font color=""#FF9900"">da verificare</font>"
mswebmarca="<font color=""#FF9900"">da verificare</font>"
mswebordini="<font color=""#FF9900"">da verificare</font>"
mswebordinidet="<font color=""#FF9900"">da verificare</font>"
mswebparabase="<font color=""#FF9900"">da verificare</font>"
mswebprebolla="<font color=""#FF9900"">da verificare</font>"
mswebprebolladet="<font color=""#FF9900"">da verificare</font>"
mswebric="<font color=""#FF9900"">da verificare</font>"
mswebtipo2="<font color=""#FF9900"">da verificare</font>"
mswebutenti="<font color=""#FF9900"">da verificare</font>"

if act=0 then
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">OPZ.Master</div>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:20px; left:90px; width: 695px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Creazione nuove tabelle su database MS sql </div></div>
	<div class="tasto_base" style="top:20px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=30&act=1">Creazione tab</a></div>
</div>
<%
end if
if act=1 then

response.write("vanagrafico=" & request.form("vanagrafico"))
if request.form("vmodconf")="creatable" then

	if request.form("vanagrafico")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'anagrafico')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Anagrafico]("
			sql=sql&"[IDClienti] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Cognome] [nvarchar](30) NULL,"
			sql=sql&"[Nome] [nvarchar](30) NULL,"
			sql=sql&"[Indirizzo] [nvarchar](50) NULL,"
			sql=sql&"[Citta] [nvarchar](30) NULL,"
			sql=sql&"[Provincia] [nvarchar](2) NULL,"
			sql=sql&"[Telefono] [nvarchar](11) NULL,"
			sql=sql&"[Annotazioni] [nvarchar](max) NULL,"
			sql=sql&"[Segno] [bit] NULL,"
			sql=sql&"[Rivendi] [nvarchar](50) NULL,"
			sql=sql&"[Riv] [bit] NULL,"
			sql=sql&"[RivPiva] [nvarchar](11) NULL,"
			sql=sql&"[IDPoint] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Anagrafico] PRIMARY KEY CLUSTERED ( [IDClienti] ASC )WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]"
	 		rs.open sql,conn
'response.write(sql)	 		
			msanagrafico="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msanagrafico="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vArchDocu")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'ArchDocu')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[ArchDocu]("
			sql=sql&"[IdArchdocu] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[DataArchDocu] [datetime] NULL,"
			sql=sql&"[DescrArchDocu] [nchar](100) NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_ArchDocu] PRIMARY KEY CLUSTERED ([IdArchdocu] ASC )WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY] ) ON [PRIMARY]"


	 		rs.open sql,conn
			msArchDocu="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msArchDocu="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vArchFat")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'ArchFat')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[ArchFat]("
			sql=sql&"[IDArchFat] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDFat] [int] NULL,"
			sql=sql&"[ArchFatNum] [smallint] NULL,"
			sql=sql&"[ArchFatanno] [smallint] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_ArchFat] PRIMARY KEY CLUSTERED ([IDArchFat] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			

	 		rs.open sql,conn
			msArchFat="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msArchFat="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vBanca")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Banca')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Banca]("
			sql=sql&"[IDBanca] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Banca] [nvarchar](50) NULL,"
			sql=sql&"[C/C] [nvarchar](15) NULL,"
			sql=sql&"[Telefono] [nvarchar](11) NULL,"
			sql=sql&"[PrNo] [bit] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Banca] PRIMARY KEY CLUSTERED ([IDBanca] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msBanca="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msBanca="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vBanca1")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Banca1')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Banca1]("
			sql=sql&"[IDBanca1] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDBanca] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Operazione] [tinyint] NULL,"
			sql=sql&"[Dare] [real] NULL,"
			sql=sql&"[Avere] [real] NULL,"
			sql=sql&"[OrdBan] [int] NULL,"
		 	sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Banca1] PRIMARY KEY CLUSTERED ([IDBanca1] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msBanca1="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msBanca1="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vCesDitte")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'CesDitte')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[CesDitte]("
			sql=sql&"[IDCesDit] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDDitta] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Mark] [bit] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_CesDitte] PRIMARY KEY CLUSTERED ([IDCesDit] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msCesDitte="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msCesDitte="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vBanca2")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Banca2')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Banca2]("
			sql=sql&"[IDBanca2] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDBanca] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Descrizione] [nvarchar](30) NULL,"
			sql=sql&"[Operazione] [tinyint] NULL,"
			sql=sql&"[DataEmissione] [datetime] NULL,"
			sql=sql&"[Importo] [real] NULL,"
			sql=sql&"[Numero] [nvarchar](5) NULL,"
			sql=sql&"[IDDitta] [int] NULL,"
			sql=sql&"[Estratto] [bit] NULL,"
			sql=sql&"[Mark] [bit] NULL,"
			sql=sql&"[OrdBan] [int] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Banca2] PRIMARY KEY CLUSTERED ([IDBanca2] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msBanca2="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msBanca2="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vChiusureFiscali")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'ChiusureFiscali')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[ChiusureFiscali]("
			sql=sql&"[IdChiusure] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[DataChiu] [datetime] NULL,"
			sql=sql&"[Rep1] [real] NOT NULL,"
			sql=sql&"[Rep2] [real] NOT NULL,"
			sql=sql&"[Rep3] [real] NOT NULL,"
			sql=sql&"[Rep4] [real] NOT NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_ChiusureFiscali_1] PRIMARY KEY CLUSTERED ([IdChiusure] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
	 		rs.open sql,conn
			sql="ALTER TABLE [dbo].[ChiusureFiscali] ADD  CONSTRAINT [DF_Table_1_Rep13]  DEFAULT ((0)) FOR [Rep1]"
	 		rs.open sql,conn
			sql="ALTER TABLE [dbo].[ChiusureFiscali] ADD  CONSTRAINT [DF_Table_1_Rep12]  DEFAULT ((0)) FOR [Rep2]"
	 		rs.open sql,conn
			sql="ALTER TABLE [dbo].[ChiusureFiscali] ADD  CONSTRAINT [DF_Table_1_Rep11]  DEFAULT ((0)) FOR [Rep3]"
	 		rs.open sql,conn
			sql="ALTER TABLE [dbo].[ChiusureFiscali] ADD  CONSTRAINT [DF_Table_1_Rep1]  DEFAULT ((0)) FOR [Rep4]"
	 		rs.open sql,conn
			msChiusureFiscali="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msChiusureFiscali="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDaAv")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'DaAv')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[DaAv]("
			sql=sql&"[IDDaAv] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDCliente] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Operazione] [tinyint] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Dare] [real] NULL,"
			sql=sql&"[Avere] [real] NULL,"
			sql=sql&"[Data Scadenza] [datetime] NULL,"
			sql=sql&"[Banca Appoggio] [nvarchar](50) NULL,"
			sql=sql&"[Firmatario] [nvarchar](30) NULL,"
			sql=sql&"[CC] [nvarchar](10) NULL,"
			sql=sql&"[Numero] [nvarchar](10) NULL,"
			sql=sql&"[IDCesDit] [int] NULL,"
			sql=sql&"[IDCesBan] [int] NULL,"
			sql=sql&"[IDProt] [int] NULL,"
			sql=sql&"[Ced] [nvarchar](20) NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_DaAv] PRIMARY KEY CLUSTERED ([IDDaAv] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msDaAv="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDaAv="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDDTClie1")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'DDTClie1')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[DDTClie1]("
			sql=sql&"[IDDDT] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDCliente] [int] NULL,"
			sql=sql&"[Intestazione] [nvarchar](50) NULL,"
			sql=sql&"[Intriga2] [nvarchar](50) NULL,"
			sql=sql&"[Intriga3] [nvarchar](50) NULL,"
			sql=sql&"[Intriga4] [nvarchar](50) NULL,"
			sql=sql&"[Documento] [nvarchar](20) NULL,"
			sql=sql&"[PIva] [nvarchar](16) NULL,"
			sql=sql&"[Pagamento] [nvarchar](150) NULL,"
			sql=sql&"[Numero] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[ScontoApp] [real] NULL,"
			sql=sql&"[SpeseVarie] [real] NULL,"
			sql=sql&"[Acconto] [real] NULL,"
			sql=sql&"[Data Scontrino] [datetime] NULL,"
			sql=sql&"[Numero Scontrino] [nvarchar](10) NULL,"
			sql=sql&"[Importo Scontrino] [real] NULL,"
			sql=sql&"[Trasferito] [bit] NULL,"
			sql=sql&"[BeniAsp] [nvarchar](20) NULL,"
			sql=sql&"[BeniColli] [smallint] NULL,"
			sql=sql&"[BeniConducente] [nvarchar](50) NULL,"
			sql=sql&"[IDOrd] [int] NULL,"
			sql=sql&"[IDFat] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_DDTClie1] PRIMARY KEY CLUSTERED ([IDDDT] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msDDTClie1="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDDTClie1="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDDTClie2")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'DDTClie2')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[DDTClie2]("
			sql=sql&"[IDDDT2] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDDDT] [int] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Qta] [int] NULL,"
			sql=sql&"[Prezzo] [real] NULL,"
			sql=sql&"[importo] [real] NULL,"
			sql=sql&"[Iva] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_DDTClie2] PRIMARY KEY CLUSTERED ([IDDDT2] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msDDTClie2="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDDTClie2="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDipendenti")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Dipendenti')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Dipendenti]("
			sql=sql&"[IDDipendente] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Dipendente] [nvarchar](20) NULL,"
			sql=sql&"[CodMansione] [tinyint] NULL,"
			sql=sql&"[Vendita] [bit] NULL,"
			sql=sql&"[Stipendio] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Dipendenti] PRIMARY KEY CLUSTERED ([IDDipendente] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"

	 		rs.open sql,conn
			msDipendenti="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDipendenti="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDiscoGenerale")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'DiscoGenerale')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[DiscoGenerale]([IDDiscoSerata] [int] IDENTITY(1,1) NOT NULL,[DataSerata] [datetime] NULL,[IDRiga] [int] NULL,[nf1] [real] NULL,[nf2] [real] NULL,[nf3] [real] NULL,[nf4] [real] NULL,[nf5] [real] NULL,[nf6] [real] NULL,[nf7] [real] NULL,[nf8] [real] NULL,[nf9] [real] NULL,[nf10] [real] NULL,[nf11] [real] NULL,[nf12] [real] NULL,[nf13] [real] NULL,[nf14] [real] NULL,[nf15] [real] NULL,[nf16] [real] NULL,[nf17] [real] NULL,[nf18] [real] NULL,[nf19] [real] NULL,[nf20] [real] NULL,"
 			sql=sql&"[nftx1] [nchar](20) NULL,[nftx2] [nchar](20) NULL,[nftx3] [nchar](20) NULL,[nftx4] [nchar](20) NULL,[nftx5] [nchar](20) NULL,[nftx6] [nchar](20) NULL,[nftx7] [nchar](20) NULL,[nftx8] [nchar](20) NULL,[nftx9] [nchar](20) NULL,[nftx10] [nchar](20) NULL,[nftx11] [nchar](20) NULL,[nftx12] [nchar](20) NULL,[nftx13] [nchar](20) NULL,[nftx14] [nchar](20) NULL,[nftx15] [nchar](20) NULL,[nftx16] [nchar](20) NULL,[nftx17] [nchar](20) NULL,[nftx18] [nchar](20) NULL,[nftx19] [nchar](20) NULL,[nftx20] [nchar](20) NULL,"
 			sql=sql&"[ft1] [real] NULL,[ft2] [real] NULL,[ft3] [real] NULL,[ft4] [real] NULL,[ft5] [real] NULL,[ft6] [real] NULL,[ft7] [real] NULL,[ft8] [real] NULL,[ft9] [real] NULL,[ft10] [real] NULL,[ft11] [real] NULL,[ft12] [real] NULL,[ft13] [real] NULL,[ft14] [real] NULL,[ft15] [real] NULL,[ft16] [real] NULL,[ft17] [real] NULL,[ft18] [real] NULL,[ft19] [real] NULL,[ft20] [real] NULL,"
 			sql=sql&"[fttx1] [nchar](20) NULL,[fttx2] [nchar](20) NULL,[fttx3] [nchar](20) NULL,[fttx4] [nchar](20) NULL,[fttx5] [nchar](20) NULL,[fttx6] [nchar](20) NULL,[fttx7] [nchar](20) NULL,[fttx8] [nchar](20) NULL,[fttx9] [nchar](20) NULL,"
 			sql=sql&"[fttx10] [nchar](20) NULL,[fttx11] [nchar](20) NULL,[fttx12] [nchar](20) NULL,[fttx13] [nchar](20) NULL,[fttx14] [nchar](20) NULL,[fttx15] [nchar](20) NULL,[fttx16] [nchar](20) NULL,[fttx17] [nchar](20) NULL,[fttx18] [nchar](20) NULL,[fttx19] [nchar](20) NULL,[fttx20] [nchar](20) NULL,"
	 		sql=sql&"[ingtot] [real] NULL,[ingsiae] [real] NULL,[bartot] [real] NULL,[barfis] [real] NULL,[barpos] [real] NULL,[IDAz] [int] NULL,[staint] [int] NULL,[starid] [int] NULL,[staoma] [int] NULL,[stain2] [int] NULL,[stari2] [int] NULL,[stagua] [int] NULL,[staass] [int] NULL,"
 			sql=sql&"CONSTRAINT [PK_DiscoGenerale] PRIMARY KEY CLUSTERED ([IDDiscoSerata] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msDiscoGenerale="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDiscoGenerale="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDiscoSerata")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'DiscoSerata')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[DiscoSerata]([IDDiscoSerata] [int] IDENTITY(1,1) NOT NULL,[DataSerata] [datetime] NULL,[IDRiga] [int] NULL,[GesPagaPersonale] [real] NULL,[GesPagaSicurezza] [real] NULL,[GesPagaExtra] [real] NULL,[GesPagaOrga1] [real] NULL,[GesPagaOrga2] [real] NULL,[GesPagaOrga3] [real] NULL,[GesPagaOrga4] [real] NULL,[GesPagaOrga5] [real] NULL,[GesPagaOrga6] [real] NULL,[GesPagaOrga7] [real] NULL,[GesPagaOrga8] [real] NULL,[GesPagaOrga9] [real] NULL,[GesPagaOrga10] [real] NULL,[GesPagaAnimaSala] [real] NULL,[GesPagaAnimaExtra1] [real] NULL,[GesPagaAnimaExtra2] [real] NULL,[GesPagaImmagine1] [real] NULL,	[GesPagaImmagine2] [real] NULL,[GesPagaImmagine3] [real] NULL,[GesPagaImmagine4] [real] NULL,[GesPagaImmagine5] [real] NULL,[GesPagaConsole1] [real] NULL,[GesPagaConsole2] [real] NULL,[GesPagaConsole3] [real] NULL,[GesPagaConsole4] [real] NULL,[GesPagaConsole5] [real] NULL,[GesPagaConsole6] [real] NULL,[GesPagaConsole7] [real] NULL,[GesPagaConsole8] [real] NULL,[GesPagaConsole9] [real] NULL,[GesPagaConsole10] [real] NULL,"
	 		sql=sql&"[GesPagaOspiti1] [real] NULL,[GesPagaOspiti1nome] [nchar](20) NULL,[GesPagaOspiti2] [real] NULL,[GesPagaOspiti2nome] [nchar](20) NULL,[GesPagaOspiti3] [real] NULL,[GesPagaOspiti3nome] [nchar](20) NULL,[GesPagaTipografia1] [real] NULL,[GesPagaTipografia1nome] [nchar](20) NULL,[GesPagaTipografia2] [real] NULL,[GesPagaTipografia2nome] [nchar](20) NULL,[GesPagaVarie1] [real] NULL,[GesPagaVarie1nome] [nchar](20) NULL,[GesPagaVarie2] [real] NULL,[GesPagaVarie2nome] [nchar](20) NULL,[GesPagaVarie3] [real] NULL,[GesPagaVarie3nome] [nchar](20) NULL,[GesPagaVarie4] [real] NULL,[GesPagaVarie4nome] [nchar](20) NULL,[GesPagaVarie5] [real] NULL,[GesPagaVarie5nome] [nchar](20) NULL,[GesIncaCasse1] [real] NULL,[GesIncaCasse2] [real] NULL,[GesIncaCasse3] [real] NULL,[GesIncaCasse4] [real] NULL,[GesIncaCasse5] [real] NULL,[GesIncaCasse6] [real] NULL,[GesIncaCasse7] [real] NULL,[GesIncaCasse8] [real] NULL,[GesIncaCasse9] [real] NULL,[GesIncaCasse10] [real] NULL,[GesIncaCasseExt1] [real] NULL,[GesIncaCasseExt2] [real] NULL,[GesIncaCasseExt3] [real] NULL,[GesIncaCasseExt4] [real] NULL,[GesIncaCasseExt5] [real] NULL,[GesIncaGesIncaVer050] [real] NULL,[GesIncaGesIncaVer1] [real] NULL,[GesIncaGesIncaVer2] [real] NULL,[GesIncaGesIncaVer5] [real] NULL,[GesIncaGesIncaVer10] [real] NULL,[GesIncaGesIncaVer20] [real] NULL,[GesIncaGesIncaVer50] [real] NULL,[GesIncaGesIncaVer100] [real] NULL,[GesIncaGesIncaVer200] [real] NULL,[GesIncaGesIncaVer500] [real] NULL,[GesIncaGesIncaVerPOS] [real] NULL,[GesIncaGesCassaIniSer] [real] NULL,[GesIncaGesCassapreli] [real] NULL,"
	 		sql=sql&"[Cas1Biglprimo1] [int] NULL,[Cas1Biglultimo1] [int] NULL,[Cas1Biglprimo2] [int] NULL,[Cas1Biglultimo2] [int] NULL,[Cas1Biglprimo3] [int] NULL,[Cas1Biglultimo3] [int] NULL,[Cas1Biglprimo4] [int] NULL,[Cas1Biglultimo4] [int] NULL,[Cas2Biglprimo1] [int] NULL,[Cas2Biglultimo1] [int] NULL,[Cas2Biglprimo2] [int] NULL,[Cas2Biglultimo2] [int] NULL,[Cas2Biglprimo3] [int] NULL,[Cas2Biglultimo3] [int] NULL,[Cas2Biglprimo4] [int] NULL,[Cas2Biglultimo4] [int] NULL,[Cas3Biglprimo1] [int] NULL,[Cas3Biglultimo1] [int] NULL,[Cas3Biglprimo2] [int] NULL,[Cas3Biglultimo2] [int] NULL,[Cas3Biglprimo3] [int] NULL,[Cas3Biglultimo3] [int] NULL,[Cas3Biglprimo4] [int] NULL,[Cas3Biglultimo4] [int] NULL,[Cas4Biglprimo1] [int] NULL,[Cas4Biglultimo1] [int] NULL,[Cas4Biglprimo2] [int] NULL,[Cas4Biglultimo2] [int] NULL,[Cas4Biglprimo3] [int] NULL,[Cas4Biglultimo3] [int] NULL,[Cas4Biglprimo4] [int] NULL,[Cas4Biglultimo4] [int] NULL,[Cas5Biglprimo1] [int] NULL,[Cas5Biglultimo1] [int] NULL,[Cas5Biglprimo2] [int] NULL,[Cas5Biglultimo2] [int] NULL,[Cas5Biglprimo3] [int] NULL,[Cas5Biglultimo3] [int] NULL,[Cas5Biglprimo4] [int] NULL,[Cas5Biglultimo4] [int] NULL,[Cas6Biglprimo1] [int] NULL,[Cas6Biglultimo1] [int] NULL,[Cas6Biglprimo2] [int] NULL,[Cas6Biglultimo2] [int] NULL,[Cas6Biglprimo3] [int] NULL,[Cas6Biglultimo3] [int] NULL,[Cas6Biglprimo4] [int] NULL,[Cas6Biglultimo4] [int] NULL,[Cas7Biglprimo1] [int] NULL,[Cas7Biglultimo1] [int] NULL,[Cas7Biglprimo2] [int] NULL,[Cas7Biglultimo2] [int] NULL,[Cas7Biglprimo3] [int] NULL,[Cas7Biglultimo3] [int] NULL,[Cas7Biglprimo4] [int] NULL,[Cas7Biglultimo4] [int] NULL,[Cas8Biglprimo1] [int] NULL,[Cas8Biglultimo1] [int] NULL,[Cas8Biglprimo2] [int] NULL,[Cas8Biglultimo2] [int] NULL,[Cas8Biglprimo3] [int] NULL,[Cas8Biglultimo3] [int] NULL,[Cas8Biglprimo4] [int] NULL,[Cas8Biglultimo4] [int] NULL,[Cas9Biglprimo1] [int] NULL,[Cas9Biglultimo1] [int] NULL,[Cas9Biglprimo2] [int] NULL,[Cas9Biglultimo2] [int] NULL,[Cas9Biglprimo3] [int] NULL,[Cas9Biglultimo3] [int] NULL,[Cas9Biglprimo4] [int] NULL,[Cas9Biglultimo4] [int] NULL,[Cas10Biglprimo1] [int] NULL,[Cas10Biglultimo1] [int] NULL,[Cas10Biglprimo2] [int] NULL,[Cas10Biglultimo2] [int] NULL,[Cas10Biglprimo3] [int] NULL,[Cas10Biglultimo3] [int] NULL,[Cas10Biglprimo4] [int] NULL,[Cas10Biglultimo4] [int] NULL,"
	 		sql=sql&"[CasCons1] [real] NULL,[CasCons2] [real] NULL,[CasCons3] [real] NULL,[CasCons4] [real] NULL,[CasCons5] [real] NULL,[CasCons6] [real] NULL,[CasCons7] [real] NULL,[CasCons8] [real] NULL,[CasCons9] [real] NULL,[CasCons10] [real] NULL,[CasFiscale1] [real] NULL,[CasFiscale2] [real] NULL,[CasFiscale3] [real] NULL,[CasFiscale4] [real] NULL,[CasFiscale5] [real] NULL,[CasFiscale6] [real] NULL,[CasFiscale7] [real] NULL,[CasFiscale8] [real] NULL,[CasFiscale9] [real] NULL,[CasFiscale10] [real] NULL,[Cas1Fon1] [int] NULL,[Cas2Fon1] [int] NULL,[Cas3Fon1] [int] NULL,[Cas4Fon1] [int] NULL,[Cas1Fon2] [int] NULL,[Cas2Fon2] [int] NULL,[Cas3Fon2] [int] NULL,[Cas4Fon2] [int] NULL,[Cas1Fon3] [int] NULL,[Cas2Fon3] [int] NULL,[Cas3Fon3] [int] NULL,[Cas4Fon3] [int] NULL,[Cas1Fon4] [int] NULL,[Cas2Fon4] [int] NULL,[Cas3Fon4] [int] NULL,[Cas4Fon4] [int] NULL,[Cas1Fon5] [int] NULL,[Cas2Fon5] [int] NULL,[Cas3Fon5] [int] NULL,[Cas4Fon5] [int] NULL,[Cas1Fon6] [int] NULL,[Cas2Fon6] [int] NULL,[Cas3Fon6] [int] NULL,[Cas4Fon6] [int] NULL,[Cas1Fon7] [int] NULL,[Cas2Fon7] [int] NULL,[Cas3Fon7] [int] NULL,[Cas4Fon7] [int] NULL,[Cas1Fon8] [int] NULL,[Cas2Fon8] [int] NULL,[Cas3Fon8] [int] NULL,[Cas4Fon8] [int] NULL,[Cas1Fon9] [int] NULL,[Cas2Fon9] [int] NULL,[Cas3Fon9] [int] NULL,[Cas4Fon9] [int] NULL,[Cas1Fon10] [int] NULL,[Cas2Fon10] [int] NULL,[Cas3Fon10] [int] NULL,[Cas4Fon10] [int] NULL,[CasPassprimo1] [int] NULL,[CasPassultimo1] [int] NULL,[CasPassprimo2] [int] NULL,[CasPassultimo2] [int] NULL,[CasPassprimo3] [int] NULL,[CasPassultimo3] [int] NULL,[CasPassprimo4] [int] NULL,[CasPassultimo4] [int] NULL,[CasPassprimo5] [int] NULL,[CasPassultimo5] [int] NULL,[CasPassprimo6] [int] NULL,[CasPassultimo6] [int] NULL,[CasPassprimo7] [int] NULL,[CasPassultimo7] [int] NULL,[CasPassprimo8] [int] NULL,[CasPassultimo8] [int] NULL,[CasPassprimo9] [int] NULL,[CasPassultimo9] [int] NULL,[CasPassprimo10] [int] NULL,[CasPassultimo10] [int] NULL,"
	 		sql=sql&"[Cas1Ver1] [int] NULL,[Cas2Ver1] [int] NULL,[Cas3Ver1] [int] NULL,[Cas4Ver1] [int] NULL,[Cas5Ver1] [int] NULL,[Cas6Ver1] [int] NULL,[Cas7Ver1] [int] NULL,[Cas8Ver1] [int] NULL,[Cas9Ver1] [int] NULL,[Cas10Ver1] [real] NULL,[Cas1Ver2] [int] NULL,[Cas2Ver2] [int] NULL,[Cas3Ver2] [int] NULL,[Cas4Ver2] [int] NULL,[Cas5Ver2] [int] NULL,[Cas6Ver2] [int] NULL,[Cas7Ver2] [int] NULL,[Cas8Ver2] [int] NULL,[Cas9Ver2] [int] NULL,[Cas10Ver2] [real] NULL,[Cas1Ver3] [int] NULL,[Cas2Ver3] [int] NULL,[Cas3Ver3] [int] NULL,[Cas4Ver3] [int] NULL,[Cas5Ver3] [int] NULL,[Cas6Ver3] [int] NULL,[Cas7Ver3] [int] NULL,[Cas8Ver3] [int] NULL,[Cas9Ver3] [int] NULL,[Cas10Ver3] [real] NULL,[Cas1Ver4] [int] NULL,[Cas2Ver4] [int] NULL,[Cas3Ver4] [int] NULL,[Cas4Ver4] [int] NULL,[Cas5Ver4] [int] NULL,[Cas6Ver4] [int] NULL,[Cas7Ver4] [int] NULL,[Cas8Ver4] [int] NULL,[Cas9Ver4] [int] NULL,[Cas10Ver4] [real] NULL,"
	 		sql=sql&"[Cas1Ver5] [int] NULL,[Cas2Ver5] [int] NULL,[Cas3Ver5] [int] NULL,[Cas4Ver5] [int] NULL,[Cas5Ver5] [int] NULL,[Cas6Ver5] [int] NULL,[Cas7Ver5] [int] NULL,[Cas8Ver5] [int] NULL,[Cas9Ver5] [int] NULL,[Cas10Ver5] [real] NULL,[Cas1Ver6] [int] NULL,[Cas2Ver6] [int] NULL,[Cas3Ver6] [int] NULL,[Cas4Ver6] [int] NULL,[Cas5Ver6] [int] NULL,[Cas6Ver6] [int] NULL,[Cas7Ver6] [int] NULL,[Cas8Ver6] [int] NULL,[Cas9Ver6] [int] NULL,[Cas10Ver6] [real] NULL,[Cas1Ver7] [int] NULL,[Cas2Ver7] [int] NULL,[Cas3Ver7] [int] NULL,[Cas4Ver7] [int] NULL,[Cas5Ver7] [int] NULL,[Cas6Ver7] [int] NULL,[Cas7Ver7] [int] NULL,[Cas8Ver7] [int] NULL,[Cas9Ver7] [int] NULL,[Cas10Ver7] [real] NULL,[Cas1Ver8] [int] NULL,[Cas2Ver8] [int] NULL,[Cas3Ver8] [int] NULL,[Cas4Ver8] [int] NULL,[Cas5Ver8] [int] NULL,[Cas6Ver8] [int] NULL,[Cas7Ver8] [int] NULL,[Cas8Ver8] [int] NULL,[Cas9Ver8] [int] NULL,[Cas10Ver8] [real] NULL,[Cas1Ver9] [int] NULL,[Cas2Ver9] [int] NULL,[Cas3Ver9] [int] NULL,[Cas4Ver9] [int] NULL,[Cas5Ver9] [int] NULL,[Cas6Ver9] [int] NULL,[Cas7Ver9] [int] NULL,[Cas8Ver9] [int] NULL,[Cas9Ver9] [int] NULL,[Cas10Ver9] [real] NULL,[Cas1Ver10] [int] NULL,[Cas2Ver10] [int] NULL,[Cas3Ver10] [int] NULL,[Cas4Ver10] [int] NULL,[Cas5Ver10] [int] NULL,[Cas6Ver10] [int] NULL,[Cas7Ver10] [int] NULL,[Cas8Ver10] [int] NULL,[Cas9Ver10] [int] NULL,[Cas10Ver10] [real] NULL,"
	 		sql=sql&"[DiscoSerataOrga1] [nchar](20) NULL,[DiscoSerataOrga2] [nchar](20) NULL,[DiscoSerataOrga3] [nchar](20) NULL,[DiscoSerataOrga4] [nchar](20) NULL,[DiscoSerataOrga5] [nchar](20) NULL,[DiscoSerataOrga6] [nchar](20) NULL,[DiscoSerataOrga7] [nchar](20) NULL,[DiscoSerataOrga8] [nchar](20) NULL,[DiscoSerataOrga9] [nchar](20) NULL,[DiscoSerataOrga10] [nchar](20) NULL,[DiscoSerataImma1] [nchar](20) NULL,[DiscoSerataImma2] [nchar](20) NULL,[DiscoSerataImma3] [nchar](20) NULL,[DiscoSerataImma4] [nchar](20) NULL,[DiscoSerataImma5] [nchar](20) NULL,[DiscoSerataConso1] [nchar](20) NULL,[DiscoSerataConso2] [nchar](20) NULL,[DiscoSerataConso3] [nchar](20) NULL,[DiscoSerataConso4] [nchar](20) NULL,[DiscoSerataConso5] [nchar](20) NULL,[DiscoSerataConso6] [nchar](20) NULL,[DiscoSerataConso7] [nchar](20) NULL,[DiscoSerataConso8] [nchar](20) NULL,[DiscoSerataConso9] [nchar](20) NULL,[DiscoSerataConso10] [nchar](20) NULL,[DiscoSerataCassa1] [nchar](20) NULL,[DiscoSerataCassa2] [nchar](20) NULL,[DiscoSerataCassa3] [nchar](20) NULL,[DiscoSerataCassa4] [nchar](20) NULL,[DiscoSerataCassa5] [nchar](20) NULL,[DiscoSerataCassa6] [nchar](20) NULL,[DiscoSerataCassa7] [nchar](20) NULL,[DiscoSerataCassa8] [nchar](20) NULL,[DiscoSerataCassa9] [nchar](20) NULL,[DiscoSerataCassa10] [nchar](20) NULL,[DiscoSerataCassaEx1] [nchar](20) NULL,[DiscoSerataCassaEx2] [nchar](20) NULL,[DiscoSerataCassaEx3] [nchar](20) NULL,[DiscoSerataCassaEx4] [nchar](20) NULL,[DiscoSerataCassaEx5] [nchar](20) NULL,[IDAz] [int] NULL,"
	 		sql=sql&"CONSTRAINT [PK_DiscoSerata] PRIMARY KEY CLUSTERED ([IDDiscoSerata] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msDiscoSerata="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDiscoSerata="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDiscoSerataParametri")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'DiscoSerataParametri')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[DiscoSerataParametri]([DiscoSerataOrga1] [nchar](20) NULL,[DiscoSerataOrga2] [nchar](20) NULL,[DiscoSerataOrga3] [nchar](20) NULL,[DiscoSerataOrga4] [nchar](20) NULL,[DiscoSerataOrga5] [nchar](20) NULL,[DiscoSerataOrga6] [nchar](20) NULL,[DiscoSerataOrga7] [nchar](20) NULL,[DiscoSerataOrga8] [nchar](20) NULL,[DiscoSerataOrga9] [nchar](20) NULL,[DiscoSerataOrga10] [nchar](20) NULL,[DiscoSerataImma1] [nchar](20) NULL,[DiscoSerataImma2] [nchar](20) NULL,[DiscoSerataImma3] [nchar](20) NULL,[DiscoSerataImma4] [nchar](20) NULL,[DiscoSerataImma5] [nchar](20) NULL,[DiscoSerataConso1] [nchar](20) NULL,[DiscoSerataConso2] [nchar](20) NULL,[DiscoSerataConso3] [nchar](20) NULL,[DiscoSerataConso4] [nchar](20) NULL,[DiscoSerataConso5] [nchar](20) NULL,[DiscoSerataConso6] [nchar](20) NULL,[DiscoSerataConso7] [nchar](20) NULL,[DiscoSerataConso8] [nchar](20) NULL,[DiscoSerataConso9] [nchar](20) NULL,[DiscoSerataConso10] [nchar](20) NULL,"
	 		sql=sql&"[DiscoSerataCassa1] [nchar](20) NULL,[DiscoSerataCassa2] [nchar](20) NULL,[DiscoSerataCassa3] [nchar](20) NULL,[DiscoSerataCassa4] [nchar](20) NULL,[DiscoSerataCassa5] [nchar](20) NULL,[DiscoSerataCassa6] [nchar](20) NULL,[DiscoSerataCassa7] [nchar](20) NULL,[DiscoSerataCassa8] [nchar](20) NULL,[DiscoSerataCassa9] [nchar](20) NULL,[DiscoSerataCassa10] [nchar](20) NULL,[DiscoSerataCassaEx1] [nchar](20) NULL,[DiscoSerataCassaEx2] [nchar](20) NULL,[DiscoSerataCassaEx3] [nchar](20) NULL,[DiscoSerataCassaEx4] [nchar](20) NULL,[DiscoSerataCassaEx5] [nchar](20) NULL,[CasConsDefault1] [real] NULL,[CasConsDefault2] [real] NULL,[CasConsDefault3] [real] NULL,[CasConsDefault4] [real] NULL,[CasConsDefault5] [real] NULL,[CasConsDefault6] [real] NULL,[CasConsDefault7] [real] NULL,[CasConsDefault8] [real] NULL,[CasConsDefault9] [real] NULL,[CasConsDefault10] [real] NULL,[IDAz] [int] NULL) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msDiscoSerataParametri="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDiscoSerataParametri="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vDitte")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Ditte')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Ditte]("
	 		sql=sql&"[IDDitta] [int] IDENTITY(1,1) NOT NULL,"
	 		sql=sql&"[Ditta] [nvarchar](30) NULL,"
	 		sql=sql&"[Para1] [tinyint] NULL,"
	 		sql=sql&"[Para2] [tinyint] NULL,"
	 		sql=sql&"[Para3] [tinyint] NULL,"
	 		sql=sql&"[Para4] [tinyint] NULL,"
	 		sql=sql&"[Tipo] [tinyint] NULL,"
	 		sql=sql&"[Telef1] [nvarchar](11) NULL,"
	 		sql=sql&"[Telef2] [nvarchar](11) NULL,"
	 		sql=sql&"[Fax] [nvarchar](11) NULL,"
	 		sql=sql&"[CodFisc] [nvarchar](16) NULL,"
	 		sql=sql&"[PIVA] [nvarchar](11) NULL,"
	 		sql=sql&"[Indirizzo] [nvarchar](30) NULL,"
	 		sql=sql&"[Citta] [nvarchar](25) NULL,"
	 		sql=sql&"[Rapporti] [nvarchar](50) NULL,"
 	 		sql=sql&"[IDAz] [int] NULL,"
 			sql=sql&"CONSTRAINT [PK_Ditte] PRIMARY KEY CLUSTERED ([IDDitta] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msDitte="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msDitte="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vElementi")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Elementi')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Elementi]("
			sql=sql&"[IDELEMENTO] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDTIPO] [int] NULL,"
			sql=sql&"[ELEMENTO] [nvarchar](50) NULL,"
			sql=sql&"[OKRIV] [bit] NULL,"
			sql=sql&"[NoCod] [bit] NULL,"
			sql=sql&"[OKLIS] [bit] NULL,"
			sql=sql&"[OKINT] [bit] NULL,"
			sql=sql&"[IDMarca] [int] NULL,"
			sql=sql&"[OKOBS] [bit] NULL,"
			sql=sql&"[volume] [int] NULL,"
			sql=sql&"[ARTcodice] [nchar](50) NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Elementi] PRIMARY KEY CLUSTERED ([IDELEMENTO] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msElementi="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msElementi="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vFatClie1")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'FatClie1')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[FatClie1]("
			sql=sql&"[IDFat] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDCliente] [int] NULL,"
			sql=sql&"[Intestazione] [nvarchar](50) NULL,"
			sql=sql&"[Intriga2] [nvarchar](50) NULL,"
			sql=sql&"[Intriga3] [nvarchar](50) NULL,"
			sql=sql&"[Intriga4] [nvarchar](50) NULL,"
			sql=sql&"[Documento] [nvarchar](20) NULL,"
			sql=sql&"[PIva] [nvarchar](16) NULL,"
			sql=sql&"[Pagamento] [nvarchar](150) NULL,"
			sql=sql&"[Numero] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[ScontoApp] [real] NULL,"
			sql=sql&"[SpeseVarie] [real] NULL,"
			sql=sql&"[Acconto] [real] NULL,"
			sql=sql&"[Data Scontrino] [datetime] NULL,"
			sql=sql&"[Numero Scontrino] [nvarchar](10) NULL,"
			sql=sql&"[Importo Scontrino] [real] NULL,"
			sql=sql&"[Trasferito] [bit] NULL,"
			sql=sql&"[BeniAsp] [nvarchar](20) NULL,"
			sql=sql&"[BeniColli] [smallint] NULL,"
			sql=sql&"[BeniConducente] [nvarchar](50) NULL,"
			sql=sql&"[IDOrd] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_FatClie1] PRIMARY KEY CLUSTERED ([IDFat] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msFatClie1="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msFatClie1="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vFatClie2")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'FatClie2')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[FatClie2]("
			sql=sql&"[IDFat2] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDFat] [int] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Qta] [int] NULL,"
			sql=sql&"[Prezzo] [real] NULL,"
			sql=sql&"[Sconto] [real] NULL,"
			sql=sql&"[Iva] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_FatClie2] PRIMARY KEY CLUSTERED ([IDFat2] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msFatClie2="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msFatClie2="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vFatGenere")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'FatGenere')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[FatGenere]("
			sql=sql&"[IdFatGenere] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Genere] [nchar](20) NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_FatGenere] PRIMARY KEY CLUSTERED ([IdFatGenere] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msFatGenere="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msFatGenere="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vFatture")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Fatture')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Fatture]("
			sql=sql&"[IDMastro] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDMastro2] [int] NULL,"
			sql=sql&"[IDDitta] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[NumeroFat] [nvarchar](10) NULL,"
			sql=sql&"[Importo] [real] NULL,"
			sql=sql&"[Impnoiv] [real] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Mark] [bit] NULL,"
			sql=sql&"[Genere] [tinyint] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Fatture] PRIMARY KEY CLUSTERED ([IDMastro] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msFatture="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msFatture="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vFinanziamenti")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Finanziamenti')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Finanziamenti]("
			sql=sql&"[IDFinanziamento] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDCliente] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Importo] [real] NULL,"
			sql=sql&"[Rate] [tinyint] NULL,"
			sql=sql&"[Note] [nvarchar](max) NULL,"
			sql=sql&"[Ok] [bit] NULL,"
			sql=sql&"[Operazione] [tinyint] NULL,"
			sql=sql&"[IDFinanziaria] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Finanziamenti] PRIMARY KEY CLUSTERED ([IDFinanziamento] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]"
			
	 		rs.open sql,conn
			msFinanziamenti="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msFinanziamenti="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vFinanziarie")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Finanziarie')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Finanziarie]("
			sql=sql&"[IDFinanziaria] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Finanziaria] [nvarchar](20) NULL,"
			sql=sql&"[PrNo] [bit] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
 			sql=sql&"CONSTRAINT [PK_Finanziarie] PRIMARY KEY CLUSTERED ([IDFinanziaria] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msFinanziarie="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msFinanziarie="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vListini")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Listini')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Listini]("
			sql=sql&"[IDLISTINI] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDDITTA] [int] NULL,"
			sql=sql&"[IDTIPO] [int] NULL,"
			sql=sql&"[IDELEMENTO] [int] NULL,"
			sql=sql&"[PREZZO] [real] NULL,"
			sql=sql&"[VARIAZIONE] [smallint] NULL,"
			sql=sql&"[LOGICO] [real] NULL,"
			sql=sql&"[MinQta] [smallint] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Listini] PRIMARY KEY CLUSTERED ([IDLISTINI] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msListini="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msListini="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vMarca")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Marca')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Marca]("
			sql=sql&"[IDMarca] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Marca] [nvarchar](50) NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Marca] PRIMARY KEY CLUSTERED ([IDMarca] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msMarca="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msMarca="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vMastro")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Mastro')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Mastro]("
			sql=sql&"[IDMastro] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDDitta] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Operazione] [tinyint] NULL,"
			sql=sql&"[Dare] [real] NULL,"
			sql=sql&"[Avere] [real] NULL,"
			sql=sql&"[Mark] [bit] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Mastro] PRIMARY KEY CLUSTERED ([IDMastro] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msMastro="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msMastro="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vMerce")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Merce')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Merce]("
			sql=sql&"[IDmagazzino] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Codice] [int] NULL,"
			sql=sql&"[TIPO] [nvarchar](50) NULL,"
			sql=sql&"[ELEMENTO] [nvarchar](50) NULL,"
			sql=sql&"[Importo] [real] NULL,"
			sql=sql&"[IDFat] [int] NULL,"
			sql=sql&"[IDFatvec] [int] NULL,"
			sql=sql&"[IDTipo] [int] NULL,"
			sql=sql&"[IDElemento] [int] NULL,"
			sql=sql&"[Posizione] [tinyint] NULL,"
			sql=sql&"[IDCliente] [int] NULL,"
			sql=sql&"[CodTra] [int] NULL,"
			sql=sql&"[DataTra] [datetime] NULL,"
			sql=sql&"[IDOrdine] [int] NULL,"
			sql=sql&"[Bilancio] [bit] NULL,"
			sql=sql&"[DataBila] [datetime] NULL,"
			sql=sql&"[CodAssi] [int] NULL,"
			sql=sql&"[DataAssi] [datetime] NULL,"
			sql=sql&"[DesAssi] [nvarchar](30) NULL,"
			sql=sql&"[IntOK] [bit] NULL,"
			sql=sql&"[IDPoint] [int] NULL,"
			sql=sql&"[IDBolTra] [int] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Merce] PRIMARY KEY CLUSTERED ([IDmagazzino] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
	 		sql="ALTER TABLE [dbo].[Merce] ADD  CONSTRAINT [DF_Merce_Posizione]  DEFAULT ((0)) FOR [Posizione]"
	 		rs.open sql,conn
			msMerce="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msMerce="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vMovCli")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'MovCli')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[MovCli]("
			sql=sql&"[IDMovCli] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDCliente] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Operazione] [tinyint] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[NoteBolla] [nvarchar](max) NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_MovCli] PRIMARY KEY CLUSTERED ([IDMovCli] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]"
			
	 		rs.open sql,conn
			msMovCli="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msMovCli="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vProggressivi")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Proggressivi')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Proggressivi]("
			sql=sql&"[IDProggressivi] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[CodMaga] [int] NULL,"
			sql=sql&"[NumAssistenza] [int] NULL,"
			sql=sql&"[NumOrdine] [int] NULL,"
			sql=sql&"[OrdBanc] [int] NULL,"
			sql=sql&"[Trasferimento] [int] NULL,"
			sql=sql&"[ricarico] [int] NULL,"
			sql=sql&"[PredBanca] [int] NULL,"
			sql=sql&"[PredFina] [int] NULL,"
			sql=sql&"[tipovistafat] [int] NULL,"
			sql=sql&"[tipovistafat2] [int] NULL,"
			sql=sql&"[ivabase] [int] NULL,"
			sql=sql&"[IDAz] [int] NULL"
			sql=sql&") ON [PRIMARY]"
			
	 		rs.open sql,conn
			msProggressivi="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msProggressivi="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if
	
	if request.form("vProtesti")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Protesti')"

	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Protesti]("
			sql=sql&"[IDProt] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDBanca] [int] NULL,"
			sql=sql&"[IDDitta] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Importo] [real] NULL,"
			sql=sql&"[Descrizione] [nvarchar](50) NULL,"
			sql=sql&"[Mark] [bit] NULL,"
		 	sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Protesti] PRIMARY KEY CLUSTERED ([IDProt] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"

	 		rs.open sql,conn
			msProtesti="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msProtesti="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vRelFat")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'RelFat')"

	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[RelFat]("
			sql=sql&"[IDRelFat] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDDaAv] [int] NULL,"
			sql=sql&"[IDFat1] [int] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_RelFat] PRIMARY KEY CLUSTERED ([IDRelFat] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"

	 		rs.open sql,conn
			msRelFat="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msRelFat="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vScheda")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Scheda')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Scheda]("
			sql=sql&"[IdRiga] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDCliente] [int] NULL,"
			sql=sql&"[Numero] [int] NULL,"
			sql=sql&"[Data] [datetime] NULL,"
			sql=sql&"[Operazione] [tinyint] NULL,"
			sql=sql&"[Impnoiv] [real] NULL,"
			sql=sql&"[Dare] [real] NULL,"
			sql=sql&"[Note Ordine] [nvarchar](max) NULL,"
			sql=sql&"[noteriga] [char](50) NULL,"
			sql=sql&"[IDDipendente] [int] NULL,"
			sql=sql&"[Genere] [tinyint] NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Scheda] PRIMARY KEY CLUSTERED ([IdRiga] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]"
			
	 		rs.open sql,conn
			msScheda="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msScheda="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vTipo")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'Tipo')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[Tipo]("
			sql=sql&"[IDTIPO] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[TIPO] [nvarchar](50) NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_Tipo] PRIMARY KEY CLUSTERED ([IDTIPO] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msTipo="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msTipo="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vSysConn")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'SysConn')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[SysConn]("
			sql=sql&"[IDSysConn] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[SysConn] [nvarchar](250) NULL,"
			sql=sql&"[SysConnName] [nvarchar](50) NULL,"
 			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_SysConn] PRIMARY KEY CLUSTERED ([IDSysConn] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msSysConn="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msSysConn="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	
	
	if request.form("vSysConnRel")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'SysConnRel')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[SysConnRel]("
			sql=sql&"[IdSysConnRel] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IdSysUtenti] [int] NULL,"
			sql=sql&"[IDSysConn] [int] NULL,"
			sql=sql&"[accesstxt] [nchar](250) NULL,"
  			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_SysConnRel] PRIMARY KEY CLUSTERED ([IdSysConnRel] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msSysConnRel="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msSysConnRel="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vSysUtenti")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'SysUtenti')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[SysUtenti]("
			sql=sql&"[IDSysUtenti] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[login] [nvarchar](50) NULL,"
			sql=sql&"[password] [nvarchar](50) NULL,"
			sql=sql&"[Poi] [nvarchar](50) NULL,"
			sql=sql&"[IDp] [int] NULL,"
			sql=sql&"[accesstxt] [nvarchar](50) NULL,"
			sql=sql&"[Syslevel] [tinyint] NULL,"
			sql=sql&"[nome] [nvarchar](50) NULL,"
			sql=sql&"[cognome] [nvarchar](50) NULL,"
			sql=sql&"[ditta] [nvarchar](50) NULL,"
			sql=sql&"[indirizzo] [nvarchar](50) NULL,"
			sql=sql&"[cap] [nvarchar](50) NULL,"
			sql=sql&"[citta] [nvarchar](50) NULL,"
			sql=sql&"[provincia] [nvarchar](50) NULL,"
			sql=sql&"[datacreazione] [nvarchar](50) NULL,"
			sql=sql&"[email] [nvarchar](50) NULL,"
			sql=sql&"[telefono] [nvarchar](50) NULL,"
			sql=sql&"[fax] [nvarchar](50) NULL,"
			sql=sql&"[cellulare] [nvarchar](50) NULL,"
			sql=sql&"[SysConn] [nvarchar](250) NULL,"
			sql=sql&"[IDSysMaster] [int] NULL,"
   			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_SysUtenti] PRIMARY KEY CLUSTERED ([IDSysUtenti] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			
	 		rs.open sql,conn
			msSysUtenti="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msSysUtenti="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vSysAcceUte")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'SysAcceUte')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[SysAcceUte]("
			sql=sql&"[IDSysAcceUte] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDSysUtenti] [int] NULL,"
			sql=sql&"[DataSysAcce] [datetime] NULL,"
			sql=sql&"[IPSysAcce] [nchar](20) NULL,"
			sql=sql&"CONSTRAINT [PK_SysAcceUte] PRIMARY KEY CLUSTERED([IDSysAcceUte] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
	 	
			rs.open sql,conn
			msSysAcceUte="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msSysAcceUte="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vweblis")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'weblis')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[weblis]("
			sql=sql&"[IDweblis] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[ARTcodice] [nchar](50) NULL,"
			sql=sql&"[scheda] [nvarchar](max) NULL,"
			sql=sql&"[descrizione] [nvarchar](max) NULL,"
			sql=sql&"[rotation] [bit] NULL,"
			sql=sql&"[linkAGG] [nchar](200) NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"[linkExe] [bit] NULL,"
			sql=sql&"[costoweb] [real] NULL,"
			sql=sql&"[dispo] [int] NULL,"
			sql=sql&"[IDwebtipo2] [int] NULL,"
			sql=sql&"[dataagg] [datetime] NULL,"
			sql=sql&"[listinoweb] [real] NULL,"
			sql=sql&"[dataofferta] [datetime] NULL,"
			sql=sql&"CONSTRAINT [PK_weblis] PRIMARY KEY CLUSTERED([IDweblis] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]"
			rs.open sql,conn
			msweblis="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			msweblis="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebmarca")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webmarca')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webmarca]("
			sql=sql&"[IDWebmarca] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Marca] [nchar](50) NULL,"
			sql=sql&"[linkmarca] [nchar](40) NULL,"
			sql=sql&"[IDAz] [int] NULL"
			sql=sql&") ON [PRIMARY]"
			rs.open sql,conn
			mswebmarca="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebmarca="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebordini")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webordini')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webordini]("
			sql=sql&"[Idordine] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Idutente] [int] NULL,"
			sql=sql&"[ordataordine] [datetime] NULL,"
			sql=sql&"[oremail] [nchar](50) NULL,"
			sql=sql&"[orricarico] [int] NULL,"
			sql=sql&"[orfintesta] [nchar](50) NULL,"
			sql=sql&"[orfintesta1] [nchar](50) NULL,"
			sql=sql&"[orfintesta2] [nchar](50) NULL,"
			sql=sql&"[orfindirizzo] [nchar](50) NULL,"
			sql=sql&"[orfcap] [nchar](5) NULL,"
			sql=sql&"[orfcitta] [nchar](40) NULL,"
			sql=sql&"[orfprovincia] [nchar](2) NULL,"
			sql=sql&"[orfiva] [nchar](20) NULL,"
			sql=sql&"[orfcf] [nchar](20) NULL,"
			sql=sql&"[orsintesta] [nchar](50) NULL,"
			sql=sql&"[orsintesta1] [nchar](50) NULL,"
			sql=sql&"[orsintesta2] [nchar](50) NULL,"
			sql=sql&"[orsindirizzo] [nchar](50) NULL,"
			sql=sql&"[orscap] [nchar](5) NULL,"
			sql=sql&"[orscitta] [nchar](40) NULL,"
			sql=sql&"[orsprovincia] [nchar](2) NULL,"
			sql=sql&"[ortelefono] [nchar](20) NULL,"
			sql=sql&"[orcellulare] [nchar](20) NULL,"
			sql=sql&"[orfax] [nchar](20) NULL,"
			sql=sql&"[oremail2] [nchar](50) NULL,"
			sql=sql&"[ornote] [nvarchar](max) NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"[shipmode] [nchar](10) NULL,"
			sql=sql&"[tipopaga] [nchar](2) NULL,"
			sql=sql&"[orstato] [int] NULL,"
			sql=sql&"[pagaok] [bit] NULL,"
			sql=sql&"[evasione] [nchar](20) NULL,"
			sql=sql&"CONSTRAINT [PK_webordini] PRIMARY KEY CLUSTERED([Idordine] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]"
			rs.open sql,conn
			mswebordini="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebordini="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebordinidet")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webordinidet')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webordinidet]("
			sql=sql&"[idordinedet] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDordine] [int] NULL,"
			sql=sql&"[orcodice] [nchar](50) NULL,"
			sql=sql&"[ordesc] [nchar](50) NULL,"
			sql=sql&"[orbrand] [nchar](50) NULL,"
			sql=sql&"[orqta] [int] NULL,"
			sql=sql&"[orprezzo] [real] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_webordinidet] PRIMARY KEY CLUSTERED([idordinedet] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			rs.open sql,conn
			mswebordinidet="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebordinidet="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebparabase")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webparabase')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webparabase]("
			sql=sql&"[IDwebparabase] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[ricapub] [int] NULL,"
			sql=sql&"[optarrotonda1] [bit] NULL,"
			sql=sql&"[optarrotonda2] [bit] NULL,"
			sql=sql&"[ivaesclusa] [bit] NULL,"
			sql=sql&"[iva] [int] NULL,"
			sql=sql&"[offertesumain] [bit] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_webparabase] PRIMARY KEY CLUSTERED([IDwebparabase] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			rs.open sql,conn
			mswebparabase="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebparabase="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebprebolla")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webprebolla')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webprebolla]("
			sql=sql&"[IDwebprebolla] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[numprebolla] [int] NULL,"
			sql=sql&"[Datainvio] [datetime] NULL,"
			sql=sql&"[emailinvio] [nchar](40) NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"[tipopaga] [nchar](2) NULL,"
			sql=sql&"[IdRiga] [int] NULL,"
			sql=sql&"[IDdaav] [int] NULL,"
			sql=sql&"[datapaga] [datetime] NULL,"
			sql=sql&"CONSTRAINT [PK_webprebolla] PRIMARY KEY CLUSTERED([IDwebprebolla] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			rs.open sql,conn
			mswebprebolla="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebprebolla="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebprebolladet")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webprebolladet')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webprebolladet]("
			sql=sql&"[IDwebprebolladet] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[idordinedet] [int] NULL,"
			sql=sql&"[numprebolla] [int] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_webprebolladet] PRIMARY KEY CLUSTERED([IDwebprebolladet] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			rs.open sql,conn
			mswebprebolladet="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebprebolladet="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebric")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webric')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webric]("
			sql=sql&"[IDwebric] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[Artcodice] [nchar](50) NULL,"
			sql=sql&"[matrice] [nchar](50) NULL,"
			sql=sql&"[valore] [nchar](100) NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_webric] PRIMARY KEY CLUSTERED([IDwebric] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			rs.open sql,conn
			mswebric="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebric="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebtipo2")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webtipo2')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webtipo2]("
			sql=sql&"[IDwebtipo2] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[IDtipo] [int] NULL,"
			sql=sql&"[tipo2] [nchar](40) NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"[linkAGG] [nchar](150) NULL,"
			sql=sql&"CONSTRAINT [PK_webtipo2] PRIMARY KEY CLUSTERED([IDwebtipo2] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			rs.open sql,conn
			mswebtipo2="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebtipo2="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vwebutenti")="ON" then
		sql="SELECT 1 AS istabella FROM INFORMATION_SCHEMA.TABLES WHERE (TABLE_SCHEMA = 'dbo') AND (TABLE_NAME = 'webutenti')"
	 	rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="CREATE TABLE [dbo].[webutenti]("
			sql=sql&"[idutente] [int] IDENTITY(1,1) NOT NULL,"
			sql=sql&"[utente] [nchar](20) NULL,"
			sql=sql&"[password] [nchar](20) NULL,"
			sql=sql&"[email] [nchar](50) NULL,"
			sql=sql&"[ricarico] [int] NULL,"
			sql=sql&"[livello] [int] NULL,"
			sql=sql&"[datacreazione] [date] NULL,"
			sql=sql&"[confermato] [bit] NULL,"
			sql=sql&"[IDAz] [int] NULL,"
			sql=sql&"[fintesta] [nchar](50) NULL,"
			sql=sql&"[fintesta1] [nchar](50) NULL,"
			sql=sql&"[findirizzo] [nchar](50) NULL,"
			sql=sql&"[fcap] [nchar](5) NULL,"
			sql=sql&"[fcitta] [nchar](40) NULL,"
			sql=sql&"[fprovincia] [nchar](2) NULL,"
			sql=sql&"[sintesta] [nchar](50) NULL,"
			sql=sql&"[sintesta1] [nchar](50) NULL,"
			sql=sql&"[sindirizzo] [nchar](50) NULL,"
			sql=sql&"[scap] [nchar](5) NULL,"
			sql=sql&"[scitta] [nchar](40) NULL,"
			sql=sql&"[sprovincia] [nchar](2) NULL,"
			sql=sql&"[email2] [nchar](50) NULL,"
			sql=sql&"[telefono] [nchar](20) NULL,"
			sql=sql&"[cellulare] [nchar](20) NULL,"
			sql=sql&"[fax] [nchar](20) NULL,"
			sql=sql&"[fiva] [nchar](20) NULL,"
			sql=sql&"[fcf] [nchar](20) NULL,"
			sql=sql&"[fnazione] [nchar](20) NULL,"
			sql=sql&"[snazione] [nchar](20) NULL,"
			sql=sql&"[fintesta2] [nchar](50) NULL,"
			sql=sql&"[sintesta2] [nchar](50) NULL,"
			sql=sql&"[IDClienti] [int] NULL,"
			sql=sql&"[sag] [int] NULL,"
			sql=sql&"CONSTRAINT [PK_webutenti] PRIMARY KEY CLUSTERED([idutente] ASC)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]) ON [PRIMARY]"
			rs.open sql,conn
			mswebutenti="<font color=""#336600"">Database Creato</font>"
		else
			rs.close
			mswebutenti="<font color=""#CC0000"">Database già presente</font>"
		end if
	end if	

	if request.form("vpopparametri")="ON" then
		sql="SELECT IDAz FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
		rs.open sql,conn
		if rs.EOF then
			rs.close
			sql="INSERT INTO Proggressivi (CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase, IDAz) VALUES (1,1," & (Year(Date())* 10000)+1 & ",1,1,20,1,1,1,1,21," & IDAz & "); " 
			rs.open sql,conn
			mspopparametri="<font color=""#336600"">Progressivi Popolati</font>"
		else
			rs.close
			mspopparametri="<font color=""#CC0000"">Progressivi già presenti per IDAz</font>"
		end if
	end if


end if

%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">CREA TABELLE</div>
</div>
<div style="position:absolute; top:60px;left:160px; width:805px;">

<form method="POST" id="formoptmaster" action="index.asp?page=console&consoleact=30&act=1">
	<div style="position:absolute; top:30px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vanagrafico" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Anagrafico</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msanagrafico)%></div></div>
	<div style="position:absolute; top:50px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vArchDocu" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">ArchDocu</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msArchDocu)%></div></div>
	<div style="position:absolute; top:70px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vArchFat" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">ArchFat</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msArchFat)%></div></div>
	<div style="position:absolute; top:90px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vBanca" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Banca</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msBanca)%></div></div>
	<div style="position:absolute; top:110px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vBanca1" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Banca1</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msBanca1)%></div></div>
	<div style="position:absolute; top:130px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vBanca2" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Banca2</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msBanca2)%></div></div>
	<div style="position:absolute; top:150px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vCesDitte" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">CesDitte</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msCesDitte)%></div></div>
	<div style="position:absolute; top:170px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vChiusureFiscali" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">ChiusureFiscali</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msChiusureFiscali)%></div></div>
	<div style="position:absolute; top:190px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDaAv" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">DaAv</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDaAv)%></div></div>
	<div style="position:absolute; top:210px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDDTClie1" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">DDTClie1</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDDTClie1)%></div></div>
	<div style="position:absolute; top:230px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDDTClie2" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">DDTClie2</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDDTClie2)%></div></div>
	<div style="position:absolute; top:250px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDipendenti" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Dipendenti</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDipendenti)%></div></div>
	<div style="position:absolute; top:270px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDiscoGenerale" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">DiscoGenerale</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDiscoGenerale)%></div></div>
	<div style="position:absolute; top:290px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDiscoSerata" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">DiscoSerata</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDiscoSerata)%></div></div>
	<div style="position:absolute; top:310px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDiscoSerataParametri" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">DiscoSerataParametri</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDiscoSerataParametri)%></div></div>
	<div style="position:absolute; top:330px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vDitte" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Ditte</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msDitte)%></div></div>
	<div style="position:absolute; top:350px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vElementi" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Elementi</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msElementi)%></div></div>
	<div style="position:absolute; top:370px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vFatClie1" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">FatClie1</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msFatClie1)%></div></div>
	<div style="position:absolute; top:390px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vFatClie2" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">FatClie2</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msFatClie2)%></div></div>
	<div style="position:absolute; top:410px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vFatGenere" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">FatGenere</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msFatGenere)%></div></div>
	<div style="position:absolute; top:430px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vFatture" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Fatture</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msFatture)%></div></div>
	<div style="position:absolute; top:450px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vFinanziamenti" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Finanziamenti</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msFinanziamenti)%></div></div>
	<div style="position:absolute; top:470px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vFinanziarie" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Finanziarie</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msFinanziarie)%></div></div>
	<div style="position:absolute; top:490px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vListini" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Listini</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msListini)%></div></div>
	<div style="position:absolute; top:510px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vMarca" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Marca</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msMarca)%></div></div>
	<div style="position:absolute; top:530px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vMastro" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Mastro</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msMastro)%></div></div>
	<div style="position:absolute; top:550px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vMerce" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Merce</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msMerce)%></div></div>
	<div style="position:absolute; top:570px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vMovCli" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">MovCli</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msMovCli)%></div></div>
	<div style="position:absolute; top:590px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vProggressivi" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Proggressivi</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msProggressivi)%></div></div>
	<div style="position:absolute; top:610px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vProtesti" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Protesti</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msProtesti)%></div></div>
	<div style="position:absolute; top:630px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vRelFat" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">RelFat</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msRelFat)%></div></div>
	<div style="position:absolute; top:650px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vScheda" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Scheda</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msScheda)%></div></div>
	<div style="position:absolute; top:670px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vTipo" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Tipo</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msTipo)%></div></div>
	<div style="position:absolute; top:690px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vSysAcceUte" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">SysAcceUte</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msSysAcceUte)%></div></div>
	<div style="position:absolute; top:710px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vSysConn" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">SysConn</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msSysConn)%></div></div>
	<div style="position:absolute; top:730px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vSysConnRel" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">SysConnRel</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msSysConnRel)%></div></div>
	<div style="position:absolute; top:750px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vSysUtenti" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">SysUtenti</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msSysUtenti)%></div></div>
	<div style="position:absolute; top:770px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vweblis" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">weblis</div><div style="position:absolute; top:0px; left:125px;"><%response.write(msweblis)%></div></div>
	<div style="position:absolute; top:790px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebmarca" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webmarca</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebmarca)%></div></div>
	<div style="position:absolute; top:810px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebordini" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webordini</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebordini)%></div></div>
	<div style="position:absolute; top:830px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebordinidet" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webordinidet</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebordinidet)%></div></div>
	<div style="position:absolute; top:850px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebparabase" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webparabase</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebparabase)%></div></div>
	<div style="position:absolute; top:870px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebprebolla" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webprebolla</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebprebolla)%></div></div>
	<div style="position:absolute; top:890px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebprebolladet" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webprebolladet</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebprebolladet)%></div></div>
	<div style="position:absolute; top:910px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebric" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webric</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebric)%></div></div>
	<div style="position:absolute; top:930px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebtipo2" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webtipo2</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebtipo2)%></div></div>
	<div style="position:absolute; top:950px; left:10px; width: 300px; height: 10px"><input type="checkbox" name="vwebutenti" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">webutenti</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mswebutenti)%></div></div>

	<div style="position:absolute; top:30px; left:250px; width: 300px; height: 10px">IDAz:<%response.write(IDAz )%></div>
	<div style="position:absolute; top:50px; left:250px; width: 500px; height: 20px">Conn:<%response.write(conn)%></div>
	<div style="position:absolute; top:100px; left:250px; width: 300px; height: 10px"><input type="checkbox" name="vpopparametri" value="ON" style="width: 10; height: 10"><div style="position:absolute; top:0px; left:15px;">Popola Progressivi</div><div style="position:absolute; top:0px; left:125px;"><%response.write(mspopparametri)%></div></div>
	
	
	
	<input type="hidden" id="vmodconf" name="vmodconf" value="creatable">

	<div class="tasto_base" style="top:150px; left:250px;width:70px;"><input type="submit" value="Invia" name="B1"><p align="center"><a href="#" onclick="$('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);"><font face="Arial" color="#000000" size="1" >Crea DB</font></a></div>
	<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:10px; left:220px; width: 800px; height: 600px"></div>
	<div id="tastoconfdel" style="display:none; position:absolute;background: url(images/tastobasedx250x50.jpg) no-repeat; top:110px; right:0px; width: 0px; height: 50px; ">
	<div style="position:absolute; top:10px; left:10px;color:#000000">Confermi Creazione Database?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20; height: 12; background: #336600; color=#FFFFFF;">
	<p align="center"><a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="formoptmaster.submit();">SI</a></div><div style="position:absolute; top:25px; left:100px; width: 20; height: 12 ;background: #800000;">
	<p align="center"><a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div></font>
	</div>
</form>
</div>
<%
end if
%>
</div>