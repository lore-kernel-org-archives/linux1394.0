From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: Allocating isochronous channel
Message-Id: <20050204095239.098bfea6.hvilleneuve@cvds.com>
In-Reply-To: <6C619789D6357C40AF45D739DF78FAAA35BD51@vwagwox00008.vw.vwg>
References: <6C619789D6357C40AF45D739DF78FAAA35BD51@vwagwox00008.vw.vwg>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  4 06:53:15 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Have a look at libiec61883 for a way to allocate channels. More specificall=
y, look in the cmp.c source file for the iec61883_channel_modify() function.

	Hugo.


On Fri, 4 Feb 2005 15:37:39 +0100
"Girndt, Lars (K-EFE)" <lars.girndt@volkswagen.de> wrote:

> Hello,
>=20
> I'm investigating real-time communication with firewire for my diploma
> thesis. At the moment i'm trying to setup an isochronous channel. I alrea=
dy
> know, that i have to query the irm with read and lock to aquire a channel=
.=20
>=20
> Are there already any api calls implemented to allocate a channel or do i
> have to do it by myself? And in the latter case: i've already tried this =
by
> calling
>=20
> hpsb_read(host,host->irm_id,generation, CSR_CHANNELS_AVAILABLE_HI,
> 		    &val,sizeof(quadlet_t));
>=20
> but somehow it ain't work. Could you explain me, what i have done wrong?
>=20
> With regards,
>=20
> Lars Girndt
>=20
> ----
>=20
> Lars Girndt
> Volkswagen AG
> Electronic Research
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by: IntelliVIEW -- Interactive Reporting
> Tool for open source databases. Create drag-&-drop reports. Save time
> by over 75%! Publish reports on the web. Export to DOC, XLS, RTF, etc.
> Download a FREE copy at http://www.intelliview.com/go/osdn_nl
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel


--=20
------------------------------------
 Hugo Villeneuve
 Concepteur de produits, mat=E9riel /
 Product developer, hardware

 CVDS Inc.
 (514) 426-7879 ext.242
 hvilleneuve@cvds.com
 www.cvds.com
------------------------------------



