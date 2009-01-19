From: Jarod Wilson <jarod@redhat.com>
Subject: Re: Isochronous Transmission Hangs
Date: Mon, 19 Jan 2009 09:51:57 -0500
References: <49707E5F.40302@ru.ac.za> <49709A51.7070709@s5r6.in-berlin.de>
	<4972FE99.6000105@ru.ac.za>
In-Reply-To: <4972FE99.6000105@ru.ac.za>
MIME-Version: 1.0
Message-Id: <200901190951.58148.jarod@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-user@lists.sourceforge.net

On Sunday 18 January 2009 05:04:09 Philip Foulkes wrote:
> Stefan Richter wrote:
> > Philip Foulkes wrote:
> >   
> > [...]
> >> Another thing I noticed is that if I allocate bandwidth and a channel 
> >> via (raw1394_bandwidth_modify and raw1394_channel_modify respectively) 
> >> before I attempt to transmit I am unable to transmit isochronous packets 
> >> - ie I dont not have to wait for the bus reset(s) to occur - 
> >> raw1394_loop_iterate immediately fails.
> >>     
> >
> > Is this still present with libraw1394-2.0.1?
> >
> > Would it work to use separate raw1394 handles for async and iso I/O?
> >   
> 
> Yes, I'm using the latest libraw1394.
> 
> I think that way forward would be to use the new FireWire stack -- 
> Initially I can live without the IP over 1394. But, something I want to 
> get into is an implementation of IP over 1394. Has *any* work been done 
> on IP over 1394 for the new stack yet?

Yes. Jay Fenlason over here at Red Hat has been working on it quite a bit
of late. Stay tuned... :)

-- 
Jarod Wilson
jarod@redhat.com



