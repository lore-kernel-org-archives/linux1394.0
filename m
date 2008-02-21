Message-ID: <47BD33B9.2000502@control.lth.se>
Date: Thu, 21 Feb 2008 09:18:01 +0100
From: Anders Blomdell <anders.blomdell@control.lth.se>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	<1203446333.28871.8.camel@aries.csail.mit.edu>	<47BC48A1.2010105@control.lth.se>
	<47BC51C9.6000102@control.lth.se>	<1203524791.21593.31.camel@pisces.mit.edu>	<47BC5753.9000306@control.lth.se>	<1203528165.21593.47.camel@pisces.mit.edu>	<47BC6E15.9000001@control.lth.se>
	<1203532268.8650.7.camel@aries.csail.mit.edu>
	<47BC79EE.50907@s5r6.in-berlin.de>
In-Reply-To: <47BC79EE.50907@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> David Moore wrote:
>> On Wed, 2008-02-20 at 19:14 +0100, Anders Blomdell wrote:
>>> Should create_iso_context then check that the file descriptor has alloc=
ated the
>>> channel that is specified?
>> No, you might be listening to a single ISO channel on two hosts at once
>> -- but only one of those hosts had to initialize the streaming device
>> and allocate the channel/bandwidth.
>=20
> That's right.  More generally spoken:  For each iso channel, there is=20
> 0..1 talking node and 0..n listening nodes.  Any one (but not more than=20
> one) out of all of the nodes on the bus (including nodes which neither=20
> listen nor talk to the channel) could be the one which allocates, and/=20
> or re-allocates, and/ or deallocates the isochronous resources.  Which=20
> node is responsible for these tasks is not specified in IEEE 1394 but=20
> should be specified in higher-level protocol specifications.
Does this mean:
  1. There are (possibly different) specifications that IEEE 1394 devices
     adhere to.
  2. Each system may implement and enforce their own policies.

>>>> 2.  Those allocations should be automatically re-established after a b=
us
>>>> reset, when they are otherwise discarded by the IRM.
>>> Where is the channel allocations transferred to the IRM (or BM) now?
>> There is no kernel code for that if I understand you correctly.  You can
>> look at the libraw1394 source (the juju version -- may only be available
>> as a Fedora SRPM) for an example of manual user-space allocation.
>> However, that's not what we want because it requires opening the device
>> file of the device that contains the IRM.  Instead, we want the kernel
>> to directly communicate with the IRM device.  I don't think there's any
>> code in the kernel for anything similar yet.
>=20
> BTW, here is a description of the necessary communication with the IRM,=20
> for those who don't have the spec handy:
> http://marc.info/?l=3Dlinux1394-devel&m=3D109979055921850
> (beneath "How does a atbitrator to do bandwidth reservation ??")
> This description is somewhat incomplete though since it doesn't mention=20
> the optimized variant of the procedure as per IEEE 1394a.
Nice and clear summary, where can I find the full specs?
One question related to step 7:

  "If re-allocation fails, the streaming must be stopped immediately."

  How does one know which device is responsible for streaming on that chann=
el,
  and can streaming on any IEEE 1394 device be stopped in a generic way?

>>>> 3.  There should be an extra argument for allocation that would let you
>>>> choose whether or not the allocation is automatically released if the
>>>> file descriptor is closed.=20=20
>>> What rationale is there for keeping an allocation after a close?
>>>
>> Similar to above -- you may want to set up a transfer in one application
>> (or host), but do the listening in another application (or host).
>=20
> Right, allocating process and deallocating process may in general=20
> differ, and even allocating node and deallocating nodes may differ.  The=
=20
> most often occurring case will be though that allocating process and=20
> deallocating process are identical.
How should information of who is responsible for deallocation be distribute=
d in
the system (if I have understood David correctly, process does not even nee=
d to
be in the same host)? My na=EFve suggestion is to require the allocating pr=
ocess
to keep the filehandle open as long as allocations are needed, but there is
obviously some arguments against

<SIGH> I'm beginning to feel that my questions are begginning to costs as m=
uch
time for you as implementing the stuff.

Regards

Anders

--=20
Anders Blomdell                  Email: anders.blomdell@control.lth.se
Department of Automatic Control
Lund University                  Phone:    +46 46 222 4625
P.O. Box 118                     Fax:      +46 46 138118
SE-221 00 Lund, Sweden




