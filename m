From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading FireWire disk fails. [ ... ]"
Message-ID: <20051127171731.GA2899@localhost>
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4389C6EE.1070800@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 09:18:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan

On Sun, Nov 27, 2005 at 03:47:10PM +0100, Stefan Richter wrote:
> Wolfgang Pfeiffer wrote on 2005-11-26:
> >On Sat, Nov 26, 2005 at 09:43:00PM +0100, Wolfgang Pfeiffer wrote:
> >>On Sun, Nov 13, 2005 at 07:14:01PM +0100, Wolfgang Pfeiffer wrote:
> >>>Without the mentioned workaround: Firewire dead-ends on 2.6.14.1.
> 
> Still, could you generate an "excessive debug" log under 2.6.14.x for a 
> failing session?

Yes, I can. But does it mean my email telling about my old "excessive
debug" log from Nov 15 did not reach you?:
-----------------------------------------------------
> Hm, thanks. :-(
>
> Could you also create an 'excessive' log with the original 2.6.14.x
> kernel without disable_irm=1, i.e. for a failing session?

Yes:
http://wolfgangpfeiffer.com/kern.log.2.6.14-1.untouched.txt

The log is from the moment this "untouched" 2.6.14.1 is booted with
IRM not being disabled, as it seems:
------------------------------------------------------

(I removed the pointed brackets ("<>") in the "quote" above around the URL
this time, hoping the URL will show up on the archived thread this time ..

http://sourceforge.net/mailarchive/forum.php?thread_id=8964383&forum_id=5389

But please let me know if you just need a second excessive log for a
failing session: I'll try to generate one in that case; no problem ...

>    [ .... ]
> 
> (BTW, please keep linux1394-devel CCed even if you don't chose to 
> subscribe. Nevertheless thanks for the report.)

Yes. Sorry for not doing it the last times ...

'til then
Wolfgang

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



