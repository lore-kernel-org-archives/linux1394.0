Date: Tue, 15 Feb 2011 09:36:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v4] ALSA: add Griffin FireWave/LaCie FireWire Speakers
	driver
Message-ID: <20110215093627.701129ce@stein>
In-Reply-To: <4D5A3819.2030105@ladisch.de>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <20110214224106.GQ17349@redhat.com>
	<4D5A3819.2030105@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 15 Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > BUG: unable to handle kernel NULL pointer dereference at 00000c0
> > IP: out_packet_callback+0x268/2d7 [snd_firewire_lib]
> > 
> > I had just played a song with ogg123, and I think PulseAudio was
> > suspending the device.
> 
> > My guess is a race in the shutdown code...
> 
> The driver assumes that the last callback invocation will happen before
> fw_iso_context_stop() has returned.  With tasklets, this is not actually
> true.  (The firedtv driver should have the same problem.)
> 
> I'll look into fixing the OHCI driver.

The only crash that I experienced with firedtv so far was a NULL pointer
dereference in fw_iso_context_stop after accidental hot plug-out:
https://bugzilla.kernel.org/show_bug.cgi?id=16243
Looks different, but I may be mistaken.

Anyway, I think you are right about context tasklets running still after
fw_iso_context_stop.  Would be good if firewire-ohci took care of that.
-- 
Stefan Richter
-=====-==-== --=- -====
http://arcgraph.de/sr/



