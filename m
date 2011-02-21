Date: Mon, 21 Feb 2011 16:09:05 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110221210904.GC31519@redhat.com>
References: <4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com> <4D5BA35D.4070702@ladisch.de>
	<20110217215034.GW17349@redhat.com> <4D5E26E1.1030303@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D5E26E1.1030303@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Fri, Feb 18, 2011 at 08:59:29AM +0100, Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > There are four function blocks, 0 through 3.  0, 1, and 2 have a mute
> > control.  3 does not.  All four of them have seven channels of volume
> > control, 0 through 6.  Changing volume of a channel on one function
> > block changes the volume of the corresponding channel on all the other
> > function blocks.
> 
> So I'd guess only one has volume controls, and the firmware just ignores
> the function block in this command.
> 
> > All of the volume controls can be adjusted from -32768 to 0 in steps
> > of 1.  0 claims to be max volume.  Setting the volume to a positive
> > value does not return an error, but doesn't appear to do anything
> > useful.
> > 
> > Mute on function block 1 mutes the entire device.  I have not figured
> > out what mute on FBs 1/2 does.
> 
> Might be the yet unused Dolby decoder, or probably the spec requires
> some 'virtual' function blocks to connect the actual volume function
> block to the bus and the physical output plugs.
> 
> > channel 0 appears to be master/global volume, but either it isn't
> > working correctly or I'm doing something wrong.  When I change it,
> > there's a quick audio glitch, whose volume varies according to the
> > position of the slider, but the volume of the actual outputs doesn't
> > change.
> 
> Just wildly guessing here, but maybe "channel 0" is intended to handle
> six separate values at once; please try
> "0108b88101100200020c111122223333444455556666".

With further experimentation, it appears that writing to channel 0
changes the volume on channels 1-7 to the value written to channel 0.

			-- JF



