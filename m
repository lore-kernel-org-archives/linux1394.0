Subject: Re: Thanx for ur responses on my iso context query
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030722102419.17441.qmail@webmail10.rediffmail.com>
References: <20030722102419.17441.qmail@webmail10.rediffmail.com>
Message-Id: <1058921395.13987.788.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 22 17:51:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, rajamd@india.hp.com

On Tue, 2003-07-22 at 03:24, Ramanathan Ramakrishnan wrote:
> hi all,
>    Thanx for ur responses to my iso context query.We implemented 
> MCAP and tested between 2 linuxes.it works ok.But when we did 
> interop tests with XP. we found with an analyzer that XP proceeds 
> always on the Default broadcast channel for every packet.If this 
> is the case should'nt we also proceed on the DBC?.is a full 
> fledged mcap needed right now?.pls send ur comments on this

According to RFC 2734, multicast group addresses 224.0.0.1 and 224.0.0.2
can only use the broadcast channel.  Other multicast group channels may
use the broadcast channel or use a different channel if that channel is
set up according to MCAP.  Without knowing too much about your
methodology, it sounds like either Win XP does not use/implement MCAP or
it just didn't setup a different channel via MCAP for your other
multicast groups.

Could you send a patch for your MCAP implementation to the list?   I'd
be interested in seeing it and others may be as well.

-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




