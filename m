Message-ID: <44B041F7.6000302@s5r6.in-berlin.de>
Date: Sun, 09 Jul 2006 01:38:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: on patch "update pmac32_defconfig"
References: <44AD0CAF.2080800@s5r6.in-berlin.de>
	<1152392236.11731.481.camel@grayson>
	<44B026D8.8060904@s5r6.in-berlin.de>
	<1152395876.11731.494.camel@grayson>
In-Reply-To: <1152395876.11731.494.camel@grayson>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>
Cc: linux1394-devel@lists.sourceforge.net, Anton Blanchard <anton@samba.org>

Ben Collins wrote:
> On Sat, 2006-07-08 at 23:42 +0200, Stefan Richter wrote:
...
>> If you will, right now people are forced to manually load ohci1394 in 
>> order to get IEEE 1394 network interfaces. ("Manually" = by an init 
>> script, by a hardware probing tool, by hand, ...) Therefore, the init 
>> script which loads ohci1394 or any other init script (e.g. a networking 
>> init script) could also be made responsible to load eth1394.
> 
> No, it is loaded by udev.

Ah, I see. I'm not up to date; I am still using a slightly older distro
which can only "cold-plug" the PCI devices.

> And udev loads it because of the module device
> tables (PCI device table in that case), the same reason it currently
> loads eth1394, or sbp2, or video1394/raw1394/dv1394 (ieee1394 device
> tables).
> 
> This is the mechanism that we need to have for all our modules (it's the
> kernel wide way of doing things). If we leave modules to be loaded using
> some other mechanism, then that leaves distro maintainers and users
> having to specially handle one driver.

I agree.

> So I think the solution you want is to have our internal probing ignore
> the "local host" capabilities for matching drivers (which you mention as
> well).

I mentioned that as a possibility but I think it is a bad one. The
current situation that each present 1394 HBA is immediately getting a
network interface --- independent of external nodes --- is the more
predictable way to do it. It is somewhat inflexible because a
compile-time option is involved. But in the end, considerable
flexibility remains at the level of udev scripts and "ifup" scripts.

So I think:

1.) We should make eth1394 work also if IEEE1394_CONFIG_ROM_IP1394=N.
I.e. in ether1394_add_host():

 	if (!(host->config_roms & HPSB_CONFIG_ROM_ENTRY_IP1394))
+#ifdef CONFIG_IEEE1394_CONFIG_ROM_IP1394
 		return;
+#else
+		... add IP1394 ROM entry ...
+#endif

That way, CONFIG_IEEE1394_CONFIG_ROM_IP1394's meaning is changed from
now "required for IP over 1394 capability together with
CONFIG_IEEE1394_ETH1394" to then "required for auto-loading of eth1394
for all host adapters". (ether1394_remove_host() and config_roms.c need
to be adapted too.)

2.) We should think about whether CONFIG_IEEE1394_CONFIG_ROM_IP1394
should be a module load parameter. (Probably not; autoload behaviour can
be controlled in udev scripts.)
-- 
Stefan Richter
-=====-=-==- -=== -=--=
http://arcgraph.de/sr/



