Subject: Re: Hanging on dc1394_dma_multi_capture
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <OF1AA1B983.1D176177-ONC1256D86.004C657A-C1256D86.004D2C55@gom.com>
References: <OF1AA1B983.1D176177-ONC1256D86.004C657A-C1256D86.004D2C55@gom.com>
Message-Id: <1061223273.467.67.camel@hobbes>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 18 09:17:04 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: T.Evers@gom.com
Cc: linux1394-devel@lists.sourceforge.net

Hi Tim,

On Mon, 2003-08-18 at 16:02, T.Evers@gom.com wrote:
> As I have learnde from Vossk=FChler, ther should be a register in the DCa=
m=20
> area, where one can read the Time it takes to start Iso-Transfer. Shure=20
> enough ieee1394 doesn't care about it, because its dcam specific and thes=
e=20
> asnyc-TX timeouts are not handled in video1394 or above.=20

This time value could be interesting for libdc1394. Do you have more
info about it?

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




