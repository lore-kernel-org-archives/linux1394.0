Message-ID: <27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
Date: Fri, 24 Oct 2008 14:28:49 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: iso in juju
In-Reply-To: <48FB09B6.2050807@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <1224264622.1465.45.camel@dcm.evryx.com> <48F8EACC.2060803@joow.be>
	<48FB09B6.2050807@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

On Sun, Oct 19, 2008 at 3:19 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> BTW, I was wondering if direct firewire-cdev access, alternatively to
> going through libraw1394, would make sense in libiec61883.  In any case,
> an IEC 61883 layer with minimal dependencies would certainly be
> interesting for migrating FFmpeg (libavformat) from dv1394 to juju.  So
> much to do, so little time...

Even more interesting is a kernel module for IEC 61883 so that DV and
MPEG-2 can be supplied through V4L2., There are already other devices
supplying these formats through V4L2, may as well unify the interface.

-- 
+-DRD-+



