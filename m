Mime-Version: 1.0
Date: Thu, 5 Nov 2015 06:48:01 -0800
Message-ID: <5AD0CB1CD3D.000007BDmagnusla@inbox.com>
From: Magnus La <magnusla@inbox.com>
Subject: Re: Sending a doorbell
In-Reply-To: <20151103194550.5c70e893@kant>
References: <40dc885909c.00000050magnusla@inbox.com>
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


Thank you very much for the informative response. It confirmed some of my s=
uspicions and filled in several blanks.=20

Unfortunately, my understanding is that it actually is a SBP2-doorbell that=
 is meant. The following paragraph really is all the information I have reg=
arding the doorbell and it is also the only thing that really is 1394-speci=
fic regarding the commands itself:

"Time Setting Using IEEE 1394b:
The host device puts a .TIME command with time parameter to be set in its S=
END buffer and sends it at least 100 ms prior to the correct time to the re=
al-time clock device. The delay is necessary to allow the processor device =
to be prepared for the exact time setting and to hold off enough in the hos=
t to force a doorbell with the next SCSI command. Without enough delay the =
host will not be able to chain the next SCSI command together with the prev=
ious command. If the operating system demands it a delay greater than 100 m=
s can be used."

(supposedly the "real-time clock device" mentioned seems to have it's own L=
UN (1, but it doesn't show up in lsscsi or /proc/scsi/scsi))

I've seen applications on windows that does set the time, and given their b=
ehavior they don't actually seem to handle the .TIME command any differentl=
y than anything else. Instead of explicitly trigger a doorbell it would see=
m they rely on windows sending the doorbell when issuing a new command (if =
so it would seem that windows has gone the doorbell-route with their driver=
).

That is of course me guessing but it would make some sense and might explai=
n what I've seen so far.

So currently I'd imagine this leaves me with libraw1394 and manually loggin=
g in and sending the doorbell. Doing the absolute bare minimum required to =
achieve only that shouldn't be too bad should it? (And hoping that logging =
in won't affect my other operations or the firewire-sbp2 login (not sure ho=
w that would work, but if it really has it's own LUN I guess I should be fi=
ne)).

Regards,

Magnus

> -----Original Message-----
> From: stefanr@s5r6.in-berlin.de
> Sent: Tue, 3 Nov 2015 19:45:50 +0100
> To: magnusla@inbox.com
> Subject: Re: Sending a doorbell
>=20
> On Nov 03 Magnus La wrote:
>> I have a firewire storage device that I'm talking to using SCSI commands
>> with
>> ioctl(fd, SG_IO, ...). This works fine and everything is as I would
>> expect it
>> to be. However, for certain commands to stick I also need to send a
>> doorbell.
>=20
> Can you provide a pointer to literature about the command set and about
> this doorbell?
>=20
>> Google was kind enough to provide me with an answer, I just need to
>> write to
>> the 32-bit field that lies 0x10 bytes after the fetch agent address.
>>=20
>> So, what's the fetch agent address?
>> That seems to be something that you can get after you've logging in to
>> the
>> device,
>=20
> This refers to the SBP-2/-3 DOORBELL register.  See
> https://ieee1394.wiki.kernel.org/index.php/Specifications#The_Serial_Bus_=
Protocol
> for the final spec and for draft specs.  SBP-2 and SBP-3 do not differ in
> this regard.  Within the SCSI Architecture, SBP is a so-called transport.
>=20
> firewire-sbp2 does not submit chained ORBs, only single ORBs, hence it
> never has to use the DOORBELL register, only the ORB_POINTER register.
>=20
> (The sbp2 driver in kernel 2.6.26 and older optionally submitted chained
> ORBs and therefore used the DOORBELL register.  This implementation was
> however not 100% correct/ complete and was not carried over into the
> firewire-sbp2 driver yet.)
>=20
> Your "need to send a doorbell" surely cannot refer to SBP-2/-3 DOORBELL
> transport related register.  The SG_IO commands that you send through sg
> -> scsi-core -> firewire-sbp2 is already encapsulated by firewire-sbp2
> into the respective IEEE 1394 transactions, including the mentioned use
> of
> ORB_POINTER and the mentioned irrelevancy of the DOORBELL register for
> the
> kinds of ORBs that firewire-sbp2 sends.
>=20
> I wonder whether your doorbell refers to something application related,
> not transport related.
>=20
>> and the firewire-sbp2 driver would seem like a good start for that
>> (or, since the sbp2 driver already logs in when the drive is attached,
>=20
> Without firewire-sbp2 logging in into the device and sending all the SCSI
> commands to the device and talking over the responses of the device, your
> SG_IO wouldn't happen in the first place.  :-)
>=20
>> is there any way to make it send a doorbell on my behalf?).
>=20
> As noted, as far as the transport over IEEE 1394 is concerned,
> ORB_POINTER
> is involved and DOORBELL could be involved but isn't actually involved,
> due
> to firewire-sbp2 not using all features of the SBP-2/-3 spec.
>=20
>> But I'm not sure how I would go about using firewire-sbp2 from
>> userspace.
>=20
> You are already using it from userspace in the intended and only suitable
> way:  You are initiating SCSI transactions through sg -> scsi-core ->
> firewire-sbp2.
>=20
>> I've played around with rawlib1394, maybe that can be used to manually
>> log in?
>=20
> You could reimplement sg, scsi-core, and firewire-sbp2 in userspace if
> you
> desperately had to burn a huge amount of spare time.  :-)
>=20
>> But at that point I kind of got lost and got the impression that I was
>> on the wrong track. Or if there is simpler way to go about it if one
>> only wants to send a doorbell.
>=20
> As noted at the top, I am curious what this doorbell is and why you are
> supposed to need it.  In other words, I am wondering whether there is a
> mixup of application matters with transport matters.
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D =3D-=3D=3D ---=3D=3D
> http://arcgraph.de/sr/

____________________________________________________________
Can't remember your password? Do you need a strong and secure password?
Use Password manager! It stores your passwords & protects your account.
Check it out at http://mysecurelogon.com/password-manager





