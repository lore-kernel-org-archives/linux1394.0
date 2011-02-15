Message-ID: <4D5A3E57.1020800@ladisch.de>
Date: Tue, 15 Feb 2011 09:50:31 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com>
In-Reply-To: <20110214211629.GP17349@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> [test@fenlason-lab4 ~]$ for ((i=0;i<256;i++)); do /local/pkgs/jujuutils-0.0/bin/firewire-request /dev/fw2 fcp 04ff$(printf "%02x" $i) ; done | grep -v '000: 08'
> response: 000: 0c ff 00                                        ...
> response: 000: 0c ff 02 00 01 00 00 01                         ........
> response: 000: 0c ff 19                                        ...
> response: 000: 0c ff 30 07 08 00 00 00                         ..0.....
> response: 000: 0c ff 31 07 08 ff ff ff                         ..1.....
> response: 000: 0c ff b8                                        ...

I wonder if returning parameters for some of the General Inquiry
commands is a bug of Oxford's firmware, or if some of these parts
of the firmware were written by Griffin.

Stefan, do the LaCie speakers return the same?

> b8 is the interesting one.

According to FFADO's avc_function_block.h, this is exactly what we need.
(Well, let's hope that this isn't only for enabling the AC-3 decoder.)

> I'm going to do more poking around and see what I can find out.

If I've interpreted the FFADO code correctly, try 0208b881??100200020000:
02 Specific Inquiry
08 audio subunit 0
b8 Function Block
81 function block type: feature
?? function block ID  (FFADO's test-volume.cpp gets this as command line parameter)
10 control attribute: current (02/03 = min/max)
02 selector length
00 audio channel number (00 = all or left?)
02 control selector: volume (01 = mute)
xx volume MSB
xx volume LSB


Regards,
Clemens



