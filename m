Date: Thu, 1 Dec 2011 10:14:41 +0100
From: =?utf-8?B?VG9tw6HFoSBKYW5vdcWhZWs=?= <tomi@nomi.cz>
Subject: Re: DMAR:[fault reason 02] Present bit in context entry is clear
	(firewire-ohci)
Message-ID: <20111201091441.GA32731@nomi.cz>
References: <4BF7B147.9020502@s5r6.in-berlin.de>
	<20100522121212.GQ10452@parisc-linux.org>
	<1274553643.11551.17300.camel@macbook.infradead.org>
	<20100522120905.154ff932@jbarnes-x201>
	<20111119172127.GA31915@nomi.cz> <4ED656F6.4080709@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4ED656F6.4080709@ladisch.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Matthew Wilcox <matthew@wil.cx>, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Dominik Brodowski <linux@dominikbrodowski.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Jesse Barnes <jbarnes@virtuousgeek.org>, linux1394-devel@lists.sourceforge.net, David Woodhouse <dwmw2@infradead.org>

Hi,

On Wed, Nov 30, 2011 at 05:16:54PM +0100, Clemens Ladisch wrote:
> Try the patch in <https://bugzilla.redhat.com/show_bug.cgi?id=3D605888>
> that is intended to work around the bug in your Ricoh chip.  Alternativel=
y,
> disable VT-d or FireWire in the BIOS, or add the kernel parameter
> "intel_iommu=3Doff".

Yeah, I guess that would work, I was just concerned with a fix not being in
the mainline. Surely we don't expect every ThinkPad user who wants to use
firewire and VT-d to apply the patch himself (the Fedora fix was to forcefu=
lly
disable IOMMU in presence of that Ricoh device). :-)

Regards,
--=20
Tom=C3=A1=C5=A1 Janou=C5=A1ek, a.k.a. Liskni_si, http://work.lisk.in/



