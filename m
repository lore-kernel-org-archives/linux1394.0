Subject: Re: xmit isoch hangs
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1119291019.4917.27.camel@kino.dennedy.org>
References: <f3cb67fb75f7331c3fe340244a181032@key.net>
	 <1119291019.4917.27.camel@kino.dennedy.org>
Message-Id: <1119474269.10185.20.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 22 14:13:26 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I think I reproduced it using very small buffer size on dv transmission.
I believe the fix is the following, in
libraw1394/src/iso.c:_raw1394_iso_xmit_queue_packets(), locate the line:
	while(stat->n_packets > 0) {
change it to:
	while(stat->n_packets > 1) {

On Mon, 2005-06-20 at 14:10 -0400, Dan Dennedy wrote:
> On Fri, 2005-06-17 at 11:12 -0700, Travis Griggs wrote:
> > I've been doing a bunch of testing with the latest 2.6.11.12 and most 
> > recent versions of both the driver and libraw. What I'm seeing is that 
> > from time to time, xmit over isoch hangs. Usually, a poll() call with a 
> > timeout catches the case where it's going to hang. It just times out. A 
> > variety of bandaids such as reseting the bus, or a sequence of 
> > stop/shutdown/init/start will often get it restarted. To make it worse 
> > though, I just had a case this morning where the poll passed, but then 
> > it hung/blocked indefinitely on the iterate. It's pretty frustrating, 
> > because sometimes it may take as long as 6 or 8 hours of heavy duty 
> > xmission before it stalls. The receive is known to be able to go days 
> > on end without problems. I'm curious what this might indicate to any of 
> > those more in the know about the guts of the driver.
> 
> I am thinking DMA may be going into an inactive state when the rawiso
> ring buffer is full. ohci1394 only awakes DMA when it enqueues the next
> buffer, but it does not enqueue additional buffers when its queue is
> full. Give me some to try to reproduce or to think of what to suggest.





