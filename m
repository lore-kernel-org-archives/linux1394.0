Reply-To: <jamesg@uroam.com>
From: "James Goodwin" <jamesg@uroam.com>
Subject: RE: How can I help?
Message-ID: <OLEAJILPACPICKCLJJHCMEPKDIAA.jamesg@uroam.com>
MIME-Version: 1.0
In-Reply-To: <E19OOm4-0004WE-00@sc8-sf-list2.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 16:15:03 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: crawford@goingware.com

> I think what would work well would be if you can suggest some
> specific, focused
> tasks to me that need doing.  Then I can pick one to start with and maybe
> contribute something of substance.
>
> I'm pretty familiar with SBP2 by now.  I have several
> firewire/ata bridges.
> I've done SBP2 programming both in embedded environments, on the
> Oxford 911
> chip, and in Mac OS X device drivers, as well as with the Apple FireWire
> Reference Platform.  I also have a Blue & White G3 Macintosh with
> a PCILynx
> that can run Apple's firebug to use as a protocol sniffer.

Another nice project would be gap count optimization. An optimized bus can
result in 20 to 30% performance increase for sbp2 devices in some cases.
I've seen this benefit after hacking the gap count to a lower value (for
some benchmarking).    =)

--James




