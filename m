Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040114141226.GD507@phunnypharm.org>
References: <1064340728.6656.94.camel@stevek.acms.com>
	 <1065460474.19790.7.camel@stevek.sncorp.intranet.com>
	 <3F89B84B.9070606@ict.tuwien.ac.at>
	 <1066322810.9964.4431.camel@stevek.sncorp.intranet.com>
	 <20040114141226.GD507@phunnypharm.org>
Message-Id: <1074098332.6574.287.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 14 08:40:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-01-14 at 06:12, Ben Collins wrote:
> Was this last patch still good? If so, I am going to apply it today.

I'm not entirely sure at this point.  The libraw1394 patch should be
really close.  The kernel side patch may need a few fixes (and only
applies to the config-rom branch).  If you commit the libraw1394 patch,
you'll probably want to at least make a stub in the kernel raw1394.c.  I
seem to recall trying the case where libraw1394 was updated and the
kernel was not and getting unexpected results.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





