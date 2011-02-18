Message-ID: <4D5E26E1.1030303@ladisch.de>
Date: Fri, 18 Feb 2011 08:59:29 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com> <4D5BA35D.4070702@ladisch.de>
	<20110217215034.GW17349@redhat.com>
In-Reply-To: <20110217215034.GW17349@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> There are four function blocks, 0 through 3.  0, 1, and 2 have a mute
> control.  3 does not.  All four of them have seven channels of volume
> control, 0 through 6.  Changing volume of a channel on one function
> block changes the volume of the corresponding channel on all the other
> function blocks.

So I'd guess only one has volume controls, and the firmware just ignores
the function block in this command.

> All of the volume controls can be adjusted from -32768 to 0 in steps
> of 1.  0 claims to be max volume.  Setting the volume to a positive
> value does not return an error, but doesn't appear to do anything
> useful.
> 
> Mute on function block 1 mutes the entire device.  I have not figured
> out what mute on FBs 1/2 does.

Might be the yet unused Dolby decoder, or probably the spec requires
some 'virtual' function blocks to connect the actual volume function
block to the bus and the physical output plugs.

> channel 0 appears to be master/global volume, but either it isn't
> working correctly or I'm doing something wrong.  When I change it,
> there's a quick audio glitch, whose volume varies according to the
> position of the slider, but the volume of the actual outputs doesn't
> change.

Just wildly guessing here, but maybe "channel 0" is intended to handle
six separate values at once; please try
"0108b88101100200020c111122223333444455556666".

> Volumes become too faint for me to hear around the 50% mark.

Assuming that 50% = c000, the volume values appear to be measured in
some fraction of a dB.

A relative change of -6 dB corresponds to about half the volume, as
perceived by a human ear.  Could you try to calibrate this by comparing
to some other sound device with a known volume scale?


Stefan, could you check that these commands also work with the LaCie
speakers?

get minimum volume: 0108b881010202000202ffff
get maximum volume: 0108b881010302000202ffff
get volume:         0108b881011002010202ffff
                    0108b881011002020202ffff
set volume:         0008b881011002010202xxxx (useful: about d000..e000)
                    0008b881011002020202xxxx
get mute:           0108b881011002000101ff
set mute:           0008b881011002000101xx (70 mute, 60 unmute)


Regards,
Clemens



