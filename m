Date: Sun, 25 Aug 2013 13:06:16 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: jackd+ffado causes kernel lock ups
Message-ID: <20130825033616.GB10015@marvin.atrad.com.au>
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<1377356321.702529374@f344.i.mail.ru>
MIME-Version: 1.0
In-Reply-To: <1377356321.702529374@f344.i.mail.ru>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ???????? <ilia_2s@mail.ru>
Cc: jwoithe@just42.net, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, ffado-devel <ffado-devel@lists.sourceforge.net>

On Sat, Aug 24, 2013 at 06:58:41PM +0400, ???????? wrote:
> Hello, now I have a vocation in Europe and can't test smth. on real hardware. 

Fair enough.  Thanks for the information and please do keep making comments. 
The more information we have the greater the chance that we'll find the
culprit.

> But I can confirm, that since r2379 a kernel become to locks up more frequently.

Noted.  I'm not sure what this observation means because I was able to start
r2379 many times without error 2-3 days ago.  One big puzzle for me at
present is why suddenly I'm seeing problems when no software changes have
occured on the system over the time concerned.

The change in r2379 is, for all intents and purposes, independent of the
audio streaming code so it's hard to see what it's done which might make the
problem more likely.  This is why I'm thinking that there might be a subtle
overflow bug somewhere.  But it's early days.

> >My suspicion at present is that there is a bug in ffado's Fireface driver
> >relating to sample rates which is causing sync problems at start up. 
> >However, I wouldn't have thought that this should be sufficient to trip the
> >kernel up and freeze the machine solid.
> 
> All changes in the latest releases linked with sample rate functions and
> of course I think that you are right.

FYI, as per a follow up message I have pretty much ruled out a direct link
between these changes and the bug.

> My PC have a 16Gb RAM and 32 GB swap for it, and i7-3520M CPU, I think
> this is a reason for waiting a lock up appx. for 30 sec and saves all
> messages to syslog.

Quite possibly.  It would take more time for your system to exhaust its
memory and therefore there's every likelihood that some messages will be
flushed to the system log files prior to the freeze.

> Also I can inform that you can escape kernel lock up if you to be in time
> for disconnect a firewire cable when a "waitForPeriod: wait extended since
> period not ready..." message will appear.

Basically it's good to exit at any point before memory is completely
exhausted.  I'm not sure the "waitForPeriod" message is particularly
significant - I see that at times during normal operation and it's a
consequence of the course timing information we receive indirectly from the
fireface.

Regards
  jonathan



