From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>
	<47852FF0.1070609@s5r6.in-berlin.de>
In-Reply-To: <47852FF0.1070609@s5r6.in-berlin.de>
Subject: RE: How to implement ieee1394_bus_type
Date: Thu, 31 Jan 2008 00:35:12 +0100
Message-ID: <004201c86398$c3265ff0$49731fd0$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


> Can one of the small example programs which are provided in the
> libiec61883 source tarball do something with the device, by any chance?

I'll have a look at this (January was quite busy, luckily more time for this
project from the second half of February).
I did contacted the guy that wrote the code some years ago (for kernel 2.6.6
or something like that) and he went for the kernel-space solution because of
performance issues (dvb-card, so we need real-time processing) and because
maintaining the process in user-space (launch, stop, restart...) is (was?)
problematic ...


> ...
>> ieee1394: Speed probe of node 0-00:1023 yields S200
>
> Is S200 correct?

I'm afraid not, gscanbus is telling me S400.


> Directory 001287003400b92 belongs to the node, and the other 001287*
> directory should be 001287003400b92-0 which would be the first (and
> only) unit directory discovered in the node's root directory.  BTW,
> there are also symlinks in /sys/class/ieee1394/ which point to unit
> directory devices (and in /sys/class/ieee11394_node/ which point to node
> devices).

Ok, you kinda lost me here.
Yes, there are the 2 directories (001287003400b92 and 001287003400b92-0),
but what's the difference between the node and unit directory? (pardon me if
this is a stupid question)


> If the unit directory which was apparently found describes the DVB
> functionality of the node, then the instance of struct device which
> nodemgr created for this unit directory should be the one to which your
> driver will be bound (subject to proper device--driver matching).  Are
> there any useful IDs in the unit directory which can be used for driver
> matching?

There is the model_id (0x000034), but it's the same as in the id_table. For
the moment, it looks like:

static struct ieee1394_device_id my_id_table[] = {
	{
		.match_flags = IEEE1394_MATCH_VENDOR_ID |
IEEE_MATCH_MODEL_ID,
		.vendor_id = 0x001287,
		.model_id = 0x000034,
	}
};




