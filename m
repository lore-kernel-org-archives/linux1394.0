Subject: Re: Hanging on dc1394_dma_multi_capture
MIME-Version: 1.0
Message-ID: <OF1AA1B983.1D176177-ONC1256D86.004C657A-C1256D86.004D2C55@gom.com>
From: T.Evers@gom.com
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 18 07:17:13 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

Hi Andrw,
You should not worry too much about the "unsolicited response packet".
I am using a Vossk=FChler Firewire Camera interface, and I see this message=
=20
everytime, I start the Iso-transmission .
I've debugged it with Vossk=FChler, and the issue is:=20
The Linux driver expects a response to any packet send in a certain time.
When I send Iso-Start, the Vossk. Interfaces need some time to setup the=20
Videostream, so the Linux-driver will time out on the response.
When the interfaces are ready to send ISO-date, they also send the=20
response packet, thus the linux -driver gets an unsolicited response=20
packet, because he forgot about its cause.
The good guys at Vossk=FChler have been abel to trim down the setup time, s=
o=20
the "problem" has disappeared by now, but maybe your camera does the same.
As I have learnde from Vossk=FChler, ther should be a register in the DCam=
=20
area, where one can read the Time it takes to start Iso-Transfer. Shure=20
enough ieee1394 doesn't care about it, because its dcam specific and these=
=20
asnyc-TX timeouts are not handled in video1394 or above.=20

long talk, no sense, I could always safely ignore the warning, i guess so=20
can you.


--=20
Mit freundlichen Gr=FC=DFen,
Dipl.-Ing. Tim Evers
GOM mbH
Braunschweig, Deutschland=20
(www.gom.com)



