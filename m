From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>	<47852FF0.1070609@s5r6.in-berlin.de>	<002201c86f26$b4e6e3d0$1eb4ab70$@com>	<47B57A6A.8020902@s5r6.in-berlin.de>
	<000f01c8720f$18430360$48c90a20$@com>
	<47B968D3.7090002@s5r6.in-berlin.de>
In-Reply-To: <47B968D3.7090002@s5r6.in-berlin.de>
Subject: RE: Device not recognized
Date: Mon, 18 Feb 2008 16:03:56 +0100
Message-ID: <003d01c8723f$7bff63a0$73fe2ae0$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net



> 
> The book FireWire System Architecture by Don Anderson (which I
> recommended to all FireWire programmers simply because the specs are
> too
> many to read them all and are not structured in a way to quickly learn
> the fundamentals) only covers the generic aspects of the configuration
> ROM with its root directory and unit directories, AFAIR.
> 

I'll see if I can get this book somewhere, thanks for the explanation.

> 
> This means that your driver can only match against the model_id and/or
> specifier_id of the unit directory.  Unless you extend nodemgr's bus
> match function to also look at some identifiers of the node_entry.
> 

So the following id_table should work, right?

device_id_table[] = {
	{
		.match_flags	= IEEE1394_MATCH_MODEL_ID |
IEEE1394_MATCH_SPECIFIER_ID,
		.model_id		= 0x000034,
		.specifier_id	= 0x00a02d
	},
	{}
}

(model_id and specifier_id are the ones I found in the unit directory)

But it doesn't, or I'm perhaps expecting the wrong actions?
First, we register the highlevel functions (add_host, remove_host, ...).
These functions are ok (I think, add_host is called at least once (when the
module is loaded), haven't checked the rest yet). Then, the driver is
registered. I'm guessing that once this is done, device_probe is called when
the correct device is detected (according to the id_table), but perhaps this
is a wrong assumption? In the probe-function, the necessary things are done
to register my device as a dvb-device, but the function isn't called at all.

I believe there are 3 possible problems:
- the id_table
- the hpsb_register_protocol function-call (although no errors occur, so not
likely)
- nodemgr_bus_match()
Or am I missing something?




