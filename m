Date: Tue, 15 Feb 2011 17:25:52 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110215222552.GT17349@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D5A3E57.1020800@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tue, Feb 15, 2011 at 09:50:31AM +0100, Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > [test@fenlason-lab4 ~]$ for ((i=0;i<256;i++)); do /local/pkgs/jujuutils-0.0/bin/firewire-request /dev/fw2 fcp 04ff$(printf "%02x" $i) ; done | grep -v '000: 08'
> > response: 000: 0c ff 00                                        ...
> > response: 000: 0c ff 02 00 01 00 00 01                         ........
> > response: 000: 0c ff 19                                        ...
> > response: 000: 0c ff 30 07 08 00 00 00                         ..0.....
> > response: 000: 0c ff 31 07 08 ff ff ff                         ..1.....
> > response: 000: 0c ff b8                                        ...
> 
> I wonder if returning parameters for some of the General Inquiry
> commands is a bug of Oxford's firmware, or if some of these parts
> of the firmware were written by Griffin.
> 
> Stefan, do the LaCie speakers return the same?
> 
> > b8 is the interesting one.
> 
> According to FFADO's avc_function_block.h, this is exactly what we need.
> (Well, let's hope that this isn't only for enabling the AC-3 decoder.)
> 
> > I'm going to do more poking around and see what I can find out.
> 
> If I've interpreted the FFADO code correctly, try 0208b881??100200020000:
> 02 Specific Inquiry
> 08 audio subunit 0
> b8 Function Block
> 81 function block type: feature
> ?? function block ID  (FFADO's test-volume.cpp gets this as command line parameter)
> 10 control attribute: current (02/03 = min/max)
> 02 selector length
> 00 audio channel number (00 = all or left?)
> 02 control selector: volume (01 = mute)
> xx volume MSB
> xx volume LSB

Apparently function blocks 0, 1, 2, and 3 exist.

I have not yet managed to map out how the volume control(s) work(s).
I have managed to crash my FireWave quite a few times trying.


Playing with mute
[test@fenlason-lab4 ~]$ for ((i=0;i<5;i++)); do /local/pkgs/jujuutils-0.0/bin/firewire-request /dev/fw2 fcp 0108b881$(printf "%02x" $i)100200010000 ; done
response: 000: 0c 08 b8 81 00 10 02 00 01 00 60		       ..........`
response: 000: 0c 08 b8 81 01 10 02 00 01 00 60		       ..........`
response: 000: 0c 08 b8 81 02 10 02 00 01 00 60		       ..........`
response: 000: 08 08 b8 81 03 10 02 00 01 00 00		       ...........
response: 000: 08 08 b8 81 04 10 02 00 01 00 00		       ...........

The min and max queries don't appear to work, they both report 60,
like current does.

I have no clue what muting function blocks 0 or 2 does.  They mute and
unmute, but it doesn't seem to have any effect on the audio passing
through the device.

Function block 1:
firewire-request /dev/fw2 fcp 0008b8810110010001ff70
response: 000: 09 08 b8 81 01 10 01 00 01 ff 70 ..........p

Mutes the whole device (all six channels).

firewire-request /dev/fw2 fcp 0008b8810110010001ff60
response: 000: 09 08 b8 81 01 10 01 00 01 ff 60 ..........

unmutes it.

Function block 3 does not support setting or querying the mute toggle.

Poking at the function blocks needs to be done carefully, because
writing the wrong values appears to hang or break the state machine:
once it's broken, further queries return status 08 (if they return at
all), and I have to power cycle it to get it to respond with anything
else.

			-- JF



