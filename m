Subject: Re: [libdc1394-devel] Re: Estimating bus load
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1072111690.375.27.camel@spiff>
References: <1071937252.8249.8.camel@spiff> <3FE62A20.3080000@bitplanet.net>
	 <1072086835.376.38.camel@spiff>  <3FE71459.1030301@bitplanet.net>
	 <1072111690.375.27.camel@spiff>
Message-Id: <1072114190.28368.269.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 22 09:31:00 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Mon, 2003-12-22 at 11:48, Damien Douxchamps wrote:
> Hi Kristian,
>=20
> On Mon, 2003-12-22 at 16:57, Kristian H=F8gsberg wrote:
> > The BANDWIDTH_AVAILABLE register isn't updated automatically; it is a
> > requirement that applications allocate necessary bandwidth prior to
> > initiating isochronous traffic.=20=20
[...]=20
> > When all streaming applications obey this protocol, the
> > BANDWIDTH_AVAILABLE will reflect the remaining bandwidth on the bus at
> > any time.
>=20
> OK, well that's something we'll have to add to libdc1394...

hold on now! Note, Kristian's very important words "When all streaming
applications obey this protocol." Usually, as Kristian alluded to in
another message, the transmitter allocates bandwidth. When I was working
on dv1394d, I tried to check and set this register because my
application is a transmitter (or at least performing IEC 61883-1
Connection Management Procedures), and we were dealing with multiple
channels of iso comms. DV devices are typically both receivers and
transmitters. However, I noticed some devices allocating bandwidth when
not actively transmitting. We can set the transmit vs receive mode of
the device with some FCP async transactions, but even though they were
set to receive, some still did not relinquish bandwidth.

Therefore, is it the role of libdc1394 to allocate bandwidth when it
tells a camera to transmit? What if, despite the experience on your
camera, a different model camera does allocate bandwidth? I do not think
there is a reliable way to determine this. Therefore, if libdc1394
allocates bandwidth, then more bandwidth is allocated than actually in
use. Or does IIDC spec dictate that camera implementors not allocate
bandwidth with IRM?

+-DRD-+





