Subject: Re: Panic while pinging from ip/1394
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040324104026.24092.qmail@webmail7.rediffmail.com>
References: <20040324104026.24092.qmail@webmail7.rediffmail.com>
Message-Id: <1080143121.4603.6.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 07:50:19 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2004-03-24 at 02:40, Ramanathan Ramakrishnan wrote:
> Hi all,
> while pinging from a linux box loaded with ip/1394, against . I got a panic 
> 
> Kernel Bug at ieee1394_transactions.c:180 process ping (pid 1515, stack page=c3cab000.
> 
> Looking into it the line it happens is
> 
> BUG_ON(!test_and_clear(packet->tlabel, tp->pool));
> 
> Now why should this happen ie a tlabel of one packet gets cleared before the concerned packet clears it?. Steve any idea?. This bug has be eluding me for over a month

I vaguely remember seeing something like that a long time ago, but I
thought it was fixed.  Unfortunately, I don't remember the details. 
What version of code are you using?

> 
> Regards
> Ramanathan.R 
-- 
Steve Kinneberg




