From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Isochronous channels and bandwidth allocation code in libiec61883
Message-Id: <20050204101224.46b3e4dd.hvilleneuve@cvds.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  4 07:13:07 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

	I think that the code we have in libiec61883 for allocating bandwidth and =
isochronous channels should be moved to libraw1394, instead of being in lib=
iec61883. The isochronous channels and bandwidth are generic concepts in th=
e IEEE1394 specification, not bound to any specific protocol.

	Hugo.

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



