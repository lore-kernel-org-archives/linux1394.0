From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Digital Audio (alsa) over 1394
Message-ID: <000401c27c75$e8f42f10$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <3DB9C0C9.4080700@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 15:34:03 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Manfred Weihs' <weihs@ict.tuwien.ac.at>
Cc: "'Linux-1394-Users (E-mail)'" <linux1394-user@lists.sourceforge.net>, "'Linux-1394-X-Dev (E-mail)'" <linux1394-devel@lists.sourceforge.net>

Manfred,
   Thanks very much for the background. That is indeed interesting.

   I'm currently making my first real attempt at building a recording studio
using a lot of Linux. There is a lot of new Linux software out there for
recording audio, doing MIDI stuff, soft synthesizers and more. Most of the
software that's more professionally oriented is using alsa, and also using
jack. Since a number of the tools I'll probably be running will be on
separate computers, I was thinking it might make sense to get the audio from
one PC to another using 1394 instead of any form of a sound card. A $39 OHCI
card is preferable to a $300 high end sound card. It would be nice to be
able to use a PC as a peripheral, running a program, and delivering it's
audio content real time.

   I think that your and Kristian's work could possibly be part of that.
Additionally we might need some form of an alsa driver for a 1394 card. The
peripheral computer really doesn't need to know that the output is a 1394
cable and not a speaker, right? :-)

   Beyond that, we could even discuss MIDI over 1394, or some form of MLan.

   Anyway, thanks very much for the update. I'll be interested in trying out
your software when you're ready.

Cheers,
Mark

-----Original Message-----
From: linux1394-user-admin@lists.sourceforge.net
[mailto:linux1394-user-admin@lists.sourceforge.net]On Behalf Of Manfred
Weihs
Sent: Friday, October 25, 2002 3:08 PM
To: Mark Knecht
Cc: Linux-1394-Users (E-mail); Linux-1394-X-Dev (E-mail)
Subject: Re: Digital Audio (alsa) over 1394


Mark Knecht wrote:
>    Has anyone seen, heard, done or tried anything to do with delivering
alsa
> type audio over 1394 yet?
>
>    Just thinking of how to solve an interesting problem.

Kristian Hogsberg posted some code to transmit audio data over IEEE 1394
compliant with IEC61883-6 a while ago. It should be possible to stream a
wav or mp3 file from your PC and listen to it eg. on a Sony LISSA. I did
not yet test this (but probably will within the next few weeks).

And I have here the opposite: A tool that listens to an isochronous
channel (using libraw1394) and feeds the (IEC81883-6 compliant) data
into the sound card. So I can listen to the radio program my Sony LISSA
is receiving (or the CD LISSA is playing) on my PC. I will announce that
tool on the linux1394-devel-list within the next few weeks (some cleanup
is still missing). But it does not use alsa, it uses oss (because alsa
is not part of Linux 2.4; therefore I still prefer using oss).

Manfred



-------------------------------------------------------
This sf.net email is sponsored by: Influence the future
of Java(TM) technology. Join the Java Community
Process(SM) (JCP(SM)) program now.
http://ads.sourceforge.net/cgi-bin/redirect.pl?sunm0004en
_______________________________________________
mailing list Linux1394-user@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-user





