Date: Thu, 14 Jun 2012 15:11:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: help with IEC61883 and IEEE1394 / IEEE1722
Message-ID: <20120614151132.4111cdd8@stein>
In-Reply-To: <4FD9A930.1020107@ladisch.de>
References: <4FCE4EE0.9030804@web.de> <4FCF070E.50700@ladisch.de>
	<20120606144803.1481c537@stein> <20120606145356.25c931c2@stein>
	<4FD5DCB5.70500@web.de> <4FD642A2.3080200@ladisch.de>
	<4FD9A33D.7020901@web.de> <4FD9A930.1020107@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Christoph Kuhr <christoph.kuhr@web.de>

Added linux1394-devel back in, although it is only marginally on topic.

On Jun 14 Clemens Ladisch wrote:
> Christoph Kuhr wrote:
> >> Jack uses ALSA; ALSA will get a kernel driver; there is nothing else.  :-/
> >> (Well, there's video, but a V4L2 driver would probably be in the kernel
> >> too.)
> >
> > i dont want to address alsa directly, but amdtp and pcm... only frames and samples.
> 
> But frames and samples is what ALSA is about.
> 
> > the reason for it is, that there could be storage without the need for an alsa driver.
> > prerequisit: the soundcards wordclock is synchronized to a PTP clock.
> >
> > for example:
> > there is an AVB JACK Client, that receives a stream. it then
> > decapsulates/decodes it and pushes into jack buffer, so that ie ardour can connect to it.
> > so it is not using alsa at all!?
> 
> But you need _some_ interface between that AVB driver and Jack, and
> it would end up looking just like ALSA.

Christoph could certainly write a Jack backend client similar to NetJack.
But if he ends up needing a kernel part and a userspace part for that,
i.e. a new kernel-to-usermode ABI would be involved, then the difficulty
of the project would be increased and the acceptance both upstream and
downstream dramatically decreased.

Second, if a Jack client solution would mean having to reimplement some of
what ALSA (the kernel ALSA core or/and the userspace libalsa) already
provide, then just writing an ALSA kernel driver directly would appear to
be the leaner and more maintainable choice.

Third, an implementation as Jack client would restrict the userbase
of this project to those who don't mind having to run Jack and having to
make their audio applications work with Jack.  E.g., somehow I have
difficulties imagining an automotive embedded computer running Jack as
part of its core infrastructure.

However there are some more points to consider, like
  - does Christoph perhaps feel more at home with writing 10000 LOC
    usermode code compared to 2000 LOC kernelmode code?
  - Does he care about audio only or would he like his code to be
    partially reusable for video bridging as well?
  - Is this about streaming only, or is IEEE 1722.1-draft discovery and
    connection management in scope as well?
  - What about the clock synchronization aspect of AVB networks, is it
    posing any requirements on the to be used programming interfaces and
    on the to be targeted client software?
-- 
Stefan Richter
-=====-===-- -==- -===-
http://arcgraph.de/sr/



