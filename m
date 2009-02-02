Subject: Re: kernel BUG at drivers/ieee1394/dma.c:173!
From: "Valery A. Bickov" <valery.bickov@gmail.com>
In-Reply-To: <4981FB5B.4080003@s5r6.in-berlin.de>
References: <1233053211.5434.9.camel@monster.ev>
	<497F32D5.1030304@s5r6.in-berlin.de>
	<1233227827.4923.32.camel@monster.ev>
	<4981FB5B.4080003@s5r6.in-berlin.de>
Date: Mon, 02 Feb 2009 17:44:10 +0300
Message-Id: <1233585850.31491.2.camel@monster.ev>
Mime-Version: 1.0
Reply-To: valery.bickov@gmail.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hello.

I've tried to use new FiWi stack with libdc1394 version 2.1.0, and it
works fine :) Error with ROI was not occurred.

But I'm surprising that all works with libraw1394 version 1.2.1 which I
have installed.

В Чтв, 29/01/2009 в 19:54 +0100, Stefan Richter пишет:
> Valery A. Bickov wrote:
> > For a while I've writ two samples which produces kernel bug.
> 
> Great, thanks for the test case.
> 
> For now I logged this issue at
> http://bugzilla.kernel.org/show_bug.cgi?id=12573 at least for bookkeeping.
> 
> Since you mentioned that you also tried a Gentoo kernel, i.e. are
> certainly used to compile kernel and libraries from source, you could
> try the following without much effort:
> 
>   - Configure the kernel with
>     CONFIG_FIREWIRE=m
>     CONFIG_FIREWIRE_OHCI=m
>     i.o.w. enable the new FireWire stack.
>     Install and load firewire-ohci (and its dependency firewire-core).
> 
>   - Emerge libdc1394 with the "juju" use flag switched on.
>     Or build vanilla libdc1394 with the proper juju build option.
>     Or wait a few days until libdc1394 v2.1.0 is released which will
>     support both video1394 and firewire-core out-of-the-box without
>     special compile-time configuration.
> 
>   - Test your application on top of the new drivers.
> 
> http://ieee1394.wiki.kernel.org/index.php/Juju_Migration has some
> information for distributors and users who want to switch from the
> classic ieee1394 drivers to the new firewire drivers.




