From: Ben Collins <bcollins@debian.org>
Subject: Re: memory leak in nodemgr?
Message-ID: <20051031200947.GB9034@swissdisk.com>
References: <43666FC8.8010005@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43666FC8.8010005@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 13:18:19 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

No, because the child gets attached to the device, and it will be free'd
during the release of the device.

Actually, the ud_child = NULL is not really useful here.

On Mon, Oct 31, 2005 at 08:26:00PM +0100, Stefan Richter wrote:
> Hi all,
> 
> here is an excerpt from nodemgr_process_unit_directory():
> 
> >if (kv->key.type == CSR1212_KV_TYPE_IMMEDIATE) {
> >	if (ud->flags & UNIT_DIRECTORY_HAS_LUN) {
> >		ud_child = kmalloc(sizeof(struct unit_directory), 
> >		GFP_KERNEL);
> >		if (!ud_child)
> >			goto unit_directory_error;
> >		memcpy(ud_child, ud, sizeof(struct unit_directory));
> >		nodemgr_register_device(ne, ud_child, &ne->device);
> >		ud_child = NULL;
> >		
> >		ud->id = (*id)++;
> >	}
> >	ud->lun = kv->value.immediate;
> >	ud->flags |= UNIT_DIRECTORY_HAS_LUN;
> >
> >/* Logical Unit Directory */
> >} else if (kv->key.type == CSR1212_KV_TYPE_DIRECTORY) {
> 
> Shouldn't there be a kfree(ud_child); before ud_child = NULL; ?
> -- 
> Stefan Richter
> -=====-=-=-= =-=- =====
> http://arcgraph.de/sr/

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



