From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>
	<006501c8529e$3ce721f0$b6b565d0$@com>
	<47852FF0.1070609@s5r6.in-berlin.de>
In-Reply-To: <47852FF0.1070609@s5r6.in-berlin.de>
Subject: Device not recognized
Date: Thu, 14 Feb 2008 17:28:58 +0100
Message-ID: <002201c86f26$b4e6e3d0$1eb4ab70$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I'm still struggling to get my device recognized.

hpsb_register_highlevel is successful executed on module loading (the own
add_host function that is 'registered' is called after module loading, so
this goes fine).
Then we have __hpsb_register_protocol. There's no error in the logs, so the
function is executed successful, only there's no connection between my
firewire-device and the driver.
When I excecute gscanbus, I get the following Vendor ID: 0x00001287 and
Model ID: 0x00000034 (both are correct).
One of the entries in my id_table is:
{
	.match_flags = IEEE1394_MATCH_VENDOR_ID | IEEE1394_MATCH_MODEL_ID,
	.vendor_id = 0x001287,
	.model_id = 0x34
}

This seems all correct, but still my probe-function is never called, which
means my device is useless :-(

Anyone who can help me out?

Greetings,
Ben




