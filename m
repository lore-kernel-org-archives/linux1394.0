From: Gregory Heinrich <heinricg@esiee.fr>
MIME-Version: 1.0
Subject: Re: IRQ problem on my ohci-ieee1394 =?us-ascii?q?adapter=3F?=
In-Reply-To: <20031128165152.GA1844@phunnypharm.org>
Message-Id: <20031128172222.6345D49BC6@mail.esiee.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 28 09:23:03 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

-------------------
> On Fri, Nov 28, 2003 at 05:33:24PM +0100, Gregory Heinrich wrote:
> > Hi all,
> > I've got a very strange problem on my ohci1394 adapter (SiS board
on a
> > laptop). The trouble seems to be IRQ related.
> > My problem was that I didn't receive response packets. I noticed
that
> > the driver received response packets only when I kept moving my
USB
> > mouse. So I had a look at /proc/interrupts and got this:
>=20
> Is this on a laptop? Is it built-in firewire, or a PCI/Cardbus card?
If
> it's PCI, try moving it to another slot. Also, what chipset/card is
it,
> and what kernel are you running?
>=20

this is on a laptop. This appears to be on the PCI bridge as I can see
the ohci adapter when I do "lspci -v". It reports an SiS
ohci-compatible chip.
As it's a laptop, I can't move it to another slot. Do you have other
ideas?
Also, can you explain why I receive request packets fine (although
they don't appear in the logs), but response packets get delayed (and
they appear in the logs)?
I know that request packets are handled because I have a linux board
with a ieee1394 board that receives read responses from my laptop=20
-without the need for me to move my mouse :-)=20

Thanks for your attention,

Greg.




