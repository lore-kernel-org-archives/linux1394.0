Message-ID: <45B53CA7.2060402@s5r6.in-berlin.de>
Date: Mon, 22 Jan 2007 23:37:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/7] firewire: consistent usage of node_id
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>	
	<tkrat.a2f81a4065d7bfa0@s5r6.in-berlin.de>
	<59ad55d30701221314m69531cabuf34e201fef66279@mail.gmail.com>
In-Reply-To: <59ad55d30701221314m69531cabuf34e201fef66279@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> On 1/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> --- linux.orig/drivers/firewire/fw-card.c       2007-01-21 20:08:11.0000=
00000 +0100
>> +++ linux/drivers/firewire/fw-card.c    2007-01-21 20:08:26.000000000 +0=
100
>> @@ -232,7 +232,7 @@ fw_card_irm_work(struct work_struct *wor
>>
>>         spin_unlock_irqrestore(&card->lock, flags);
>>
>> -       if (new_irm_id > 0) {
>> +       if (new_irm_id > (0 | LOCAL_BUS)) {
>>                 fw_notify("Trying to become root (card %d)\n", card->ind=
ex);
>>                 fw_send_force_root(card, new_irm_id, generation);
>>                 fw_core_initiate_bus_reset(card, 1);
>=20
> This one looks kinda funky.  I initialize new_irm_id to -1, and if it
> doesn't change, it means that we don't need to issue a bus reset. Thus
> the >0 check.

I think your previous code thoroughly confused me. Right now it's too
late at the day for me to revert my patch and take another attempt to
make sense of it. :-) (Of all of fw_card_irm_work and its input.) Did
you rather mean

	if (new_irm_id !=3D -1)
		enforce_new_root_node;

?

> However, just today I changed this to check if it is
> different from the current root node ID instead of the -1 trick.  That
> fixed a problem with the new bus management code where we could issue
> a reset to set the gap count but then forget to also set the root
> hold-off bit.  So when I merge the bus management work the >0 will go
> away.

IOW that hunk can just be dropped?

>> --- linux.orig/drivers/firewire/fw-ohci.c       2007-01-21
>> 20:08:23.000000000 +0100
>> +++ linux/drivers/firewire/fw-ohci.c    2007-01-21 20:08:27.000000000
>> +0100
>> @@ -832,9 +832,10 @@ ohci_enable_phys_dma(struct fw_card *car
>>         struct fw_ohci *ohci =3D fw_ohci(card);
>>         unsigned long flags;
>>         int retval =3D 0;
>> +       int id;
>=20
> I'd call this one phy_id, just to make it clear that that's what it is.

True, except if it becomes 63. Maybe I should have called it just i.
Decisions, decisions... :-)

...
>> @@ -843,12 +844,12 @@ ohci_enable_phys_dma(struct fw_card *car
>>                 goto out;
>>         }
>>
>> -       if (node_id < 32) {
>> -               reg_write(ohci, OHCI1394_PhyReqFilterLoSet, 1 << node_id=
);
>> -       } else {
>> -               reg_write(ohci, OHCI1394_PhyReqFilterHiSet,
>> -                         1 << (node_id - 32));
>> -       }
>> +       id =3D (node_id & 0xffc0) =3D=3D LOCAL_BUS ? node_id & 0x3f : 63;
>=20
> Falling back to phy_id 63 sets the phy request filter to accept all
> requests from all non-local buses, was that your intention?

Seems I forgot to add a comment there.

Yes; with that code, passing a non-local node ID to
ohci_enable_phys_dma() means enabling physical DMA for this ID and, due
to the respective limitation in OHCI 1.1, unfortunately also for all
other non-local nodes.

> I think
> falling back to just not enabling anything in this case (ie. 'goto
> out;') is a more conservative choice,

Sure, On the other hand ohci_enable_phys_dma() could implement the safer
choice and just fail attempts to enable physical DMA for non-local
nodes, because it cannot be done selectively. Which of the two ways to
handle it do you like more? It's theoretical for now since...

> but I don't think this case will ever be hit (are there *any* bridge
> devices out there?).

...I haven't heard of any yet.

If you'd rather like ohci_enable_phys_dma() to accept only nodes on the
local bus, a clearer way to do it would be to put a

	if ((node_id & 0xffc0) !=3D LOCAL_BUS)
		return -EACCESS;

or the like right at the top of the function. I wouldn't silently assume
nodes on the local bus; this code is to some degree security sensitive.
And even though we don't know of 1394.1 hardware and we don't discover
nodes on remote buses, I'd rather handle node_id properly and fully
compliant to 1394(a,b,.1) wherever it pops up in the code. It's easy and
prevents headache.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D-=3D=3D-
http://arcgraph.de/sr/



