From: "H.S." <hs.samix@gmail.com>
Subject: Re: [PATCH] firewire: core: check for 1394a compliant IRM,
	fix inaccessibility of Sony camcorder
Date: Sun, 30 May 2010 15:30:04 -0400
Message-ID: <htuebt$l80$1@dough.gmane.org>
References: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>	<4C017477.8000008@s5r6.in-berlin.de>	<4C0284E7.3050803@s5r6.in-berlin.de>	<tkrat.740b506673ccbf6d@s5r6.in-berlin.de>	<htu993$60f$1@dough.gmane.org>
	<4C02B483.9080802@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4C02B483.9080802@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Stefan Richter wrote:
> H.S. wrote:
>>> H. S., could you please test this?
>> Yes, I can give it a shot. Please pardon this basic question, should I
>> be downloading the vanilla kernel source, patching it, compiling it and
>> then testing it?
> 
> Either this or the sources of the Debian kernel that you are currently
> running.  The latter may perhaps be preferable for an easier switch
> between distributed kernel and patched kernel.
> 
>> Or is there a precompiled binary available for download
>> (i368 or amd64) with this patch included?
> 
> Alas not.
> (I could build such a package if I had Debian myself, but I don't.)

Okay. That is all I wanted to know (didn't want to reinvent the wheel).

> OK; the patching as additional step is going to be the easiest one.
> 
> A quick web search turned up the following pointers for using a custom
> kernel on Debian:
> http://www.debian.org/doc/FAQ/ch-kernel.en.html
> http://www.debian.org/releases/stable/i386/ch08s06.html.en
> (I hope the described method provides an already configured kernel
> source tree with Debian's configuration as baseline.)

No problem here. Download and compiling a kernel the debian way is not
strange to me.


> Before you start compilation, save the email with the patch somewhere,
> change into the top-level directory of the kernel sources, and apply the
> patch with "patch -p1 < /the/path/to/the/email".

I understand. I have used patches and related stuff, but never on a
program of this size.

I will report back how it goes as soon as I am able to do the experiments.

Thanks.


-- 

Please reply to this list only. I read this list on its corresponding
newsgroup on gmane.org. Replies sent to my email address are just
filtered to a folder in my mailbox and get periodically deleted without
ever having been read.




