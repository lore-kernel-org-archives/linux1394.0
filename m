From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: libiec61883 update
Message-Id: <20040924085304.0841987e.hvilleneuve@cvds.com>
In-Reply-To: <1093658780.8987.11.camel@localhost.localdomain>
References: <1093658780.8987.11.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 24 05:54:07 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Dan,

	I tried the new libiec61883 with local plugs, but I'm having problems when=
 registering the new plugs. I noticed that in the kernel ieee1394 source tr=
ee, there are certain plugs that are created by default. Maybe it is the re=
ason why the new plug registration fails. I will look more into that.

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



