Message-ID: <4331C947.2030700@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 fixes for 2.6.14
References: <4331BB7A.6060503@linuxfreak.ca>
In-Reply-To: <4331BB7A.6060503@linuxfreak.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 14:00:12 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Patrick McLean <chutzpah@linuxfreak.ca>

Patrick McLean wrote:
> Hi, I noticed that there was recently a discussion about 2.6.14 sbp2 
> fixes, I picked up this on this mailing list a few weeks ago, and I am 
> not sure if it made it into anybody's queue. It fixes some problems 
> detecting certain drives (LaCie 1TB drives randomly stop working without 
>  it).

I posted the patch. Or I'd like to think it was actually two patches 
that were meant as an alternative, not to be used together. I'm too lazy 
right now to research what I really posted then.

I'd like to drop the first portion of the patch (destroy ROM cache and 
fetch it again if no driver was attached yet):

> +static int nodemgr_ne_has_pdrv(struct node_entry *ne)
> +{
...
> +               if (ud->ne == ne && ud->device.driver) {
> +                       ret = 1;
...
> +}
...
> -	if (ne->busopt.generation != ((be32_to_cpu(csr->bus_info_data[2]) >> 4) & 0xf)) {
> +       /* The node's config ROM generation has changed, or the ROM generation
> +        * is zero and we assume that the ROM may have changed if we bound no
> +        * protocol driver to the node yet.
> +        * XXX: If !businfo_gen, we should better compare last and current csr
> +        * before destroying everything here.  */
> +       if (ne->busopt.generation != businfo_gen || !nodemgr_ne_has_pdrv(ne)) {
...

However I submitted the following portion again to have it merged:

> @@ -1430,9 +1457,12 @@
>  	if (host->busmgr_id == 0xffff && host->node_count > 1)
>  	{
>  		u16 root_node = host->node_count - 1;
> -		struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);
>  
> -		if (ne && ne->busopt.cmc)
> +		if (host->is_cycmst ||
> +		    (!hpsb_read(host, LOCAL_BUS | root_node, get_hpsb_generation(host),
> +				(CSR_REGISTER_BASE + CSR_CONFIG_ROM + 2 * sizeof(quadlet_t)),
> +				&bc, sizeof(quadlet_t)) &&
> +		     be32_to_cpu(bc) & 1 << CSR_CMC_SHIFT))
>  			hpsb_send_phy_config(host, root_node, -1);
>  		else {
>  			HPSB_DEBUG("The root node is not cycle master capable; "
> @@ -1549,24 +1579,19 @@
>  			}
>  		}
>  
> -		if (!nodemgr_check_irm_capability(host, reset_cycles)) {
> +		if (!nodemgr_check_irm_capability(host, reset_cycles) ||
> +		    !nodemgr_do_irm_duties(host, reset_cycles)) {
...

[PATCH 2.6.14-rc1 5/13] ieee1394: fix for device detection
http://marc.theaimsgroup.com/?l=linux1394-devel&m=112699886405949

I had feedback that either one of the portions is already sufficient by 
itself, and I also verified it on my own hardware. If you saw the 
problem appear on your hardware, could you test with a pristine 
nodemgr.c plus patch 5/13? (It should apply to 2.6.13 too.)

BTW, if anyone else is curious: As far as I have found, the problem is 
100% reproducible whenever a device is added _and_ the CMC reset is 
performed. It should be possible to provoke this situation by these steps:
  - do not plug FireWire devices into the Linux PC; do not load ohci1394
    (or unload ohci1394)
  - plug two or more FireWire devices together which are not cycle master
    capable (SBP-2 devices and hubs are usually not CMC)
  - plug the PC into the net of other devices: Now the PC is neither root
    node nor should it have its root holdoff bit set.
  - load ohci1394: Nodemgr should now log "The root node is not cycle
    master capable...".
(Or simply manipulate the code to always perform the reset once, even if 
there is a CMC root node.)
After this, SBP-2 units will remain undiscovered as far as I have seen, 
unless one of the two patches is applied. This phenomenon motivated the 
addition of the disable_irm parameter earlier this year.

It's obviously not SBP-2 specific but I have no hardware that required 
other high-level protocol drivers.

I suppose there is some undiscovered bug behind all this. The patch will 
mask such a bug out, but I will investigate it more thoroughly next month.
-- 
Stefan Richter
-=====-=-=-= =--= =-=-=
http://arcgraph.de/sr/



