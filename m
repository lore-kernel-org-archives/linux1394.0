Message-ID: <467B0A36.5010106@s5r6.in-berlin.de>
Date: Fri, 22 Jun 2007 01:31:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Document userspace ioctl interface.
References: <11823040211710-git-send-email-krh@redhat.com>
	<467AF8C2.80709@s5r6.in-berlin.de>
	<tkrat.753829480866f674@s5r6.in-berlin.de>
In-Reply-To: <tkrat.753829480866f674@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: Randy Dunlap <rdunlap@xenotime.net>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> +/**
> + * struct fw_cdev_event_common - Common part of all fw_cdev_event_ types
> + * @closure:  For userspace to use.  Data passed in the @closure field for a
> + * request will be returned in the corresponding event.  It's a 64-bit type so
> + * that it's a fixed size type big enough to hold a pointer on all platforms.
> + * The ioctl used to set @closure depends on the @type of event.
> + * @type: Discriminates the fw_cdev_event_ types
> + */

I should probably indent/align those multi-line descriptions for better
legibility in the .h file.

/**
 * struct fw_cdev_event_common - Common part of all fw_cdev_event_ types
 * @closure: For userspace to use.  Data passed in the @closure field
 *           for a request will be returned in the corresponding event.
 *           It's a 64-bit type so that it's big enough to hold a
 *           pointer on all platforms. The ioctl used to set @closure
 *           depends on the @type of event.
 *
 * @type: Discriminates the fw_cdev_event_ types
 */

Ditto with single-line descriptions:

> +/**
> + * struct fw_cdev_event_bus_reset - Sent when a bus reset occurred
> + * @closure: See &fw_cdev_event_common; set by FW_CDEV_IOC_GET_INFO
> + * @type: See &fw_cdev_event_common; always %FW_CDEV_EVENT_BUS_RESET
> + * @node_id: New node ID of this node
> + * @local_node_id: Node ID of the local node, i.e. of the controller
> + * @bm_node_id: Node ID of the bus manager
> + * @irm_node_id: Node ID of the iso resource manager
> + * @root_node_id: Node ID of the root node
> + * @generation: New bus generation
> + *
> + * This event is sent when the bus the device belongs to goes through a bus
> + * reset.  It provides information about the new bus configuration, such as new
> + * node ID for this device, new root ID, and others.
> + */

/**
 * struct fw_cdev_event_bus_reset - Sent when a bus reset occurred
 * @closure: See &fw_cdev_event_common; set by FW_CDEV_IOC_GET_INFO
 * @type:    See &fw_cdev_event_common; always %FW_CDEV_EVENT_BUS_RESET
 * @node_id:       New node ID of this node
 * @local_node_id: Node ID of the local node, i.e. of the controller
 * @bm_node_id:    Node ID of the bus manager
 * @irm_node_id:   Node ID of the iso resource manager
 * @root_node_id:  Node ID of the root node
 * @generation:    New bus generation
 *
 * This event is sent when the bus the device belongs to goes through a
 * bus reset.  It provides information about the new bus configuration,
 * such as new node ID for this device, new root ID, and others.
 */

(Too late for me today to check what scripts/kernel-doc makes of it...)
-- 
Stefan Richter
-=====-=-=== -==- =-==-
http://arcgraph.de/sr/



