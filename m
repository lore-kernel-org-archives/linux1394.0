From: Manish Singh <manish.singh@oracle.com>
Subject: Re: [PATCH] sbp2 re-plug support
Message-ID: <20030415013836.GA28625@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <20030318093228.GA29593@control2.indigita.com> <20030320224229.GA28615@ca-server1.us.oracle.com> <20030321221134.GA12000@control2.indigita.com> <20030410145451.GD421@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030410145451.GD421@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 14 18:39:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Jim Radford <radford@indigita.com>, linux1394-devel@lists.sourceforge.net

On Thu, Apr 10, 2003 at 10:54:51AM -0400, Ben Collins wrote:
> On Fri, Mar 21, 2003 at 02:11:34PM -0800, Jim Radford wrote:
> > On Thu, Mar 20, 2003 at 02:42:29PM -0800, Manish Singh wrote:
> > > On Tue, Mar 18, 2003 at 01:32:35AM -0800, Jim Radford wrote:
> > > >   o Currently any scsi command received during disconnect get
> > > >     I/O errors, where I'm guessing we should return DID_BUS_BUSY
> > > >     so that they just keep getting retried until we are re-plugged or 
> > > >     timeout. I'm not sure how to do this.  Suggestions?
> > 
> > > IIRC, that's not good enough, since the SCSI layer will give up after a
> > > small number of retries even with DID_BUS_BUSY. You'd want to use
> > > scsi_block/unblock_requests for the duration of the busy time (as I've
> > > done in a previous patch posted to this list).
> > 
> > Hi Manish,
> > 
> > Thanks, scsi_block/unblock_requests is almost what I'm looking for,
> > but as far as I can see it disables on a per host, not per device,
> > basis, and I'd like per device.
> > 
> > There is a device_blocked field in the Scsi_Device structure but it
> > seems to be controlled by the scsi mid layer.  We might need a
> > device_self_blocked field in Scsi_Device that we can control analogous
> > to situation with the host_self_blocked and host_blocked fields in
> > Scsi_Host.
> > 
> > BTW, in looking at your patch it seems that you unblock the host after
> > the first device gets sbp2_update'ed, not after the last device on the
> > host gets updated, so with lots of devices there should still be the
> > same hole.  Of course currently we don't get notified when the last
> > device on a host gets updated. :-) One thing to try here would be to
> > disable per device (like above) on a reset and enable per device on
> > the update.
> 
> Have you checked 2.5.x scsi layer? I know that a lot has been done to
> provide better per-device mechanisms aswell as hotplug in 2.5.x (sbp2
> makes good use of it there), so it may have the mechanisms you need.

Good idea, I'll dig in and see if there is a solution.

-Manish



