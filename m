Date: Tue, 3 Nov 2015 19:45:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Sending a doorbell
Message-ID: <20151103194550.5c70e893@kant>
In-Reply-To: <40DC885909C.00000050magnusla@inbox.com>
References: <40DC885909C.00000050magnusla@inbox.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Magnus La <magnusla@inbox.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 03 Magnus La wrote:
> I have a firewire storage device that I'm talking to using SCSI commands with
> ioctl(fd, SG_IO, ...). This works fine and everything is as I would expect it
> to be. However, for certain commands to stick I also need to send a doorbell.

Can you provide a pointer to literature about the command set and about
this doorbell?

> Google was kind enough to provide me with an answer, I just need to write to
> the 32-bit field that lies 0x10 bytes after the fetch agent address.
> 
> So, what's the fetch agent address?
> That seems to be something that you can get after you've logging in to the
> device,

This refers to the SBP-2/-3 DOORBELL register.  See
https://ieee1394.wiki.kernel.org/index.php/Specifications#The_Serial_Bus_Protocol
for the final spec and for draft specs.  SBP-2 and SBP-3 do not differ in
this regard.  Within the SCSI Architecture, SBP is a so-called transport.

firewire-sbp2 does not submit chained ORBs, only single ORBs, hence it
never has to use the DOORBELL register, only the ORB_POINTER register.

(The sbp2 driver in kernel 2.6.26 and older optionally submitted chained
ORBs and therefore used the DOORBELL register.  This implementation was
however not 100% correct/ complete and was not carried over into the
firewire-sbp2 driver yet.)

Your "need to send a doorbell" surely cannot refer to SBP-2/-3 DOORBELL
transport related register.  The SG_IO commands that you send through sg
-> scsi-core -> firewire-sbp2 is already encapsulated by firewire-sbp2
into the respective IEEE 1394 transactions, including the mentioned use of
ORB_POINTER and the mentioned irrelevancy of the DOORBELL register for the
kinds of ORBs that firewire-sbp2 sends.

I wonder whether your doorbell refers to something application related,
not transport related.

> and the firewire-sbp2 driver would seem like a good start for that
> (or, since the sbp2 driver already logs in when the drive is attached,

Without firewire-sbp2 logging in into the device and sending all the SCSI
commands to the device and talking over the responses of the device, your
SG_IO wouldn't happen in the first place.  :-)

> is there any way to make it send a doorbell on my behalf?).

As noted, as far as the transport over IEEE 1394 is concerned, ORB_POINTER
is involved and DOORBELL could be involved but isn't actually involved, due
to firewire-sbp2 not using all features of the SBP-2/-3 spec.

> But I'm not sure how I would go about using firewire-sbp2 from userspace.

You are already using it from userspace in the intended and only suitable
way:  You are initiating SCSI transactions through sg -> scsi-core ->
firewire-sbp2.

> I've played around with rawlib1394, maybe that can be used to manually
> log in?

You could reimplement sg, scsi-core, and firewire-sbp2 in userspace if you
desperately had to burn a huge amount of spare time.  :-)

> But at that point I kind of got lost and got the impression that I was
> on the wrong track. Or if there is simpler way to go about it if one
> only wants to send a doorbell. 

As noted at the top, I am curious what this doorbell is and why you are
supposed to need it.  In other words, I am wondering whether there is a
mixup of application matters with transport matters.
-- 
Stefan Richter
-=====-===== =-== ---==
http://arcgraph.de/sr/



