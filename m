Date: Tue, 11 May 2010 15:04:00 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: An API deficiency
Message-ID: <20100511190400.GA17282@redhat.com>
References: <20100511161302.GB11700@redhat.com>
	<4BE99E10.9090203@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4BE99E10.9090203@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, May 11, 2010 at 08:12:32PM +0200, Stefan Richter wrote:
> Jay Fenlason wrote:
> > I'm writing a program for the new stack that implements the FCP
> > protocol, and I've discovered a minor problem.  I open the local node
> > to modify the config rom, allocate handlers for the FCP request
> > region and my other register spaces, etc.
> > 
> > When an FCP request comes in from a remote computer, I can send the
> > rcode using the FW_CDEV_IOC_SEND_RESPONSE ioctl, but sending the FCP
> > response becomes a bit trickier, because I have no way of knowing
> > which remote computer sent the request.
> 
> Right, that's bad.  struct fw_cdev_event_request is utterly inadequate
> for applications that implement FCP responders.

And we can't even muck with the structure definition much because of
the data[] array on the end of it.  Otherwise we could take the lazy
way out and throw a a node_id field into it.

> (BTW, SBP-2 target drivers appear not to be affected by that problem:
> Management ORBs contain the sender node ID in the status FIFO address.
> Well, OK, a thorough SBP-2 target would compare the requester node ID
> with that in the ORB to be sure, but a juju userspace driver can't, for
> now.)

> > At the moment, I work around
> > this by having the user give the name of the /dev/fw* entry
> > corresponding to the remote machine, but that's an ugly stopgap.
> > 
> > What I'd like to propose is a new ioctl, something like
> > FW_CDEV_IOC_OPEN_CALLER, to which you pass a handle from an incoming
> > fw_cdev_event_request (so you must call it before you do
> > FW_CDEV_IOC_SEND_RESPONSE), and which returns a new file descriptor,
> > corresponding to the remote machine, on which one can do the usual
> > ioctls including GET_INFO and SEND_REQUEST.
> > 
> > Security is an obvious issue, since this may allow an app to
> > communicate with devices whose device nodes are not openable by the
> > app, but that device talked to the app first. . .
> > 
> > Anyway, does anyone have any better suggestions?
> 
> You can be sure that an ioctl() that implements open() is not going to
> be allowed to go into the kernel.

Would it really be any worse than SENDFD?

> The first part of your suggestion is OK --- we need an ioctl that acts
> on the fw_cdev_event_request.handle in order to establish the identity
> of the requester, or otherwise become able to work with the requester.
> 
> This new ioctl may something to be done before FW_CDEV_IOC_SEND_RESPONSE
> as you suggest --- or /instead/ of FW_CDEV_IOC_SEND_RESPONSE if that
> makes anything simpler.  But perhaps it's all the same.
> 
> There is a 3rd possibility:
>   - Bump API version yet another time, now to 4.
>   - If the client fills in 4 into fw_cdev_get_info.version,
>     the core does not generate fw_cdev_event_request anymore
>     but a new event type.

Ick.  We could do that.  But I don't like it.

> Now what should the new ioctl or the new event do for the client:
> 
> If we look at it from the POV that the API between core and a kernel
> driver and the API between core and userspace driver should be as
> similar as possible --- because the only irremovable difference between
> kernel driver and userspace driver is that the latter runs in a
> different address space --- then the first thought would be that this
> new ioctl or event passes through an {node ID, generation} tuple.  Alas,
> while a kernel driver can go on and use that tuple directly in his
> fw_send_request() call, a userspace driver can't because we have an API
> difference there, the one-file-descriptor-per-node relationship.
> 
> Still, from the POV of API minimalism (and the POV of a kernel guy) I
> would like it best if the core merely tells the client about {node ID,
> generation}.  The client then needs to look through all the juju FDs
> that it has open at that time for an FD that has a matching {card, node
> ID, generation} tuple.  This means that the client needs to hold open as
> many juju FDs as possible all the time.  But that's only natural, given
> the nature of an FCP responder application.

I'd prefer that my userspace app never have to know about the node_ids
of the remote machines.  Node ids are a hardware layer detail that my
application really shouldn't have to care about at all.

As a user, I'm still annoyed about having to open the device multiple
times in order to stream data in both directions, and having to close
and reopen the device in order to change what ISO channel I stream on.
To me arbitrary restrictions like that are a sign of user-hostile
design.  But we've had that argument before.

> Code which watches for juju character device files come and go can be
> heisted from libraw1394.  Alas that code is still buggy in the "watch
> them go" department.  About time to fix it...

I suppose we could also add a FW_CDEV_IOC_SEND_REPLY ioctl, which is
like SEND_REQUEST, but goes to the node_id of the last incoming
request we got.  But this would have to work after our SEND_RESPONSE,
because it's bad manners to start a new transaction without finishing
the original one first.

So the most user-hostile way to do it would be to add a
GET_REMOTE_INFO ioctl that simply returns the node_id of the
device that issued the corresponding fw_cdev_event_request.  It's
simple to implement and throws all the hard work to userspace.  You'd
like that. :-)

			-- JF



