Message-ID: <a5536fa205071919232cf88f02@mail.gmail.com>
From: Russel Hill <russh347@gmail.com>
Reply-To: Russel Hill <russh347@gmail.com>
Subject: Re: weird receive phenomonen
In-Reply-To: <35c8dbf3367149c7ea3c1b054d1741ed@key.net>
Mime-Version: 1.0
References: <35c8dbf3367149c7ea3c1b054d1741ed@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 19 19:31:19 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On 7/19/05, Travis Griggs <tgriggs@key.net> wrote:
> We have a (soft) real time data acquisition program that receives on
> multiple channels. We're not sure exactly how we get into this state,
> it seems to occur at startup time mostly, where the receive iterates()
> process long bursts of packets. We use an irq of 1 and ring size of
> 400. The weird thing, is that after it "gets going" it tends to level
> off, and the separate receive threads interleave nicely. But when it's
> doing these long bursts, the other receive threads stall for too long
> to meet our soft real time requirements. We're not sure to suspect an
> increase in number of channels, a rise in bandwidth, or a switch to a
> Belkin card as a suspect. I assume that a sched_yield() inside of a
> callback is not a good thing? I admit to not even trying it.

libraw1394 sends all packets for a given handle to the callback (see
the while loop in iso.c, at about line 475).  If there's enough time
between starting reception and the first loop_iterate call, then there
could be a lot of packets ready.  For this situation it might be
better if the number of packets sent per loop_iterate call was limited
to a small number (1?).



