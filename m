Subject: Re: Re: Panic while pinging from ip/1394
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040325053020.14539.qmail@webmail31.rediffmail.com>
References: <20040325053020.14539.qmail@webmail31.rediffmail.com>
Message-Id: <1080349245.6042.10.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 26 17:02:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>
Cc: Steve Kinneberg <kberg@pobox.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ramanathan,
Were you doing anything else with the FireWire bus when this happened? 
I cannot reproduce any kernel panics with ping, ping -f, telnet, or
ftp.  I do remember seeing that BUG_ON() line being triggered at one
point long ago, but I honestly don't remember what it was that I did to
solve it.

Can you provide more details as to how you get the panics to happen? 
Also, can you try working with a fresh copy of the config-rom-2.4 branch
in case some of the other files are old somehow?


On Wed, 2004-03-24 at 21:30, Ramanathan Ramakrishnan wrote:
> Hi steve,
>  The code base i am using is the 1181 linux-2.4 config ROM, on a linux-2.4.20 kernel. 
> 
> Regards
> Ramananthan.Ramakrishnan
> 
> On Wed, 24 Mar 2004 Steve Kinneberg wrote :
> >On Wed, 2004-03-24 at 02:40, Ramanathan Ramakrishnan wrote:
> > > Hi all,
> > > while pinging from a linux box loaded with ip/1394, against . I got a panic
> > >
> > > Kernel Bug at ieee1394_transactions.c:180 process ping (pid 1515, stack page=c3cab000.
> > >
> > > Looking into it the line it happens is
> > >
> > > BUG_ON(!test_and_clear(packet->tlabel, tp->pool));
> > >
> > > Now why should this happen ie a tlabel of one packet gets cleared before the concerned packet clears it?. Steve any idea?. This bug has be eluding me for over a month
> >
> >I vaguely remember seeing something like that a long time ago, but I
> >thought it was fixed.  Unfortunately, I don't remember the details.
> >What version of code are you using?
> >
> > >
> > > Regards
> > > Ramanathan.R
> >--
> >Steve Kinneberg
> >
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





