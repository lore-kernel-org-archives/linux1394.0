From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.4.21-pre6 with Rev 893 hangs on load of ohci1394
Message-ID: <20030420012431.GF2528@phunnypharm.org>
References: <qwwfzoe13nf.fsf@decibel.fi.muni.cz> <20030419231348.GB2528@phunnypharm.org> <qwwbrz212eb.fsf@decibel.fi.muni.cz> <20030420000755.GD2528@phunnypharm.org> <qww65pa102z.fsf@decibel.fi.muni.cz> <20030420003219.GE2528@phunnypharm.org> <qwwznmmyoew.fsf@decibel.fi.muni.cz>
Mime-Version: 1.0
In-Reply-To: <qwwznmmyoew.fsf@decibel.fi.muni.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 19 18:36:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Petr Konecny <pekon@informatics.muni.cz>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Apr 20, 2003 at 02:59:19AM +0200, Petr Konecny wrote:
> >>>>> Ben Collins (Ben) said:
> 
>  Ben> On Sun, Apr 20, 2003 at 02:31:16AM +0200, Petr Konecny wrote:
>  >> >>>>> Ben Collins (Ben) said:
>  >> 
>  Ben> Does it happen without any devices attached, and if not what occurs
>  Ben> after loading ohci1394 and then attaching a device? Is hotplug enabled?
>  Ben> If so, disable it to make sure the lockup is in ieee1394/ohci1394 and
>  Ben> not in some module loaded by hotplug for an attached device.
>  >> Hangs without any devices and with /bin/true in /proc/sys/kernel/hotplug.
> 
>  Ben> I can reproduce it with an SMP kernel on a UP machine. I'll take it from
>  Ben> here, thanks.
> One more datapoint: Rev 866 works.

And 867 doesn't?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



