MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <49D3E8D0.70106@s5r6.in-berlin.de>
References: <49D3CE43.70407@blonos.com> <49D3E8D0.70106@s5r6.in-berlin.de>
Date: Thu, 23 Apr 2009 10:39:10 -0400
Message-ID: <59ad55d30904230739k3fb7c348ledfd9ad8e3cfa499@mail.gmail.com>
Subject: Re: Snoop of all locally-bound OHCI traffic
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Peter McCormick <pete@blonos.com>, linux1394-devel@lists.sourceforge.net

On Wed, Apr 1, 2009 at 6:21 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Peter McCormick wrote:
>> Is it possible with either ieee1394 or the newer Juju stack to receive
>> notification of all incoming Firewire traffic (addressed to the local
>> node, of course)? For example, instead of registering an address range
>> of interest via libraw1394, to instead receive all incoming async
>> traffic. Is this something that is exposed to userspace even?
>
> It won't fully work.
>
> To receive anything below 0x0001,0000,0000 you have to switch off
> physical DMA. =C2=A0That's a module option of ohci1394. =C2=A0firewire-oh=
ci has
> physical DMA already off but firewire-sbp2 would switch on filtered
> physical DMA.
>
> Then you will have to register address ranges for everything --- except
> if you know that only somespecific address ranges will be used. =C2=A0But=
 you
> can't register address ranges which ieee1394 or firewire-core already
> registered (core CSRs and such), so you have to spare those address range=
s.
>
> You still won't receive requests for registers which the OHCI-1394
> hardware autonomously maintains, like Channels_Available.
>
> You won't receive phy packets and self IDs.
>
>> I am aware that the OHCI spec dictates that there is to be no snoop mode
>> like there is on PCILynx hardware, and my purpose is not to attempt to
>> duplicate a tool like nosy-dump, but rather to relay firewire traffic
>> into a VM guest.
>
> An option would be to not load FireWire drivers in the host kernel but
> let the guest OS fully access the OHCI-1394 PCI device. =C2=A0That's
> obviously dangerous though. =C2=A0And there will be difficulties if the g=
uest
> OS wants to use physical DMA.

Or use the fw-ohci / fw-core interface as a paravirt interface between
the guest and the host.

cheers,
Kristian



