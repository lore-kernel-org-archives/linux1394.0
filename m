Message-ID: <44436E18.4060608@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: Re: Vendor_id and node_bus_match
References: <4413F4E5.2040701@papillon.ru> <4414072C.4000706@s5r6.in-berlin.de> <4415064D.8060402@papillon.ru> <44426D6A.5060700@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 17 03:20:19 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I had a look at linux-2.4.29/drivers/ieee1394/nodemgr.c now but did 
> nowhere see that ne->vendor_id would be copied into ud->vendor_id. IOW I 
> don't see hwy 2.4.29 and 2.6.14 could behave differently WRT ud->vendor_id.
>
It's a stange thing.....may be it was a compiler error
I used following code:

//the definition of id table and other driver's structs
static struct ieee1394_device_id p1394_id[] = {
	{
			.match_flags = IEE1394_MATCH_VENDOR_ID | IEEE1394_MATCH_SPECIFIER_ID,
			.vendor_id = MY_VENDOR & 0xFFFFFF,
			.specifier_id = MY_SPEC & 0xFFFFFF
	}
};

MODULE_DEVICE_TABLE(ieee1394, p1394_id);

static struct hpsb_protocol_driver p1394_drv = {
	.name = "P1394 Driver",
	.id_table = p1394_id,
	.probe = dev_probe,
	.disconnect = dev_disc,
}

and my device was found with this match flags. But after that i've 
changed the structure of driver's project because of there were a lot of 
troubles with compiler. When i started this project i splitted sources 
of driver on some small files and there were a lot of strange things 
when i built the project for example some variables disappear in the 
bulding phase and compiler didn't build the project.
And when i concatenated source files to one file this troubles finished 
but also my device didn't match with this matching flags. So i thing 
that this situation was a compiler error. I use gcc 2.96

> But not within a unit directory, does it?
Yes, it does :)


-- 
Egor Rumjantsev




