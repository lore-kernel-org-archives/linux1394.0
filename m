From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: amdtp streaming problem
Message-Id: <20040419112247.57f54866.hvilleneuve@cvds.com>
In-Reply-To: <1078841832.26270.149.camel@kino.dennedy.org>
References: <20040301041558.GJ1078@phunnypharm.org>
	<40438FC3.60009@bitplanet.net>
	<20040301201152.GD1078@phunnypharm.org>
	<40439D45.1040900@bitplanet.net>
	<20040301202646.GG1078@phunnypharm.org>
	<404A1C27.6060401@bitplanet.net>
	<1078633886.2625.62.camel@kino.dennedy.org>
	<404B1458.8070807@bitplanet.net>
	<1078674859.26273.11.camel@kino.dennedy.org>
	<404CFC88.5090503@bitplanet.net>
	<1078841832.26270.149.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 19 08:24:08 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have a Firewire audio device which can receive an IEC61883-6 audio stream=
. I have developped a small player application for it, using the example gi=
ven on the amdtp section of the linux1394 site. All goes well for a few sec=
onds, but after that, glitches can be heard and eventually the music stops.=
 And in my player application, the call to this function:
     status =3D write( amdtp_fd, buffer, readcount * sizeof(short) );
never returns when the glitches occurs.

Here are the syslog messages in sys.log (excessive debugging output is turn=
ed on):
     Apr 19 11:04:16 (none) kernel: ohci1394_0: IntEvent: 00000040
     Apr 19 11:04:47 (none) last message repeated 965 times

System: Intel P4 1.7GHz
Kernel: 2.4.26 using latest 2.4 branch from subversion repository
        (same problem with stock ieee1394 from 2.4.26 or 2.4.24)

Is anyone using the amdtp driver for streaming having the same problems?

Hugo Villeneuve.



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



