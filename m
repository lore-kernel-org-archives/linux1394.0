Subject: Re: Digital Audio (alsa) over 1394
References: <000401c27c75$e8f42f10$b50aa8c0@mknecht>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <000401c27c75$e8f42f10$b50aa8c0@mknecht>
Message-ID: <m3y98mdtn7.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 15:47:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: 'Manfred Weihs' <weihs@ict.tuwien.ac.at>, "'Linux-1394-Users (E-mail)'" <linux1394-user@lists.sourceforge.net>, "'Linux-1394-X-Dev (E-mail)'" <linux1394-devel@lists.sourceforge.net>

"Mark Knecht" <mknecht@controlnet.com> writes:

> Manfred,
>    Thanks very much for the background. That is indeed interesting.
> 
>    I'm currently making my first real attempt at building a recording studio
> using a lot of Linux. There is a lot of new Linux software out there for
> recording audio, doing MIDI stuff, soft synthesizers and more. Most of the
> software that's more professionally oriented is using alsa, and also using
> jack. Since a number of the tools I'll probably be running will be on
> separate computers, I was thinking it might make sense to get the audio from
> one PC to another using 1394 instead of any form of a sound card. A $39 OHCI
> card is preferable to a $300 high end sound card. It would be nice to be
> able to use a PC as a peripheral, running a program, and delivering it's
> audio content real time.
> 
>    I think that your and Kristian's work could possibly be part of that.
> Additionally we might need some form of an alsa driver for a 1394 card. The
> peripheral computer really doesn't need to know that the output is a 1394
> cable and not a speaker, right? :-)

An alsa interface for the IEC61883-6 driver (amdtp.c = audio and music
data transmission protocol = IEC61883-6) was one of my original goals
when I wrote the driver.  However, as it is now, the amdtp requires a
special ioctl to configure stuff like isochronous channel and
transmission rate.  I never really studied the alsa interface, and the
current amdtp interface works for me.  Also, recently I've been
thinking that if 1394 audio should be more integrated with the rest of
linux it would be better done through a plug-in for a userspace media
library such as gstreamer or jack, which interfaces to the amdtp
driver.

Kristian





