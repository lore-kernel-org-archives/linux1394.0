From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: Add GASP support
Message-ID: <20030226224343.GA3919@phunnypharm.org>
References: <1046286381.20328.1791.camel@stevek> <20030226195449.GX3919@phunnypharm.org> <1046290340.20328.1800.camel@stevek> <20030226204934.GY3919@phunnypharm.org> <20030226212011.GZ3919@phunnypharm.org> <1046296231.20328.1826.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1046296231.20328.1826.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 14:46:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, Feb 26, 2003 at 01:50:28PM -0800, Steve Kinneberg wrote:
> On Wed, 2003-02-26 at 13:20, Ben Collins wrote:
> > > 
> > > Well, I could still use video1394 with the patch. Problem is that it is
> > > impossible for nodemgr to successfully probe devices with your patch
> > > applied (I backed out your patch and things went back to normal). It
> > > always complains about a quadlet transaction error.
> > > 
> > 
> > I moved the irm duties call to after the node_probe call in knodemgrd.
> > This seems to have fixed my problem.
> 
> When you got the transaction error, which node was the IRM?  If your
> Linux box was not the IRM, it will check the IRM node with a read
> request to the broadcast channel on the IRM node.  If that node does not
> have a broadcast channel, I wonder if that may be the cause of your
> transaction error.

There are only two devices. The linux1394 host and the video1394 or sbp2
device. In either case, my box thinks it is IRM. So the only thing I can
think of is the notification of the broadcast is causing a problem.

> I don't think that moving irm_duties to after the probe will cause any
> problems.  It only delays when all the other nodes are notified of the
> broadcast channel being valid.
> 
> Actually, I just looked a little closer to the nodemgr changes and I
> have a bug in check_root_capability.  When it does the reset because the
> current IRM node is less capable than we are, it should pass
> LONG_RESET_FORCE_ROOT instead of "1".  This may also be part of the
> problem as the remote IRM may not have the broadcast channel my change
> checks for and keeps issuing a bus reset without forcing itself to
> become the root node and the remote IRM node keep coming up as the root
> node.

Doubt that's my problem. It never reports that it is trying to get IRM.

> Here's the change to nodemgr.c in patch format:

Applied.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



