Message-ID: <47BC6EEC.4020000@s5r6.in-berlin.de>
Date: Wed, 20 Feb 2008 19:18:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.25-rc2: ohci1394 problem
References: <47BBDB07.80409@m3y3r.de> <47BBF771.40203@s5r6.in-berlin.de>
	<47BC6918.4000203@m3y3r.de> <47BC6E42.10409@s5r6.in-berlin.de>
In-Reply-To: <47BC6E42.10409@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Meyer <thomas@m3y3r.de>
Cc: linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

I wrote:
>>> Thomas Meyer wrote at LKML:
>>>> With 2.6.25-rc2 my kernel log consists mainly of:
>>>>
>>>> "ohci1394: fw-host0: Unhandled interrupt(s) 0xfc7cfe0c
> 
> There are junk interrupt events sent to ohci1394's IRQ handler.

PS, do you still have the log lines which come from ohci1394's
initialization?
-- 
Stefan Richter
-=====-==--- --=- =-=--
http://arcgraph.de/sr/



