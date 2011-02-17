Date: Thu, 17 Feb 2011 16:50:34 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110217215034.GW17349@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com> <4D5BA35D.4070702@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D5BA35D.4070702@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Wed, Feb 16, 2011 at 11:13:49AM +0100, Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > I have not yet managed to map out how the volume control(s) work(s).
> 
> If you do, you can try the untested patch below, after adjusting the
> appropriate command bytes, and probably replacing u16 with s16.
> (I'm going to add mute later.)

There are four function blocks, 0 through 3.  0, 1, and 2 have a mute
control.  3 does not.  All four of them have seven channels of volume
control, 0 through 6.  Changing volume of a channel on one function
block changes the volume of the corresponding channel on all the other
function blocks.  Also, the mute controls on FBs 0 and 2 are
linked--changing one changes the other one.

All of the volume controls can be adjusted from -32768 to 0 in steps
of 1.  0 claims to be max volume.  Setting the volume to a positive
value does not return an error, but doesn't appear to do anything
useful.

Mute on function block 1 mutes the entire device.  I have not figured
out what mute on FBs 1/2 does.

channel 0 appears to be master/global volume, but either it isn't
working correctly or I'm doing something wrong.  When I change it,
there's a quick audio glitch, whose volume varies according to the
position of the slider, but the volume of the actual outputs doesn't
change.

channel 1 appears to be front-left
channel 2 appears to be front-right
channel 3 appears to be center
channel 4 appears to be LFE
Channel 5 appears to be rear left
Channel 6 appears to be rear right.
I believe these match the channel mappings in the ISO packets.

Volumes become too faint for me to hear around the 50% mark.  I need
better headphones.

I've been doing this mapping by adding the mixer controls to my
gstreamer plugin and using gmixer, rather than through the
snd-firewire-speakers module, because the gstreamer plugin is faster
to rebuild and reload, and errors only crash gmixer, not the whole
system.  Gmixer crashes a lot, but I don't know if that's my fault or
gmixer's.

		-- JF



