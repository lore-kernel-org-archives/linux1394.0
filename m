From: Gerald Britton <gbritton@doomcom.org>
Subject: Re: Does anyone know of an affordable 1394 bus analyzer
Message-ID: <20040520212923.GA29254@fog.sekrit.org>
References: <01C43E84.0CBAF240.kenelm@alum.mit.edu> <40AD165B.2070704@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <40AD165B.2070704@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 20 14:30:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: "kenelm@alum.mit.edu" <kenelm@alum.mit.edu>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Thu, May 20, 2004 at 01:34:35PM -0700, Mark Knecht wrote:
> Kenelm L. McKinney wrote:
> >Hi,
> >
> >I am trying to monitor the ieee1934 asynchronous transactions between a 
> >Samsung T-165 HDTV tuner and a JVC D-VHS deck.  I am looking for some kind 
> >of  bus analyzer solution to record the transactions.   I don't need a 
> >full blown bus/protocol analyzer, as I am sure the transactions are well 
> >formed. I just need to see what the 1394 packet payloads are.
> >
> >Does anyone know of an affordable  solution?
> >
> >Is it possible to place the raw1934 driver in promiscuous mode?
> >
> >Any thoughts anyone has would be much appreciated.
> >
> >Thanks.
> >
> >-Kenelm McKinney
> >kenelm@alum.mit.edu
> >
> 
> Well, there's the somewhat useful 'Nosy' for the PCI Lynx card. Runs 
> under Linux. Costs less than $50 to try.
> 
> http://bitplanet.net/nosy/

Nosy works great, you probably want to use the subversion repo version.
It doesn't seem to work properly with lock transactions or isochronous
packets yet, but i suspect that can be fixed.  It looks like it hasn't
really been touched in quite a while though.

				-- Gerald

> Mark
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: Oracle 10g
> Get certified on the hottest thing ever to hit the market... Oracle 10g. 
> Take an Oracle 10g class now, and we'll give you the exam FREE.
> http://ads.osdn.com/?ad_id=3149&alloc_id=8166&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 



