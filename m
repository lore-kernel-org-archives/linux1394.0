Message-ID: <4390C806.3040501@esitcom.org>
From: Raphael Jacquot <sxpert@esitcom.org>
MIME-Version: 1.0
Subject: Re: Broadcast writes and AVC devices
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de> <20051202000708.GE5526@conscoop.ottawa.on.ca> <4390022C.7010907@s5r6.in-berlin.de> <43900C53.9050802@s5r6.in-berlin.de> <439074AC.3070307@ai.sri.com> <4390B378.2030702@s5r6.in-berlin.de> <4390C494.4080507@ai.sri.com>
In-Reply-To: <4390C494.4080507@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 14:18:04 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Kurt Konolige wrote:
> Stefan, I've had this problem for several years, ever since the IEEE1394 
> drivers started doing broadcast writes (BTW, MSW doesn't seem to do 
> them).  I have to patch the drivers (nodemgr.c) to get rid of broadcast 
> writes; I've done printk tests to verify this is where the device hangs. 
>  It's also been verified by the company that makes the devices.  This is 
> just one device, so I don't know if others might also be affected.

appears to me like a rather annoying bug in the device...
<troll>
is it running windows embedded by chance ?
</troll> ;D



