Message-ID: <4B588B07.5030004@s5r6.in-berlin.de>
Date: Thu, 21 Jan 2010 18:12:39 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: /dev/fw major not constant
References: <18716909.207531264078670713.JavaMail.www@wsfrf1112>
	<4B585958.1050008@s5r6.in-berlin.de>
In-Reply-To: <4B585958.1050008@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: paul.chavent@fnac.net
Cc: linux1394-devel@lists.sourceforge.net, Peter Stuge <peter@stuge.se>

Two things that I forgot when I posted...

Stefan Richter wrote:
[...]
> If you don't mind maintaining a
> local kernel patch, you could simply replace the dynamic allocation in
> fw_core_init() by a static major number of your choice.  Of course then
> it is up to you to avoid conflicts with major numbers of other subsystems.

In recent kernels, another option --- and perhaps the best one --- is
devtmpfs.  Then the kernel creates the device files itself; userland can
still add symlinks or whatever.

(Still, since you are using a lowlevel userland that differs from
mainstream Linux distributions, you should check back whether devtmpfs
is compatible with your userland.  If it isn't, it would be good if you
could notify the devtmpfs developers.)

> However, you could ask around at linux-embedded@vger.kernel.org or/and
> linux-hotplug@vger.kernel.org what other developers of embedded systems
> do in such cases.

If you do so, please Cc: linux1394-devel.  Responses could be of
interest to us here too.
-- 
Stefan Richter
-=====-==-=- ---= =-=-=
http://arcgraph.de/sr/



