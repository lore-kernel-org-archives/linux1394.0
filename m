Date: Thu, 17 Jul 2014 19:33:08 +0200
From: Remy Bruno <remy-fw@remy.trinnov.com>
Subject: Re: Isochronous streaming with VT6315 OHCI - Summary
Message-ID: <20140717173308.GB13765@trinnov.com>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com> <20140615011758.2817384f@kant>
	<20140715185351.GA28484@trinnov.com> <53C66BFC.4010500@ladisch.de>
	<20140716135959.GA11877@trinnov.com>
	<20140716182849.GA17892@trinnov.com>
	<53C7CCCA.4030602@hurleysoftware.com>
	<20140717165208.GA13765@trinnov.com>
MIME-Version: 1.0
In-Reply-To: <20140717165208.GA13765@trinnov.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi

Here is a summary of issues and solutions I've gone through for
streaming sound with the VIA firewire card VT6315.

- packet size

This cards apparently doesn't like transmit buffers more than 1k in
size. In order to transmit an amdtp packet with 16 samples of 16
channels, I had to use the headers feature of the kernel to split the
amdtp header from the actual frames. This makes OHCI context descriptor
blocks consisting of 2 or 3 descriptors, depending whether frames have
to be transmitted or not (1 descriptor for firewire headers, 1 for amdtp
header, and 1 with frame data if necessary).

When this rule is not followed, trying to transmit a payload of 1k+4
bytes at once hangs the card completely, no more interrupts are
received. This occurs when the payload is contained in only one
descriptor, giving an OHCI context descriptor block of only 2
descriptors (1 descriptor for firewire headers and 1 for amdtp
headers+frame data with an associated transmit buffer of either 4 or
1028 bytes)

- quirks

The quirks proposed by Stefan Richter enabling MSI for this card does not
work for me. The board quickly hangs like it does above (no interrupt
any longer). So I left the quirks as they were (QUIRK_CYCLE_TIMER |
QUIRK_NO_MSI). Honestly, I didn't try whether QUIRK_CYCLE_TIMER is
necessary or not (I'm a little bit tired of firewire testing, as I
was not supposed to work so long on this issue...)

- cpuidle

If all CPU cores get to C3 (or higher) idle state at the same time, then
transmit cycle skips may occur (when streaming with 2 DICEs). You should
remove cpuidle drivers or disable C3 and higher states for at least one
core. See my previous posts from this week for more information on this
topic. Hopefully someone from the intel_idle or PM team will understand
something (but not me :-)

Hope this helps someone in the future.

Best regards,

R=C3=A9my

--=20
R=C3=A9my BRUNO
Trinnov Audio
remy.bruno@trinnov.com / http://www.trinnov.com
5 rue Edmond Michelet, 93360 Neuilly-Plaisance,  France
Tel: +33 (0)1 47 06 61 37
Mob: +33 (0)6 83 04 01 31



