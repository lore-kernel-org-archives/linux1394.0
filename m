From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: [libiec61883] amdtp receive using the rawiso API
Message-Id: <20041207142908.10070e60.hvilleneuve@cvds.com>
In-Reply-To: <20041207113832.6e4ec197.hvilleneuve@cvds.com>
References: <20041205232033.748587fa.hugo@hugovil.com>
	<22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
	<20041206230837.60b638fd.hugo@hugovil.com>
	<1102394426.6743.40.camel@kino.dennedy.org>
	<20041207113832.6e4ec197.hvilleneuve@cvds.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  7 11:41:23 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: dan@dennedy.org, linux1394-devel@lists.sourceforge.net

On Tue, 7 Dec 2004 11:38:32 -0500
Hugo Villeneuve <hvilleneuve@cvds.com> wrote:

> 	It seems my device is at fault. Here at work, I have a separate machine =
onto which I can analyze isochronous packets, and the garbage comes from my=
 device. The reason it was working is that I think the old version kept rec=
eiving despite errors, and the new one has more stringent checks. I probabl=
y won't have time to work on this problem for the next few days.

	I now have a working device. The isochronous packets it sends are valid, c=
onfirmed with the iso packets analyzer. I have put traces at the start and =
end of the amdtp receive handler inside libiec61883. This is what I got:

libiec61883: amdtp_recv_handler() entry
libiec61883: CIP headers valids.
libiec61883: amdtp_recv_handler() exit (result=3D0)

	It seems that the handler is never called a second time, even though the r=
eturn value is OK and isochronous packets are still sent by the device with=
out errors. Any idea what can cause the handle to not be called again?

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



