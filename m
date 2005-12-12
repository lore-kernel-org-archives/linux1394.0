Subject: Re: How can I get the number of ISO channels of a card?
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <439C5400.8050000@s5r6.in-berlin.de>
References: <1134279591.2425.11.camel@localhost>
	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>
	 <439C13FA.8040401@s5r6.in-berlin.de> <1134308184.2425.60.camel@localhost>
	 <439C4D48.8000702@s5r6.in-berlin.de>  <439C5400.8050000@s5r6.in-berlin.de>
Message-Id: <1134394489.2345.54.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 05:37:15 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Sun, 2005-12-11 at 17:29 +0100, Stefan Richter wrote:
> I wrote:
> > If we speak about iso channels and bandwidth:
> ...
> > However, how far it can be _automated_ is another topic. Just one of the 
> >  problems is that _who_ allocates/ reallocates/ deallocates is specific 
> > to application protocols. I.e. is the talker, a listener, or another 
> > node responsible for it?
> 
> An older discussion about it, you surely remember it:
> http://sourceforge.net/mailarchive/forum.php?thread_id=3632976&forum_id=5389

Yes indeed ;-) The problem is that it only works if every app does
reserve bandwidth and very few (if any) is doing that (IIRC).

> > Only the place _where_ to allocate/ reallocate/ 
> > deallocate is standardized for all protocols on top of IEEE 1394: It is 
> > the Isochronous Resource Manager.
> 
> Steps involved in talking with the IRM:
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=109979055921850
> 
> The IRM's node ID can be found from the local node's topology map, or 
> simpler with raw1394_get_irm_id().

Great. This with the previous thread you mentioned will let me solve the
bandwidth issue.

Damien

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://chihara.aist-nara.ac.jp/





