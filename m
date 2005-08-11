Message-ID: <533df3cf05081112521e9006ad@mail.gmail.com>
From: Michal Porzuczek <mporzuczek@gmail.com>
Subject: Re: Some Questions about Libraw1394 Please Help
In-Reply-To: <42FB8FD6.4000004@s5r6.in-berlin.de>
Mime-Version: 1.0
References: <533df3cf050809064860636df9@mail.gmail.com>
	 <42F9FE75.70409@s5r6.in-berlin.de>
	 <533df3cf05081013492a30a6bd@mail.gmail.com>
	 <42FB8FD6.4000004@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 11 12:54:34 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

> Is this an entirely proprietary protocol? Or is it AV/C or IIDC?

I'm not sure about it being AV/C, how do I check that?, but I'm sure
it's not IIDC because the program I initially wrote was compatible for
all IIDC but it turns out all high speed firewire cameras are not IIDC
compatible so I have to try to communicate with it this way.

> A "response telegram" is probably sent by the camera to the CSR space of
> the PC. The camera sends a write request which contains the "response
> telegram" in its payload to the CSR offset + MasterResponseAddress to
> the PC. The PC's FireWire driver has to wait for any requests to that
> address and pass it through to the responsible software. Libraw1394
> contains the _arm_ functions for that. (ARM =3D Address Range Mapping.)
> These functions are used to map CSR adresses to local memory buffers and
> to attach handlers to ARM buffers.

With the arm commands what do I put for the start and length of the
address? And should I call raw1394_arm_register together with
raw1394_arm_buf?

Furthermore, how exactly do the tags work? I read the libraw1394
documents but I'm still a bit confused by how the tags work.

Finally, if I do raw1394_raw_register do I have to change the
access_rights/notifacation_options/client_transactions depending on
whether I do Writes/Reads/Locks?

Thanks a lot for the help,

Michal



