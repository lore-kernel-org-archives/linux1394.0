Message-ID: <41B5D3A6.5090303@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: Re: Hotplug patch
References: <1102317667.1842.23.camel@spiff> <1102392832.6743.31.camel@kino.dennedy.org>
In-Reply-To: <1102392832.6743.31.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  7 08:39:03 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Damien Douxchamps <ddouxcha@is.naist.jp>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Mon, 2004-12-06 at 16:21 +0900, Damien Douxchamps wrote:
> 
> 
>>This is a patch I sent some time ago. Since there seems to be more patch
>>activity these days - thanks Dan - I repost it now. It is still valid
>>against the latest SVN rep.
> 
> 
> Yes, I am working on it, but there is such a backlog I need to proceed
> chronologically to keep it sane. Tonight, I synced my working copy
> against bitkeeper linux-2.6. It is not yet checked into our subversion
> pending testing. Next, I will be apply patches submitted to the mailing
> list from as far back as May 29 beginning with Randy Dunlap's patch to
> make config IEEE1394 select NET - easy one :-).

Wow, I had completely forgotten that patch.  The author of Kconfig
software and several subsystem maintainers really don't want to see
SELECT used to enable/turn on user-visible config options.
It was really intended to enable/turn on hidden config options
(i.e., ones that are more like secondary effects of user-visible
config options).

For eth1394, ah, I just looked and I don't see why a change is
needed (now).  It now says:
config IEEE1394_ETH1394
	tristate "Ethernet over 1394"
	depends on IEEE1394 && EXPERIMENTAL && INET
and INET cannot be set without NET being set.

I suggest that you drop the "SELECT NET" patch.

-- 
~Randy



