Message-ID: <4981FB5B.4080003@s5r6.in-berlin.de>
Date: Thu, 29 Jan 2009 19:54:19 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: kernel BUG at drivers/ieee1394/dma.c:173!
References: <1233053211.5434.9.camel@monster.ev>	<497F32D5.1030304@s5r6.in-berlin.de>
	<1233227827.4923.32.camel@monster.ev>
In-Reply-To: <1233227827.4923.32.camel@monster.ev>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: valery.bickov@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

Valery A. Bickov wrote:
> For a while I've writ two samples which produces kernel bug.

Great, thanks for the test case.

For now I logged this issue at
http://bugzilla.kernel.org/show_bug.cgi?id=12573 at least for bookkeeping.

Since you mentioned that you also tried a Gentoo kernel, i.e. are
certainly used to compile kernel and libraries from source, you could
try the following without much effort:

  - Configure the kernel with
    CONFIG_FIREWIRE=m
    CONFIG_FIREWIRE_OHCI=m
    i.o.w. enable the new FireWire stack.
    Install and load firewire-ohci (and its dependency firewire-core).

  - Emerge libdc1394 with the "juju" use flag switched on.
    Or build vanilla libdc1394 with the proper juju build option.
    Or wait a few days until libdc1394 v2.1.0 is released which will
    support both video1394 and firewire-core out-of-the-box without
    special compile-time configuration.

  - Test your application on top of the new drivers.

http://ieee1394.wiki.kernel.org/index.php/Juju_Migration has some
information for distributors and users who want to switch from the
classic ieee1394 drivers to the new firewire drivers.
-- 
Stefan Richter
-=====-==--= ---= ===-=
http://arcgraph.de/sr/



