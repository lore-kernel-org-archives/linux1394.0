From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Multiple ISO related ?s
Message-ID: <20021115230834.A24582@morpheus>
References: <3DD55953.3080903@keyww.com> <1037396615.5035.56.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1037396615.5035.56.camel@kino.dennedy.org>; from dan@dennedy.org on Fri, Nov 15, 2002 at 04:43:34PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 20:09:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394 <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> > 6) This whole process has been incredibly unstable. I have frequently 
> > found that the kernel would not shut down properly or header files in 
> > buffer had toasted contents, as if DMA controllers had gone amuck. Is 

It helps to use a journaling filesystem. I use ext3 with the
"data=journal" mount option for extra safety. I have not seen any file
corruption in recent memory.

Or, you can mount your critical files over NFS, and not have to worry
about a dead kernel thrashing everything...

> > I've also noted that quite often, pulling cables, plugging them back in, 
> > can hang the system high-n-dry.

Yes, the whole bus reset issue... ohci1394 used to live-lock for me in
the bus reset interrupt handler. A patch fixed that a while ago. But,
we still see occasional problems with OHCI hardware implementations
that don't work exactly as ohci1394 expects.

> > 7) libraw in general. I'm coming at this last point from a very naive 
> > novice point of view, so please don't anyone get offended. I've read the 
> > why and all, but I guess I'm just not convinced yet. Who really uses 
> > libraw in general? It seems like that anything meaningful that gets 

libraw is and should be the officially-sanctioned way to use IEEE-1394
in Linux, period.

video1394, dv1394, and amdtp are historical vestiges and will
eventually be replaced with code running on top of libraw1394.

eth1394 and sbp2 are special exceptions; they need to be kernel
drivers since they function as a network device and SCSI controller,
respectively...

> Perhaps, we need to port the dv1394 driver to rawiso since it is
> getting actual usage. I am not sure about the state of video1394,
> but it is the most heavily used of the modules you mention.

Yes, I'd like to see dv1394 eventually re-written on top of the rawiso
API. That will simplify it a LOT.

rawiso cannot yet replace all uses of video1394, since it doesn't
implement single-buffer reception. I'll get to this eventually...

Even post-rawiso the old drivers (dv1394, video1394, etc) need to be
kept around a while for backwards compatibility. I know this is ugly
from a developer's standpoint, but users tend to get VERY angry when
stable interfaces suddenly break or disappear. (that is my #1 problem
with free software these days - I don't want to make it worse :)...

Regards,
Dan



