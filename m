Subject: Re: (no subject)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <BBB6237650CA944589020BD305A2746102BC7F@exchange.0.168.192.in-addr.arpa>
References: <BBB6237650CA944589020BD305A2746102BC7F@exchange.0.168.192.in-addr.arpa>
Message-Id: <1051200944.589.2750.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 09:16:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Schweineberg <chs@am3.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-04-22 at 23:31, Christian Schweineberg wrote:
> Hello to all,
> One question: Is someone working on multicast stuff for IP over 1394? I have some questions regarding to this.

I can't speak for anyone else, but I have gotten to multicast stuff yet,
though I have been working on eth1394 (off and on) for a while.  It is
on my mental TODO list.  The current state of eth1394 is that it does
not support mutlicast, broadcast, nor MCAP, among a couple other
things.  I'm going to be spending the next couple days cleaning up the
link fragmentation support patch that seems to be working now.

>  
> best regards
>  Christian
>  
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




