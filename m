Message-ID: <42750404.3000800@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ROM generation check in nodemgr
References: <4274EE6F.40203@s5r6.in-berlin.de>
In-Reply-To: <4274EE6F.40203@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  1 09:30:26 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> @@ -1151,7 +1151,7 @@ static void nodemgr_update_node(struct n
>                 ne->nodeid = nodeid;
>         }
> 
> -       if (ne->busopt.generation != ((be32_to_cpu(csr->bus_info_data[2]) >> 4) & 0xf)) {
> +       if (1) {
>                 kfree(ne->csr->private);
>                 csr1212_destroy_csr(ne->csr);
>                 ne->csr = csr;
> 
> This hack is of course not suited for integration into our drivers.

I still have to figure out whether it's the disk's, the host adapter's, 
or our fault. If it is the disk's fault, the best strategy would IMO be 
to rescan if the generation has changed _or_ if no driver was previously 
bound to the node. (This would only fail for devices with more than one 
unit which add one unit after another to the ROM but do not update the 
generation. Hopefully only a theoretic case.)
-- 
Stefan Richter
-=====-=-=-= -=-= ----=
http://arcgraph.de/sr/



