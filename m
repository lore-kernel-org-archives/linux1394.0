From: "Ben Backx" <ben@bbackx.com>
References: <200803041422.59490.jwilson@redhat.com>
	<47CDAD6C.1060206@s5r6.in-berlin.de>
In-Reply-To: <47CDAD6C.1060206@s5r6.in-berlin.de>
Subject: Read Configuration Rom
Date: Fri, 16 May 2008 16:40:48 +0200
Message-ID: <001c01c8b762$d5475900$7fd60b00$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I'm back, still alive :-)
First of all: a big thanks to the mailing list, and specially Stefan, for
all the help. The basic driver is working now, and there are already public
patches available for everyone to play with
(http://www.kernel.org/pub/linux/kernel/people/gregkh/gregkh-2.6/patches/ldp
/dvb-add-firesat-driver.patch).

But now the next problem: device recognition, again. But this time, a bit
different.
The driver knows he has to kick in when he detects a device, but he doesn't
recognise the right version (there are 4: DVB-S, DVB-C, DVB-T and DVB-S2).
Apparently, the old code used a not so clean way to recognise the version.
This now results in DVB-S2-devices being recognised as DVB-S-devices. And
that's not good.

The solution is to read the configuration Rom, because it contains an entry
with the version of the device that doesn't change when new revisions are
being launched.
So, now's the question: how can I read the configuration rom from my
firewire device?
I've been looking at the code of gscanbus (because it's able to read the
rom), but it looks quite complex. Perhaps there is no 'easy' way, so be it.
But if there's one, why not use it ;-)


Regards,
Ben




