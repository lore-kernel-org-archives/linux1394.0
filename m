From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.4.21-pre6 with Rev 893 hangs on load of ohci1394
Message-ID: <20030420000755.GD2528@phunnypharm.org>
References: <qwwfzoe13nf.fsf@decibel.fi.muni.cz> <20030419231348.GB2528@phunnypharm.org> <qwwbrz212eb.fsf@decibel.fi.muni.cz>
Mime-Version: 1.0
In-Reply-To: <qwwbrz212eb.fsf@decibel.fi.muni.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 19 17:20:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Petr Konecny <pekon@informatics.muni.cz>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Apr 20, 2003 at 01:41:16AM +0200, Petr Konecny wrote:
> >>>>> Ben Collins (Ben) said:
> 
>  Ben> What happens when you compile is MP? Could you try that please?
> I suppose you meant UP. That does not hang.
> 
>  >> I was able to run an older Rev with pre6. Although I forgot which one.
>  >> It would be cool if there was some way to tell an exact Rev from binary
>  >> modules.
> 
>  Ben> strings /lib/modules/.../ohci1394.o | grep Rev
> That tells me revision of ohci1394, not the whole thing. It's not really
> that important. I have a revision that seems to work fine here (with
> 2.4.21-pre5-ac3), and all other after that freeze the box when I use a
> digital camera. I wish I wrote down which revision it was.
> 
> Unfortunately this always happens in X so I got no oops.  It can be
> unrelated to firewire, since I am forced to use nvidia drivers. FYI the
> hang I reported happens even in single user mode without X, the kernel
> is not tainted.

Does it happen without any devices attached, and if not what occurs
after loading ohci1394 and then attaching a device? Is hotplug enabled?
If so, disable it to make sure the lockup is in ieee1394/ohci1394 and
not in some module loaded by hotplug for an attached device.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



