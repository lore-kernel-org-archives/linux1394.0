Message-ID: <5bdc1c8b05051618426c068239@mail.gmail.com>
From: Mark Knecht <markknecht@gmail.com>
Reply-To: Mark Knecht <markknecht@gmail.com>
Subject: Re: crash and reboot when two OHCI cards share an interrupt
In-Reply-To: <20050516182006.41b9cdc6.rdunlap@xenotime.net>
Mime-Version: 1.0
References: <5bdc1c8b05041610207631bf4e@mail.gmail.com>
	 <428937B4.4000009@s5r6.in-berlin.de>
	 <20050516182006.41b9cdc6.rdunlap@xenotime.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 18:43:16 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: randy_dunlap <rdunlap@xenotime.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On 5/16/05, randy_dunlap <rdunlap@xenotime.net> wrote:
> On Tue, 17 May 2005 02:15:48 +0200 Stefan Richter wrote:
>=20
> | Here is a repost so that we don't forget about this one...
> |
> | Mark Knecht wrote to linux1394-user on 2005-04-16:
> | > [...] I currently have 3
> | > drives set up and am using 2 OHCI controllers. The system has been
> | > functional and stable albie with a few minor problems.
> | >
> | >    Due to PCI slot limitations in the machine and how interrupts are
> | > routed I only had two choices:
> | >
> | > CHOICE #1
> | >
> | > OHCI #1 - private IRQ - 2 drives
> | > OHCI #2 - IRQ shared with another card - 1 drive
> | >
> | > CHOICE #2
> | >
> | > OHCI #1 & OHCI #2 - shared IRQ - OHCI #1 - 2 drives / OHCI #2 - 1drive
> | >
> | > So I tried them both looking for what might work better. Up until this
> | > morning all the emails I've sent to the list have been with choice #1.
> | > This morning I tried choice #2. BIG MISTAKE.
> | >
> | > With choice #2 when I attempt to mount any partition on a 1394 drive
> | > Linux completely crashes with a REBOOT!!! It's very scarey! Black
> | > screen. PC speaker beeps. BIOS counting memory.
> | >
> | > Has anyone looked into IRQ sharing with multiple OHCI controllers and
> | > Linux-1394. Could there be a pretty big problem here?
> | >
> | > kernel - 2.6.11-0.3rdt.rhfc2.ccrma
> | >
> | > from here:
> | >
> | > http://ccrma.stanford.edu/planetccrma/software/
> | >
> | > OHCI cards - 1 ADS DigiDesign video certified, the other is a combo
> | > 1394/USB card.
> | >
> | > All three drives are Oxford 911 I believe.
> | >
> | > I don't know where to look for logs. The crash is so immediate that as
> | > soon as I double click the icon in Gnome I'm in BIOS rebooting. [...]
> |
> | Archive of the thread: http://marc.theaimsgroup.com/?t=3D111367226500001
>=20
> The possibilities seem to be IRQ sharing or devices behind a PCI
> bridge device.
>=20
> Mark, can you try this on a non-ccrma kernel?  You probably want ccrma
> for low latency (audio quality), but it would be helpful to know if
> the mainline kernel has this problem or if it's only in the ccrma
> kernel...
>=20
> ---
> ~Randy
>=20
Randy,
   At this point it would be pretty difficult. I've removed the
offending NEC-based card that uses the PCI bridge and replaced it with
a new 1394b card. While I've not done any great amount of testing I
have used both the 1394a and 1394b cards and drives at the same time
so it doesn't seem that there is any fundamental problem with having
two OHCI controllers in the same system.

   The NEC card is here on my desk waiting to go in my wife's machine.

   The ccrma kernels are pretty much just FCx kernels with some low
latency/audio patches. (AFAIK) I'm sure Fernando doesn't do anything
to the 1394 stack but it's possible the Fedora team does.

- Mark



