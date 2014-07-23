Date: Wed, 23 Jul 2014 20:09:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140723200908.7951660d@kant>
In-Reply-To: <20140719220619.60ac3a41@kant>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com> <20140615011758.2817384f@kant>
	<20140715185351.GA28484@trinnov.com> <53C66BFC.4010500@ladisch.de>
	<20140716135959.GA11877@trinnov.com> <20140719134403.710f6df5@kant>
	<20140719220619.60ac3a41@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Jul 19 Stefan Richter wrote:
> I am continue to test with FFADO + Focusrite Saffire PRO 24 now at 96 kHz
> samplerate, giving 12 capture channels and 8 playback channels on that
> device.  MSI is enabled for now.  First attempt to start jackd triggered
> the IRQ loss immediately.  Second attempt is now running OK since 10
> minutes.  Next update on MSI vs. no MSI to follow when I gathered
> something that can be called statistics with both modes.

Since this very first incident of IRQ loss, there was no other one.
It has been merely four days of continuous I/O on the described setup,
hence this update does not bring statistics to the table.  Instead I
conclude that the packet sizes here are still too small (as R=E9my described
today in this thread) for the purpose of triggering the bug with a
probability larger than once in a blue moon.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D=3D =3D-=3D=3D=3D
http://arcgraph.de/sr/



