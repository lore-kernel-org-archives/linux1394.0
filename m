Subject: Re: [patch] raw1394: fix locking in the presence of SMP and
	interrupts
From: Andy Wingo <wingo@pobox.com>
In-Reply-To: <200510091105.48336.dan@dennedy.org>
References: <1128530142.12591.26.camel@localhost.localdomain>
	 <200510091105.48336.dan@dennedy.org>
Message-Id: <1129028927.19772.34.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 11 04:10:29 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hey folks,

On Sun, 2005-10-09 at 11:05 -0700, Dan Dennedy wrote:
> I applied the patch, and the above looping 
> test ran fine 3 times.Works for me.

Anyone want to apply the patch to SVN? :-)

http://groups.google.com/group/fa.linux.kernel/msg/a4584cbcdebd8dbf?

Thanks,
-- 
Andy Wingo
http://wingolog.org/




