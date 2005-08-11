From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: Some Questions about Libraw1394 Please Help
References: <533df3cf050809064860636df9@mail.gmail.com> <42FB8FD6.4000004@s5r6.in-berlin.de> <533df3cf05081112521e9006ad@mail.gmail.com>
In-Reply-To: <533df3cf05081112521e9006ad@mail.gmail.com>
MIME-Version: 1.0
Message-Id: <200508112248.57281.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 11 13:44:53 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Michal,

Am Donnerstag, 11. August 2005 21:52 schrieb Michal Porzuczek:
> > Is this an entirely proprietary protocol? Or is it AV/C or IIDC?
>
> I'm not sure about it being AV/C, how do I check that?, but I'm sure
> it's not IIDC because the program I initially wrote was compatible for
> all IIDC but it turns out all high speed firewire cameras are not IIDC
> compatible so I have to try to communicate with it this way.

This is an antigoly ;) IIDC is defined as an high speed protocol.

> > A "response telegram" is probably sent by the camera to the CSR space of
> > the PC. The camera sends a write request which contains the "response
> > telegram" in its payload to the CSR offset + MasterResponseAddress to
> > the PC. The PC's FireWire driver has to wait for any requests to that
> > address and pass it through to the responsible software. Libraw1394
> > contains the _arm_ functions for that. (ARM = Address Range Mapping.)
> > These functions are used to map CSR adresses to local memory buffers and
> > to attach handlers to ARM buffers.
>
> With the arm commands what do I put for the start and length of the
> address? And should I call raw1394_arm_register together with
> raw1394_arm_buf?

start and length have to come from the protocol description. 
This is the place in the IEEE1394 address space. If you need to trace 
all async packages use the arm_callback ... if not you can retrieve a filled
address space by calling raw1394_arm_get_buf. This call copies data from
the kernel buffer to your user supplied buffer.

> Finally, if I do raw1394_raw_register do I have to change the
> access_rights/notifacation_options/client_transactions depending on
> whether I do Writes/Reads/Locks?
If your devices sends aysnc packages the notification option on PC side got to 
be WRITE, so libraw1394 can call your supplied callback everytime a device 
writes into the specified address space. The same is true for READ and LOCK.

best regards
Matthias



