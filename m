Message-ID: <41B67F70.70405@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: Re: Hotplug patch
References: <1102317667.1842.23.camel@spiff>	 <1102392832.6743.31.camel@kino.dennedy.org>  <41B5D3A6.5090303@osdl.org> <1102467771.4251.6.camel@kino.dennedy.org>
In-Reply-To: <1102467771.4251.6.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  7 20:18:26 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, bunk@stusta.de

Dan Dennedy wrote:
> On Tue, 2004-12-07 at 08:00 -0800, Randy.Dunlap wrote:
> 
>>For eth1394, ah, I just looked and I don't see why a change is
>>needed (now).  It now says:
>>config IEEE1394_ETH1394
>>	tristate "Ethernet over 1394"
>>	depends on IEEE1394 && EXPERIMENTAL && INET
>>and INET cannot be set without NET being set.
>>
>>I suggest that you drop the "SELECT NET" patch.
> 
> 
> It was not added for eth1394, although that seems like a logical
> conclusion. Rather, it was added because various routines in ieee1394
> core are using skb and because making NET a dependency only can be
> confusing in the menuconfig and xconfig - like how do I turn this sucker
> on?

Well, that's how most of the config system works... :)

> Actually, I see now it was Adrian Bunk who had submitted it. Please,
> what do you recommend now?

(adding Adrian:)

Well, I'm missing all of that history, and it is informative
and a good reminder, so thank you.

Yes, after ieee1394 core was switched over to using skbs,
it needs core networking support.  If it (NET) were just a small
"library" of functions, I would agree with a "select NET"
being added to top-level IEEE1394 config option.

[me builds with & without CONFIG_NET to compare sizes...
sizes are on P4 SMP]

CONFIG_NET and no other networking options adds (all in
linux/net/):

    text    data     bss     dec     hex filename
   10645     486     176   11307    2c2b socket.o
      14     132       0     146      92 sysctl_net.o
   83648    5400    3260   92308   16894 core/built-in.o

so CONFIG_NET adds about 94 KB of code and a small amount
of data.  Hm, I think that's acceptable so I would go
ahead and add the "select NET" on the top-level
IEEE1394 config.

If enabling CONFIG_NET had added a huge amount of code/data
(whatever huge is to someone), I would have suggested that
the user should have to enable/config NET instead of
using 'select' for it.

HTH.
-- 
~Randy




