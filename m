Message-ID: <27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
Date: Sat, 6 Dec 2008 23:21:21 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: libraw1394-2.0.1?
In-Reply-To: <20081202012742.GL2348@ltw.loris.tv>
MIME-Version: 1.0
References: <20081201212732.GH2348@ltw.loris.tv>
	<27dd34e60812011331q21debf98occce635059ecf6b2@mail.gmail.com>
	<20081201213914.GI2348@ltw.loris.tv>
	<27dd34e60812011459w13379762qa14d030816b7598d@mail.gmail.com>
	<20081202012742.GL2348@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I want to address most of these before the next release.

On Mon, Dec 1, 2008 at 5:27 PM, Adrian Knoth <adi@drcomp.erfurt.thur.de> wrote:
>
> Three things I see so far:
>
>   - raw1394_read_cycle_timer() cannot be called before iso_xmit_init()
>     due to missing handle->iso.fd (fd for ioctl). We need to either
>     code around this or set handle->iso.fd earlier in libraw1394.
>
>     Details are described in comment:
>         http://subversion.ffado.org/ticket/78

I am looking into it this weekend. I do not see why it can not use
handle->local_fd instead of handle->iso.fd. local_id is available upon
successfully acquiring a handle.

>   - the iso packet handlers are not called. Also mentioned by ppalmers
>     in the ticket above. This could be libraw1394 using the wrong FDs
>     for epoll (strace at least shows epoll for /dev/fw0 and /dev/fw1,
>     so this seems to be fine) or the kernel not updating the FD.
>
>     Do you have an idea/guess? s5r6 adviced to check for IR, at least
>     we have some: http://adi.loris.tv/iso-callbacks (around 00:05:42)

Hmm, dvgrab and Kino use poll and have been working for DV for
isochronous including transmission in Kino. So, fundamentally it
should be working. Maybe there is something in the way ffado is
initializing iso that is hitting a bug. Or is this specifically for
multiple handles and calling the handler on each one?

>   - iso channel allocation reuses already claimed channels. For now, I

already addressed

-- 
+-DRD-+



