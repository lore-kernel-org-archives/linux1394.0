From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: raw1394 bandwidth allocation
Message-Id: <20040201140737.5b9ec345.hvilleneuve@cvds.com>
In-Reply-To: <401CFA4A.5000501@informatik.uni-bremen.de>
References: <200402011253.i11Cqw6k006203@einhorn.in-berlin.de>
	<401CFA4A.5000501@informatik.uni-bremen.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 11:08:07 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>

Hi,
	I think that bandwidth and isochronous channels allocation should go in th=
e kernel. I work with FireWire audio devices, and sometimes the streaming a=
pplication would crash or hangs. Then, when I want to restart it, I need to=
 power off and then on the device, or generate a bus reset to free the reso=
urces in order to be able to stream audio again on that device. In fact, I =
ended up putting a "bus reset" button on the gui as a very ugly "hack" to f=
ree the resources.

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



