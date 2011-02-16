Message-ID: <4D5BA10E.8060501@ladisch.de>
Date: Wed, 16 Feb 2011 11:03:58 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com>
In-Reply-To: <20110215222552.GT17349@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Tue, Feb 15, 2011 at 09:50:31AM +0100, Clemens Ladisch wrote:
> > If I've interpreted the FFADO code correctly, try 0208b881??100200020000:
> > 02 Specific Inquiry
> > 08 audio subunit 0
> > b8 Function Block
> > 81 function block type: feature
> > ?? function block ID  (FFADO's test-volume.cpp gets this as command line parameter)
> > 10 control attribute: current (02/03 = min/max)
> > 02 selector length
> > 00 audio channel number (00 = all or left?)
> > 02 control selector: volume (01 = mute)

And here I forgot a byte:

    02 control data length

> > xx volume MSB
> > xx volume LSB

> Playing with mute
> [test@fenlason-lab4 ~]$ for ((i=0;i<5;i++)); do /local/pkgs/jujuutils-0.0/bin/firewire-request /dev/fw2 fcp 0108b881$(printf "%02x" $i)100200010000 ; done
> response: 000: 0c 08 b8 81 00 10 02 00 01 00 60		       ..........`
> response: 000: 0c 08 b8 81 01 10 02 00 01 00 60		       ..........`
> response: 000: 0c 08 b8 81 02 10 02 00 01 00 60		       ..........`
> response: 000: 08 08 b8 81 03 10 02 00 01 00 00		       ...........
> response: 000: 08 08 b8 81 04 10 02 00 01 00 00		       ...........
> 
> The min and max queries don't appear to work, they both report 60,
> like current does.

Well, mute not having min/max is okay.  :)

> Function block 1:
> firewire-request /dev/fw2 fcp 0008b8810110010001ff70
> response: 000: 09 08 b8 81 01 10 01 00 01 ff 70 ..........p
> 
> Mutes the whole device (all six channels).
> 
> firewire-request /dev/fw2 fcp 0008b8810110010001ff60
> response: 000: 09 08 b8 81 01 10 01 00 01 ff 60 ..........
> 
> unmutes it.

Good to know.

I'd guess that the ff byte (control data length) is supposed to be 01
here, and the firmware just ignores it.

> Poking at the function blocks needs to be done carefully, because
> writing the wrong values appears to hang or break the state machine:

Might be because the command was too short.

I hope reading (or Specific Inquiry) works?


Regards,
Clemens



