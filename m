From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Did anybody ever test the benchmark of 1394 ?
Message-ID: <NDBBLGIKBJENLAMOLFHGIEMKALAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <3E1C9011.3090008@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 13:35:03 2003
Content-Type: text/plain;
	charset="GB2312"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net



> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of
> Travis Griggs
> Sent: Wednesday, January 08, 2003 12:55 PM
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: Did anybody ever test the benchmark of 1394 ?
>
> Jeremy, as others pointed out 4096 is the max data payload in bytes for
> a single channel running at 400. The max size goes down proportionately
> as you go down in speed. I am kind of curious what 1394B does to get its
> max rate (did they the up the base clock rate (e.g. to 64kHz), or the
> did the increase the max payloads by 8 fold, or some combination).

The main change is raising the data rate (not the actual bit rate which is
actually 2000Mb/S) to 1600Mb/S from 400Mb/S. (I don't know where you got the
number 8x though. Should be 4x)

The second big change is that now the bus is arbitrated using digital bit
streams, not the 1394a style of sending a current pulse (yes, current, not
voltage) down the 1394 cable. Digital arbitration should be far more
reliable.

The third change is what's called BOSS (Bus Owner/Supervisor/Selector)
arbitration. In the 1394a buses there is a known root device to which all
other devices are subservient. In a 1394b bus the device that grants the bus
moves around from transaction to transaction allowing the bus to more
efficiently get new devices on and off of the bus faster.

The fourth is that the 1394b bus is 'full duplex' meaning that in some cases
arbitration can happen while data is being transferred. This is intended to
eliminate most of the arbitration overhead that exists on the 1394a bus
today.

One 'negative' is that the 1394b bus now uses 8B/10B encoding. This means
that for every 8 data bits transferred there are actual 10 bits moved on the
bus. This is done to reduce EMI from the bus and to DC balance the bus over
long periods of time. One the hardware side, it really means the bus moving
at 2GHz, but at the data level we only get 80% of that. None the less,
that's a hardware problem and should be completely invisible to
applications. (And pretty much drivers)

> Either way, at 8000 sends/sec * 4096 bytes/send, * 8 bits/byte, you get
> 262Mb/s. Which is correct, because the 1394 spec also says that a single
> iso channel cannot consume more 63% of the band width. I am not sure
> what happens when you use multiple channels.

All channels allocate bandwidth. The spec says 80% for Iso traffic. (Can be
changed though.) If one channel uses 63%, then there is only 17% left for
the other channels.

> IOW is the 63% limit on all
> iso channels in total, or just per? Personally, using satsend and
> satget, I have not been able to get above about 11MB/s before things
> just stop. Once upon a long time ago, with the old fragile rarely worked
> original xmit API, I was actually able to hit 16B/s. For some reason in
> those days, there was a 2048 limit on the max packet.
>
> --
> Travis Griggs
> Key Technology
> One Man's Pink Plane is Another Man's Blue Plane
>
>
>
> -------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>




