From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [RFC: 2.6 patch] the overdue removal of RAW1394_REQ_ISO_{LISTEN,SEND}
References: <20060406224706.GD7118@stusta.de> <443814AA.1040707@s5r6.in-berlin.de> <20060418094540.GO5346@conscoop.ottawa.on.ca>
In-Reply-To: <20060418094540.GO5346@conscoop.ottawa.on.ca>
MIME-Version: 1.0
Message-Id: <200604181659.28416.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 18 17:02:02 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Adrian Bunk <bunk@stusta.de>, linux-kernel@vger.kernel.org

On Tuesday 18 April 2006 2:45 am, Jody McIntyre wrote:
> On Sat, Apr 08, 2006 at 09:53:14PM +0200, Stefan Richter wrote:
> > We should have added such warnings already to the kernel at the moment
> > when the two ioctls went into feature-removal-schedule.txt.
>
> We originally decided just to put it into libraw1394.  I don't see the
> point of having it in two places, but I suppose it couldn't hurt.. I'll
> take a patch :)

The compile warnings were put into libraw1394 repo a while ago, but there was 
not a release containing them until about a week ago. 
-- 
+-DRD-+



