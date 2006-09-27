From: Dan Dennedy <dan@dennedy.org>
Subject: Re: RFC: raw1394 security sandbox patch
Date: Wed, 27 Sep 2006 00:26:29 -0700
References: <200609241701.23365.dan@dennedy.org>
	<4518E697.5050503@s5r6.in-berlin.de>
In-Reply-To: <4518E697.5050503@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200609270026.30176.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tuesday 26 September 2006 01:36, Stefan Richter wrote:
> Furthermore, shouldn't we protect CSR_STATE_CLEAR...CSR_RESET_START from
> write access?

agreed, I added tests for that in write and lock:
	if (!capable(CAP_SYS_RAWIO) &&
	    addr <= (CSR1212_REGISTER_SPACE_BASE + CSR_RESET_START))
		return -EPERM;

remember, an earlier test already checks addr < CSR1212_REGISTER_SPACE_BASE.

> What if we deny async read/write/lock access by default but enable it
> (for address ranges or totally) if a device was bound to the raw1394
> driver? See raw1394_id_table. Does this cover all protocols we want open
> for unprivileged async access?

Yes, it does. The only case I can think of is when you want to create IEC 
61883 CMP plugs on the local host and manipulate them via async without 
having first created an AV/C subunit.

This approach is interesting because it inverts the test as you suggest, 
decouples raw1394 from sbp2, and performs better. However, I do not see a way 
to directly use raw1394_id_table without iterating over devices to find the 
one matching by nodeid. I am still invoking driver_find_device() to see if 
the node is bound to the driver, but now the driver is always known via 
raw1394_driver.driver avoiding that lookup.

> Of course this would make unprivileged access impossible until nodemgr
> finished rescanning the node after each bus reset, or with
> ieee1394.disable_nodemgr=1.

The only problem I forsee is the timing between nodemgr and protocol libs on 
bus reset. The libs are not doing anything on reset, but the apps using the 
libs could be using the libs immediately. As long as raw1394 returns EAGAIN 
during reset pending nodemgr completion, libavc1394, librom1394, libice61883, 
and libdc1394 will act appropriately. I know raw1394 does not check 
in_bus_reset, but lower levels do. So, I am not yet sure if EAGAIN will be 
issued in that situation.

> IRM registers and maybe the config ROM excepted

agreed. In addition, I realized that we need to check the length of the 
requests! Here is the resulting mega-test, but notice I tried to format it 
clarity. Also, it allows for "short-circuiting" the conditions (fail on first 
false).

u64 addr_end = addr + req->req.length;
...
if (!capable(CAP_SYS_RAWIO) &&
    /* async stream OK (could otherwise fail because addr undefined) */
    req->req.type != RAW1394_REQ_ASYNC_STREAM &&
    /* IRM OK */
    !(addr >= (CSR1212_REGISTER_SPACE_BASE + CSR_BANDWIDTH_AVAILABLE) &&
      addr <= (CSR1212_REGISTER_SPACE_BASE + CSR_BROADCAST_CHANNEL) &&
      addr_end <= (CSR1212_REGISTER_SPACE_BASE + CSR_BROADCAST_CHANNEL +
                  sizeof(quadlet_t))) &&
    /* ConfigROM OK */
    !(addr >= CSR1212_CONFIG_ROM_SPACE_BASE &&
      addr < CSR1212_CONFIG_ROM_SPACE_END &&
      addr_end <= CSR1212_CONFIG_ROM_SPACE_END) &&
    /* memory and private space never OK */
    (addr < CSR1212_REGISTER_SPACE_BASE ||
    /* register space OK if bound to us */
    !driver_find_device(&raw1394_driver.driver, NULL, &node,
                        is_node_bound_driver)))
	return -EPERM;



