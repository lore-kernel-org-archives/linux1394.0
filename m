From: Bill Fink <billfink@mindspring.com>
Subject: Re: Prepare for the worst...API breakage coming
Message-Id: <20030208215604.1394d41c.billfink@mindspring.com>
In-Reply-To: <20030208212357.A28478@morpheus>
References: <20030208074152.GC704@phunnypharm.org>
	<1044723976.769.25.camel@kino.dennedy.org>
	<20030208193638.A26189@morpheus>
	<20030208210406.6d565957.billfink@mindspring.com>
	<20030208212357.A28478@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 18:57:01 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: dan@dennedy.org, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

Hi Dan,

On Sat, 8 Feb 2003, Dan Maas wrote:

> > Let me second that.  The xine developers just added rawdv support,
> > and I added some code to support live streams, which you can use by:
> > 
> > 	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv
> > 
> > It would be really bad if this were to break because of upgrading
> > to a new kernel, although I admit I don't know much about the internals
> > of dv1394, so I don't know if the API changes being made would actually
> > have any effect on the xine application.
> 
> The upcoming ioctl() changes will not affect programs like this that
> only use the basic read()/write() interface.

That's good news.

> Eventually xine should switch to the new generic isochronous API,
> which will reduce the latency and CPU usage and lessen the chance of
> dropping frames.

Hmmm.  I can see the advantages of that.  However, right now xine
just uses a generic file input plugin for this.  This would mean
xine (and any other multimedia players) would need to add a special
input plugin for handling live rawdv streams, which adds some
complexity.  Currently the same file input plugin can handle both
recorded rawdv streams (captured via dvgrab for example) and live
rawdv streams via the /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv
mechanism.

> If you can point me to the relevant xine developer, I will communicate
> with him/her about implementing this.

IIRC Miguel Freitas was the xine developer who implemented the rawdv
support, which I believe was based on code from the ffmpeg project.

						-Bill

P.S.  I'm sending you Miguel's e-mail address via private e-mail.



