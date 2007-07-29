Date: Sun, 29 Jul 2007 23:51:58 +0200
From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: fw-sbp2 login troubles (was Re: linux1394-2.6.git maintenance
	note)
Message-ID: <20070729215158.GA9479@EIS>
References: <46ACE527.1060408@s5r6.in-berlin.de> <20070729202532.GA8001@EIS>
	<46AD06A0.9050906@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <46AD06A0.9050906@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jul 29, 2007 at 11:29:04PM +0200, Stefan Richter wrote:
> Unpatched 2.6.22 won't be able to get into fw2.1 LUN 0001 (the CD-ROM),
> but did you test it with the LUN 0 (HDD)?

I'll test unpatched kernel as soon as I find the time, maybe tomorrow. 
I tested it some time ago when only one device was detected, but am 
unsure with which controller I tested it.

> Strange.  Did you only switch the SBP-2 device off and on, or the PC?

SBP-2 device only.

> You probably mentioned it earlier, but... is your dual LU device a 1394b
> device?

No, it's very old already, you did some hands on dual lu debugging on 
my machine when it broke in 2.6.8 or something, it's the same device.

> As a side note, that OHCI 1.0 VIA controller with the "Serial EEPROM has
> suspicious values" and other issues is stuck in my older PC right now
> which I almost never switch on anymore; I should better move it once
> more into the main PC...

Don't waste your time with that thing. It's probably broken anyway.

Regards
Andreas Klauer



