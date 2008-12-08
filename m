Message-ID: <27dd34e60812080007u1ce85dbfkb05dddab749dc74b@mail.gmail.com>
Date: Mon, 8 Dec 2008 00:07:37 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: [PATCH libraw1394] Fix raw1394_read_cycle_timer() on firewire-core
In-Reply-To: <tkrat.c5147f512be673ef@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20081201212732.GH2348@ltw.loris.tv>
	<27dd34e60812011331q21debf98occce635059ecf6b2@mail.gmail.com>
	<20081201213914.GI2348@ltw.loris.tv>
	<27dd34e60812011459w13379762qa14d030816b7598d@mail.gmail.com>
	<20081202012742.GL2348@ltw.loris.tv>
	<27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
	<493BA5D2.9040105@s5r6.in-berlin.de>
	<20081207110008.GB2348@ltw.loris.tv>
	<tkrat.c5147f512be673ef@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Dec 7, 2008 at 5:33 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> From: Adrian Knoth <adi@drcomp.erfurt.thur.de>
> Date: Sun, 7 Dec 2008 12:00:08 +0100
>
> raw1394_read_cycle_timer() could not be called before iso_xmit_init()
> due to missing handle->iso.fd (fd for ioctl).
>
> Fix suggested by Dan Dennedy:  Use local_fd instead.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---

This was commited already in my branch, so it was not re-applied.

-- 
+-DRD-+



