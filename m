Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30611091409l36f922cdq87fe1206c3040f66@mail.gmail.com>
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
	<59ad55d30611091409l36f922cdq87fe1206c3040f66@mail.gmail.com>
Date: Thu, 09 Nov 2006 18:21:28 -0500
Message-Id: <1163114488.15732.7.camel@virgo.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Thu, 2006-11-09 at 17:09 -0500, Kristian H=C3=B8gsberg wrote:
> On 11/9/06, David Moore <dcm@mit.edu> wrote:
> > Thinking longer term:  Even the "new" raw1394 API for ISO capture is not
> > perfect because it generally requires an extra copy to assemble the ISO
> > packets into whatever data stream is being captured (unlike video1394
> > which uses the DMA program to do the assembly).  Would the linux1394
> > developers be willing to consider a new API that would allow
> > construction of the ISO DMA program from user-space?  This would allow
> > something like video1394 to be implemented purely in user space.  Mac OS
> > X has such an API which I've used and it is pretty handy.
>=20
> Do you have a link to documentation for this API or could you describe
> in more detail how you want it to work?  The problem with video1394 is
> that it's ohci specific, but I agree that a generic iso API must allow
> the user space application to set up reception and transmission to
> automatically assemble and disassemble the video frames (or whatever
> you're streaming).
>=20

Here are the docs for Apple's "NuDCL" interface:

http://developer.apple.com/documentation/Darwin/Reference/IOKit/IOFireWireL=
ibIsoch/Classes/IOFireWireNuDCLPoolInterface/index.html

The basic idea is you allocate a data structure for each ISO packet and
chain them together into a string of commands.  This serves as an
abstract description of the DMA program which is then translated into an
OHCI program (or whatever) by the kernel.

We couldn't copy the API exactly because it has a lot of Mac OS idioms,
but it gives the general idea for how such a thing could be
accomplished.

-David





