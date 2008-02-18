Message-ID: <47B968D3.7090002@s5r6.in-berlin.de>
Date: Mon, 18 Feb 2008 12:15:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Device not recognized
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>	<47852FF0.1070609@s5r6.in-berlin.de>	<002201c86f26$b4e6e3d0$1eb4ab70$@com>	<47B57A6A.8020902@s5r6.in-berlin.de>
	<000f01c8720f$18430360$48c90a20$@com>
In-Reply-To: <000f01c8720f$18430360$48c90a20$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> Changed to hpsb_register_protocol
> 
> Probably a beginners-question, but what exactly is a unit directory?
> Is it simply a directory 'belonging' to the device, containing all the info
> (like vendor_id etc...)?

There is first the root directory which contains
  - some generic information about the whole device,
  - 0 or more unit directories (often just 1 unit directory).
The unit directories OTOH contain specific information about certain
high-level functions of the device or of functional parts of the device.

The /format/ of root directory and unit directories is specified in IEEE
1212.  The minimum /contents/ of the root directory are AFAIR specified
by IEEE 1394 (maybe partially by IEEE 1212 too).  The minimum contents
of unit directories are specified in higher-level protocol
specifications.  Such protocols can be standard ones (such as those of
the IEC 61883 family) or vendor-defined.

The book FireWire System Architecture by Don Anderson (which I
recommended to all FireWire programmers simply because the specs are too
many to read them all and are not structured in a way to quickly learn
the fundamentals) only covers the generic aspects of the configuration
ROM with its root directory and unit directories, AFAIR.

> In /sys/bus/ieee1394/devices, I have 2 directories corresponding to my
> device:
> 0012870034000b93 and 0012870034000b93-0
> 
> The first one (0012870034000b93) only contains vendor_id and nodeid (and
> also guid_vendor_id, which is the same as the vendor_id)
> The second (0012870034000b93-0) contains model_id and specifier_id.
> 
> If I understood it right, this might be a problem: the unit directory
> contains other id's then the root directory...

This means that your driver can only match against the model_id and/or
specifier_id of the unit directory.  Unless you extend nodemgr's bus
match function to also look at some identifiers of the node_entry.

BTW, you should most certainly include the specifier_id of the unit
directory into your match, because it identifies the specifier of the
contents of the unit directory, hence narrows down from which parameter
space the values of the other keys in the unit directory come from.
-- 
Stefan Richter
-=====-==--- --=- =--=-
http://arcgraph.de/sr/



