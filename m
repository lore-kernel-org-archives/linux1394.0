Subject: Re: PATCH: Add GASP support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030226224343.GA3919@phunnypharm.org>
References: <1046286381.20328.1791.camel@stevek>
	<20030226195449.GX3919@phunnypharm.org>
	<1046290340.20328.1800.camel@stevek>
	<20030226204934.GY3919@phunnypharm.org>
	<20030226212011.GZ3919@phunnypharm.org>
	<1046296231.20328.1826.camel@stevek> 
	<20030226224343.GA3919@phunnypharm.org>
Message-Id: <1046301205.20328.1846.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 15:14:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 14:43, Ben Collins wrote:
> On Wed, Feb 26, 2003 at 01:50:28PM -0800, Steve Kinneberg wrote:
> > On Wed, 2003-02-26 at 13:20, Ben Collins wrote:
> > > > 
> > > > Well, I could still use video1394 with the patch. Problem is that it is
> > > > impossible for nodemgr to successfully probe devices with your patch
> > > > applied (I backed out your patch and things went back to normal). It
> > > > always complains about a quadlet transaction error.
> > > > 
> > > 
> > > I moved the irm duties call to after the node_probe call in knodemgrd.
> > > This seems to have fixed my problem.
> > 
> > When you got the transaction error, which node was the IRM?  If your
> > Linux box was not the IRM, it will check the IRM node with a read
> > request to the broadcast channel on the IRM node.  If that node does not
> > have a broadcast channel, I wonder if that may be the cause of your
> > transaction error.
> 
> There are only two devices. The linux1394 host and the video1394 or sbp2
> device. In either case, my box thinks it is IRM. So the only thing I can
> think of is the notification of the broadcast is causing a problem.

I'll try to get my hands on a 1394 drive and play with that a little.

> 
> > Here's the change to nodemgr.c in patch format:
> 
> Applied.
> 

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




