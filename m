Message-ID: <43666FC8.8010005@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: memory leak in nodemgr?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 11:28:50 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

Hi all,

here is an excerpt from nodemgr_process_unit_directory():

> if (kv->key.type == CSR1212_KV_TYPE_IMMEDIATE) {
> 	if (ud->flags & UNIT_DIRECTORY_HAS_LUN) {
> 		ud_child = kmalloc(sizeof(struct unit_directory), GFP_KERNEL);
> 		if (!ud_child)
> 			goto unit_directory_error;
> 		memcpy(ud_child, ud, sizeof(struct unit_directory));
> 		nodemgr_register_device(ne, ud_child, &ne->device);
> 		ud_child = NULL;
> 		
> 		ud->id = (*id)++;
> 	}
> 	ud->lun = kv->value.immediate;
> 	ud->flags |= UNIT_DIRECTORY_HAS_LUN;
> 
> /* Logical Unit Directory */
> } else if (kv->key.type == CSR1212_KV_TYPE_DIRECTORY) {

Shouldn't there be a kfree(ud_child); before ud_child = NULL; ?
-- 
Stefan Richter
-=====-=-=-= =-=- =====
http://arcgraph.de/sr/



