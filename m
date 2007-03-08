Message-ID: <59ad55d30703081238g1b619f1ds3a79344fae307bc7@mail.gmail.com>
Date: Thu, 8 Mar 2007 15:38:57 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: raw1394 on juju
In-Reply-To: <45EF47C8.3070006@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
	<45EF47C8.3070006@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 3/7/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
> > The address range mapping hasn't been tested, so that probably doesn't
> > work, and the rawiso API is still work in progress.
>
> The "Endpoint" SBP-2 target could be used to test address range mapping.
> But needless to say, Endpoint also needs the ROM manipulation functionality.

Ah, that's a good test case.  Maybe I can add a raw1394 function to
add a unit directory and hook that up in me emulation layer.

> [...]
> > There's a couple of things I don't intend to support:
> >
> >  - the set config rom function; this is crazy, we can't let user
> >    space stomp all over the config rom.  What I want to do instead is
> >    to let user space provide a descriptor block that the stack adds to
> >    the config rom.  That is, just expose fw_core_add_descriptor.
>
> This API is certainly less than satisfying. Although it works if the
> userspace client plays fair and is correct.

I was thinking about parsing the config rom before and after
modification, and then detecting what kind of change the application
made.  If the application is well behaved and the change can be
implemented by adding a directory or leaf, I could hook that into the
yet-to-be-written add-descriptor ioctl.  But it's probably too much
work to be worth the while.

...
> > I don't think we need 3 once we have 4, and I'm hoping that I wont
> > have to implement it for now (see below).
>
> What if people want to work with devices which do not have a config ROM
> in General ROM format?

You're referring to the minimal config rom format in 8.3.2.5.2 in
1394-1995?  Right now I just ignore devices with that format, but
since the device management isn't EUI64 based, I can still provide a
device file for such devices.  The topology code will track the
devices across bus resets without needing to re-read the EUI64.

...

> > There is indeed, more so than what the old stack provides.  When
> > access to each device is split out to individual device files, we can
> > control access on a per-device basis.  udev or hal can assign
> > permissions to devices according to the policy distributors decide to
> > implement.  Access to storage devices can be locked down completely,
> > while cameras automatically are chown'ed to the session user.  The way
> > this works with the libraw1394 emulation is that storage devices just
> > appear as dead nodes and IO to them fails with no ack.
>
> Is this to be done based on the modalias?

I guess you could do that, or you could parse the config rom exported
in sysfs.  As I mentioned in my other email, it might make sense to
write a small tool to inspect the config rom.

> >>  - Isn't it strange to talk to some_node (by node ID) through
> >>    the device file of the local_node?
> >
> > Yes, and I don't think we need to provide that.  If we don't need to
> > access the IRM and the BM, as discussed above, what are the cases
> > where you need to access an arbitrary node ID?
>
> As mentioned, access to custom devices without General ROM is a use
> case. All other kinds of low-level hacktivism is something programmers
> expect to be able to do on Linux too.

Well, I think the linux1394 project has traditionally been more
developer oriented, more of a developer platform for prototyping
firewire devices or what not (I know I've used it as such) than an end
user system.  The new stack is more towards the end user/just works
end of the scale.  It's not an open ended firewire development
playground, it's a Linux subsystem that manages the firewire resource
and integrates with the rest of the system.

> [If I understood you correctly, two other cases should work with your
> libraw1394 add-on out of the box:
>   - When a userspace SBP-2 target like Endpoint gets a login request
> from an initiator, it knows only the initiator's node ID at first and
> has to talk to that. I'm sure there are a lot of other protocols which
> work similar.

You raise a really good point here - applications that provide a
service on the bus, such as an SBP-2 endpoint application or an AV/C
device doesn't have a good way of initiating transactions to the
controlling device.  And both SBP-2 and AV/C (FCP responses) needs to
do that.  You could scan /dev to look for the device file that matches
the node ID, but it's not something I'd recommend for regular
application development.  I don't have a good answer here, I'll have
to think about it...  An SBP-2 end-point driver is probably better
done in-kernel anyway, but that's not really an answer.

>   - All application programs which do isochronous resource allocation
> without assistance of whatever future API + kernel helper might get
> implemented want to talk to the IRM's node ID.

There are two cases here - either you're a raw1394 application that
has userspace isochronous resource management code or you're a native
juju application that uses the in-kernel (not-yet-written) management
code.  In the first case, the raw1394 emulation lets you talk to the
IRM, in the second case, you don't need to.

> However, both things work because SBP-2 initiators and IRMs have a
> General ROM and your libraw1394 add-on maps from node IDs to device
> files. Right?]

Yes, that's how raw1394 applications can access the IRM and other
nodes through the libraw1394 API emulation.

> > Because of the security implications, I'd really rather not provide
> > this feature and just keep the current simple model, where all access
> > to a device goes through the corresponding device file and is
> > controlled by the access permissions and owner ship of that file.
>
> Sure enough.
>
> As far as I can see, the only problem of this approach is with devices
> without General ROM.

Great, I'm glad to hear that.  And as outlined above, it shouldn't be
too hard to make these devices, work, except, I don't actually have
any to test with (OHCI doesn't let you do this)... hmm, maybe I could
hack up something for my pcilynx card.

> [...]
> > +int
> > +raw1394_arm_unregister(raw1394handle_t handle, nodeaddr_t start)
> > +{
> > +     /* FIXME: Implement deallocate. */
> > +
> > +     return 0;
> > +}
>
> I suggest
>
>         errno = ENOSYS;
>         return -1;
>
> unless you expect to get it implemented before wider distribution.

In this case I should have that ready in the next couple of days.  The
functionality is already in the kernel I just need to add an ioctl.

> [...]
> > +int raw1394_phy_packet_write (raw1394handle_t handle, quadlet_t data)
> > +{
> > +}
>
> Ditto, and in the few other places.
>
> I wish I had time now to start testing all this...

Hehe, me too :) I'd love to get more feedback on this, but your
comments so far has been really helpful.

thanks,
Kristian



