Date: Thu, 26 Feb 2009 18:03:20 +0100
From: Ingo Molnar <mingo@elte.hu>
Subject: Re: [git pull] DVB + ieee1394: firedtv driver
Message-ID: <20090226170320.GA25475@elte.hu>
References: <tkrat.847a062a8a488f0d@s5r6.in-berlin.de>
	<20090226013708.GA16892@elte.hu>
	<49A6BC72.5050206@s5r6.in-berlin.de>
	<alpine.LFD.2.00.0902260824470.3111@localhost.localdomain>
MIME-Version: 1.0
In-Reply-To: <alpine.LFD.2.00.0902260824470.3111@localhost.localdomain>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Henrik Kurelid <henrik@kurelid.se>, Mauro Carvalho Chehab <mchehab@infradead.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Ben Backx <ben@bbackx.com>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, linux-media@vger.kernel.org


* Linus Torvalds <torvalds@linux-foundation.org> wrote:

> Two choices that I can see:
> 
>  - do the ieee1394_init() as a fs_initcall(), earlier
> 
>  - move drivers/ieee1394 linking up to before drivers/media
> 
> but I suspect that drivers/media wants to be early, in order to do the 
> _media_ layer initialization early.
> 
> Does this work?

yes, i just tested it and your patch fixes the crash:

 mercury:~> uname -a
 Linux mercury 2.6.29-rc6-tip-02011-gb62a1ed-dirty #250 SMP Thu 
 Feb 26 19:00:54 CET 2009 i686 athlon i386 GNU/Linux
 mercury:~> uptime
  19:02:51 up 0 min,  1 user,  load average: 3.97, 1.10, 0.37

Tested-by: Ingo Molnar <mingo@elte.hu>

Thanks!

	Ingo



