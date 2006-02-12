From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: misc debug logging cleanups
Message-ID: <20060213035132.GC3072@conscoop.ottawa.on.ca>
References: <tkrat.379fa925dcc2d064@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.379fa925dcc2d064@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 12 19:53:07 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Feb 11, 2006 at 10:16:32PM +0100, Stefan Richter wrote:
> sbp2: misc debug logging cleanups

Applied, thanks.

Cheers,
Jody

> 
>  - move call of scsi_print_command from sbp2_send_command to the beginning of
>    sbp2_queue_command to show also commands which are not sent
>  - put sbp2's name into scsi_print_sense
>  - use __FUNCTION__ in log messages
>  - remove a few less useful log messages and comments
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/ieee1394/sbp2.c |  110 ++++++++++++++----------------------------------
>  1 files changed, 33 insertions(+), 77 deletions(-)
> 
> Index: linux-2.6.16-rc2/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.16-rc2.orig/drivers/ieee1394/sbp2.c	2006-02-11 22:03:54.000000000 +0100
> +++ linux-2.6.16-rc2/drivers/ieee1394/sbp2.c	2006-02-11 22:04:50.000000000 +0100
> @@ -214,6 +214,7 @@ static u32 global_outstanding_dmas = 0;
>  #endif
>  
>  #define SBP2_ERR(fmt, args...)		HPSB_ERR("sbp2: "fmt, ## args)
> +#define SBP2_DEBUG_ENTER()		SBP2_DEBUG("%s", __FUNCTION__)
>  
>  /*
>   * Globals
> @@ -536,7 +537,7 @@ static struct sbp2_command_info *sbp2uti
>  		command->Current_SCpnt = Current_SCpnt;
>  		list_add_tail(&command->list, &scsi_id->sbp2_command_orb_inuse);
>  	} else {
> -		SBP2_ERR("sbp2util_allocate_command_orb - No orbs available!");
> +		SBP2_ERR("%s: no orbs available", __FUNCTION__);
>  	}
>  	spin_unlock_irqrestore(&scsi_id->sbp2_command_orb_lock, flags);
>  	return command;
> @@ -550,7 +551,7 @@ static void sbp2util_free_command_dma(st
>  	struct hpsb_host *host;
>  
>  	if (!scsi_id) {
> -		printk(KERN_ERR "%s: scsi_id == NULL\n", __FUNCTION__);
> +		SBP2_ERR("%s: scsi_id == NULL", __FUNCTION__);
>  		return;
>  	}
>  
> @@ -611,7 +612,7 @@ static int sbp2_probe(struct device *dev
>  	struct unit_directory *ud;
>  	struct scsi_id_instance_data *scsi_id;
>  
> -	SBP2_DEBUG("sbp2_probe");
> +	SBP2_DEBUG_ENTER();
>  
>  	ud = container_of(dev, struct unit_directory, device);
>  
> @@ -636,7 +637,7 @@ static int sbp2_remove(struct device *de
>  	struct scsi_id_instance_data *scsi_id;
>  	struct scsi_device *sdev;
>  
> -	SBP2_DEBUG("sbp2_remove");
> +	SBP2_DEBUG_ENTER();
>  
>  	ud = container_of(dev, struct unit_directory, device);
>  	scsi_id = ud->device.driver_data;
> @@ -668,7 +669,7 @@ static int sbp2_update(struct unit_direc
>  {
>  	struct scsi_id_instance_data *scsi_id = ud->device.driver_data;
>  
> -	SBP2_DEBUG("sbp2_update");
> +	SBP2_DEBUG_ENTER();
>  
>  	if (sbp2_reconnect_device(scsi_id)) {
>  
> @@ -716,7 +717,7 @@ static struct scsi_id_instance_data *sbp
>  	struct Scsi_Host *scsi_host = NULL;
>  	struct scsi_id_instance_data *scsi_id = NULL;
>  
> -	SBP2_DEBUG("sbp2_alloc_device");
> +	SBP2_DEBUG_ENTER();
>  
>  	scsi_id = kzalloc(sizeof(*scsi_id), GFP_KERNEL);
>  	if (!scsi_id) {
> @@ -827,7 +828,7 @@ static int sbp2_start_device(struct scsi
>  	struct sbp2scsi_host_info *hi = scsi_id->hi;
>  	int error;
>  
> -	SBP2_DEBUG("sbp2_start_device");
> +	SBP2_DEBUG_ENTER();
>  
>  	/* Login FIFO DMA */
>  	scsi_id->login_response =
> @@ -902,7 +903,6 @@ static int sbp2_start_device(struct scsi
>  	 * allows someone else to login instead. One second makes sense. */
>  	msleep_interruptible(1000);
>  	if (signal_pending(current)) {
> -		SBP2_WARN("aborting sbp2_start_device due to event");
>  		sbp2_remove_device(scsi_id);
>  		return -EINTR;
>  	}
> @@ -955,7 +955,7 @@ static void sbp2_remove_device(struct sc
>  {
>  	struct sbp2scsi_host_info *hi;
>  
> -	SBP2_DEBUG("sbp2_remove_device");
> +	SBP2_DEBUG_ENTER();
>  
>  	if (!scsi_id)
>  		return;
> @@ -1087,23 +1087,20 @@ static int sbp2_query_logins(struct scsi
>  	int max_logins;
>  	int active_logins;
>  
> -	SBP2_DEBUG("sbp2_query_logins");
> +	SBP2_DEBUG_ENTER();
>  
>  	scsi_id->query_logins_orb->reserved1 = 0x0;
>  	scsi_id->query_logins_orb->reserved2 = 0x0;
>  
>  	scsi_id->query_logins_orb->query_response_lo = scsi_id->query_logins_response_dma;
>  	scsi_id->query_logins_orb->query_response_hi = ORB_SET_NODE_ID(hi->host->node_id);
> -	SBP2_DEBUG("sbp2_query_logins: query_response_hi/lo initialized");
>  
>  	scsi_id->query_logins_orb->lun_misc = ORB_SET_FUNCTION(SBP2_QUERY_LOGINS_REQUEST);
>  	scsi_id->query_logins_orb->lun_misc |= ORB_SET_NOTIFY(1);
>  	scsi_id->query_logins_orb->lun_misc |= ORB_SET_LUN(scsi_id->sbp2_lun);
> -	SBP2_DEBUG("sbp2_query_logins: lun_misc initialized");
>  
>  	scsi_id->query_logins_orb->reserved_resp_length =
>  		ORB_SET_QUERY_LOGINS_RESP_LENGTH(sizeof(struct sbp2_query_logins_response));
> -	SBP2_DEBUG("sbp2_query_logins: reserved_resp_length initialized");
>  
>  	scsi_id->query_logins_orb->status_fifo_hi =
>  		ORB_SET_STATUS_FIFO_HI(scsi_id->status_fifo_addr, hi->host->node_id);
> @@ -1112,25 +1109,19 @@ static int sbp2_query_logins(struct scsi
>  
>  	sbp2util_cpu_to_be32_buffer(scsi_id->query_logins_orb, sizeof(struct sbp2_query_logins_orb));
>  
> -	SBP2_DEBUG("sbp2_query_logins: orb byte-swapped");
> -
>  	sbp2util_packet_dump(scsi_id->query_logins_orb, sizeof(struct sbp2_query_logins_orb),
>  			     "sbp2 query logins orb", scsi_id->query_logins_orb_dma);
>  
>  	memset(scsi_id->query_logins_response, 0, sizeof(struct sbp2_query_logins_response));
>  	memset(&scsi_id->status_block, 0, sizeof(struct sbp2_status_block));
>  
> -	SBP2_DEBUG("sbp2_query_logins: query_logins_response/status FIFO memset");
> -
>  	data[0] = ORB_SET_NODE_ID(hi->host->node_id);
>  	data[1] = scsi_id->query_logins_orb_dma;
>  	sbp2util_cpu_to_be32_buffer(data, 8);
>  
>  	atomic_set(&scsi_id->sbp2_login_complete, 0);
>  
> -	SBP2_DEBUG("sbp2_query_logins: prepared to write");
>  	hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
> -	SBP2_DEBUG("sbp2_query_logins: written");
>  
>  	if (sbp2util_down_timeout(&scsi_id->sbp2_login_complete, 2*HZ)) {
>  		SBP2_INFO("Error querying logins to SBP-2 device - timed out");
> @@ -1179,10 +1170,10 @@ static int sbp2_login_device(struct scsi
>  	struct sbp2scsi_host_info *hi = scsi_id->hi;
>  	quadlet_t data[2];
>  
> -	SBP2_DEBUG("sbp2_login_device");
> +	SBP2_DEBUG_ENTER();
>  
>  	if (!scsi_id->login_orb) {
> -		SBP2_DEBUG("sbp2_login_device: login_orb not alloc'd!");
> +		SBP2_DEBUG("%s: login_orb not alloc'd!", __FUNCTION__);
>  		return -EIO;
>  	}
>  
> @@ -1196,59 +1187,39 @@ static int sbp2_login_device(struct scsi
>  	/* Set-up login ORB, assume no password */
>  	scsi_id->login_orb->password_hi = 0;
>  	scsi_id->login_orb->password_lo = 0;
> -	SBP2_DEBUG("sbp2_login_device: password_hi/lo initialized");
>  
>  	scsi_id->login_orb->login_response_lo = scsi_id->login_response_dma;
>  	scsi_id->login_orb->login_response_hi = ORB_SET_NODE_ID(hi->host->node_id);
> -	SBP2_DEBUG("sbp2_login_device: login_response_hi/lo initialized");
>  
>  	scsi_id->login_orb->lun_misc = ORB_SET_FUNCTION(SBP2_LOGIN_REQUEST);
>  	scsi_id->login_orb->lun_misc |= ORB_SET_RECONNECT(0);	/* One second reconnect time */
>  	scsi_id->login_orb->lun_misc |= ORB_SET_EXCLUSIVE(exclusive_login);	/* Exclusive access to device */
>  	scsi_id->login_orb->lun_misc |= ORB_SET_NOTIFY(1);	/* Notify us of login complete */
>  	scsi_id->login_orb->lun_misc |= ORB_SET_LUN(scsi_id->sbp2_lun);
> -	SBP2_DEBUG("sbp2_login_device: lun_misc initialized");
>  
>  	scsi_id->login_orb->passwd_resp_lengths =
>  		ORB_SET_LOGIN_RESP_LENGTH(sizeof(struct sbp2_login_response));
> -	SBP2_DEBUG("sbp2_login_device: passwd_resp_lengths initialized");
>  
>  	scsi_id->login_orb->status_fifo_hi =
>  		ORB_SET_STATUS_FIFO_HI(scsi_id->status_fifo_addr, hi->host->node_id);
>  	scsi_id->login_orb->status_fifo_lo =
>  		ORB_SET_STATUS_FIFO_LO(scsi_id->status_fifo_addr);
>  
> -	/*
> -	 * Byte swap ORB if necessary
> -	 */
>  	sbp2util_cpu_to_be32_buffer(scsi_id->login_orb, sizeof(struct sbp2_login_orb));
>  
> -	SBP2_DEBUG("sbp2_login_device: orb byte-swapped");
> -
>  	sbp2util_packet_dump(scsi_id->login_orb, sizeof(struct sbp2_login_orb),
>  			     "sbp2 login orb", scsi_id->login_orb_dma);
>  
> -	/*
> -	 * Initialize login response and status fifo
> -	 */
>  	memset(scsi_id->login_response, 0, sizeof(struct sbp2_login_response));
>  	memset(&scsi_id->status_block, 0, sizeof(struct sbp2_status_block));
>  
> -	SBP2_DEBUG("sbp2_login_device: login_response/status FIFO memset");
> -
> -	/*
> -	 * Ok, let's write to the target's management agent register
> -	 */
>  	data[0] = ORB_SET_NODE_ID(hi->host->node_id);
>  	data[1] = scsi_id->login_orb_dma;
>  	sbp2util_cpu_to_be32_buffer(data, 8);
>  
>  	atomic_set(&scsi_id->sbp2_login_complete, 0);
>  
> -	SBP2_DEBUG("sbp2_login_device: prepared to write to %08x",
> -		   (unsigned int)scsi_id->sbp2_management_agent_addr);
>  	hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
> -	SBP2_DEBUG("sbp2_login_device: written");
>  
>  	/*
>  	 * Wait for login status (up to 20 seconds)...
> @@ -1312,7 +1283,7 @@ static int sbp2_logout_device(struct scs
>  	quadlet_t data[2];
>  	int error;
>  
> -	SBP2_DEBUG("sbp2_logout_device");
> +	SBP2_DEBUG_ENTER();
>  
>  	/*
>  	 * Set-up logout ORB
> @@ -1376,7 +1347,7 @@ static int sbp2_reconnect_device(struct 
>  	quadlet_t data[2];
>  	int error;
>  
> -	SBP2_DEBUG("sbp2_reconnect_device");
> +	SBP2_DEBUG_ENTER();
>  
>  	/*
>  	 * Set-up reconnect ORB
> @@ -1467,17 +1438,11 @@ static int sbp2_set_busy_timeout(struct 
>  {
>  	quadlet_t data;
>  
> -	SBP2_DEBUG("sbp2_set_busy_timeout");
> +	SBP2_DEBUG_ENTER();
>  
> -	/*
> -	 * Ok, let's write to the target's busy timeout register
> -	 */
>  	data = cpu_to_be32(SBP2_BUSY_TIMEOUT_VALUE);
> -
> -	if (hpsb_node_write(scsi_id->ne, SBP2_BUSY_TIMEOUT_ADDRESS, &data, 4)) {
> -		SBP2_ERR("sbp2_set_busy_timeout error");
> -	}
> -
> +	if (hpsb_node_write(scsi_id->ne, SBP2_BUSY_TIMEOUT_ADDRESS, &data, 4))
> +		SBP2_ERR("%s error", __FUNCTION__);
>  	return 0;
>  }
>  
> @@ -1496,7 +1461,7 @@ static void sbp2_parse_unit_directory(st
>  	    firmware_revision, workarounds;
>  	int i;
>  
> -	SBP2_DEBUG("sbp2_parse_unit_directory");
> +	SBP2_DEBUG_ENTER();
>  
>  	management_agent_addr = 0x0;
>  	command_set_spec_id = 0x0;
> @@ -1629,7 +1594,7 @@ static int sbp2_max_speed_and_size(struc
>  {
>  	struct sbp2scsi_host_info *hi = scsi_id->hi;
>  
> -	SBP2_DEBUG("sbp2_max_speed_and_size");
> +	SBP2_DEBUG_ENTER();
>  
>  	/* Initial setting comes from the hosts speed map */
>  	scsi_id->speed_code =
> @@ -1666,11 +1631,8 @@ static int sbp2_agent_reset(struct scsi_
>  	u64 addr;
>  	int retval;
>  
> -	SBP2_DEBUG("sbp2_agent_reset");
> +	SBP2_DEBUG_ENTER();
>  
> -	/*
> -	 * Ok, let's write to the target's management agent register
> -	 */
>  	data = ntohl(SBP2_AGENT_RESET_DATA);
>  	addr = scsi_id->sbp2_command_block_agent_addr + SBP2_AGENT_RESET_OFFSET;
>  
> @@ -2018,11 +1980,7 @@ static int sbp2_send_command(struct scsi
>  	unsigned int request_bufflen = SCpnt->request_bufflen;
>  	struct sbp2_command_info *command;
>  
> -	SBP2_DEBUG("sbp2_send_command");
> -#if (CONFIG_IEEE1394_SBP2_DEBUG >= 2) || defined(CONFIG_IEEE1394_SBP2_PACKET_DUMP)
> -	printk("[scsi command]\n   ");
> -	scsi_print_command(SCpnt);
> -#endif
> +	SBP2_DEBUG_ENTER();
>  	SBP2_DEBUG("SCSI transfer size = %x", request_bufflen);
>  	SBP2_DEBUG("SCSI s/g elements = %x", (unsigned int)SCpnt->use_sg);
>  
> @@ -2074,7 +2032,7 @@ static int sbp2_send_command(struct scsi
>   */
>  static unsigned int sbp2_status_to_sense_data(unchar *sbp2_status, unchar *sense_data)
>  {
> -	SBP2_DEBUG("sbp2_status_to_sense_data");
> +	SBP2_DEBUG_ENTER();
>  
>  	/*
>  	 * Ok, it's pretty ugly...   ;-)
> @@ -2108,7 +2066,7 @@ static void sbp2_check_sbp2_response(str
>  {
>  	u8 *scsi_buf = SCpnt->request_buffer;
>  
> -	SBP2_DEBUG("sbp2_check_sbp2_response");
> +	SBP2_DEBUG_ENTER();
>  
>  	if (SCpnt->cmnd[0] == INQUIRY && (SCpnt->cmnd[1] & 3) == 0) {
>  		/*
> @@ -2139,7 +2097,7 @@ static int sbp2_handle_status_write(stru
>  	struct sbp2_command_info *command;
>  	unsigned long flags;
>  
> -	SBP2_DEBUG("sbp2_handle_status_write");
> +	SBP2_DEBUG_ENTER();
>  
>  	sbp2util_packet_dump(data, length, "sbp2 status write by device", (u32)addr);
>  
> @@ -2286,7 +2244,10 @@ static int sbp2scsi_queuecommand(struct 
>  	struct sbp2scsi_host_info *hi;
>  	int result = DID_NO_CONNECT << 16;
>  
> -	SBP2_DEBUG("sbp2scsi_queuecommand");
> +	SBP2_DEBUG_ENTER();
> +#if (CONFIG_IEEE1394_SBP2_DEBUG >= 2) || defined(CONFIG_IEEE1394_SBP2_PACKET_DUMP)
> +	scsi_print_command(SCpnt);
> +#endif
>  
>  	if (!sbp2util_node_is_available(scsi_id))
>  		goto done;
> @@ -2364,7 +2325,7 @@ static void sbp2scsi_complete_all_comman
>  	struct sbp2_command_info *command;
>  	unsigned long flags;
>  
> -	SBP2_DEBUG("sbp2scsi_complete_all_commands");
> +	SBP2_DEBUG_ENTER();
>  
>  	spin_lock_irqsave(&scsi_id->sbp2_command_orb_lock, flags);
>  	while (!list_empty(&scsi_id->sbp2_command_orb_inuse)) {
> @@ -2397,7 +2358,7 @@ static void sbp2scsi_complete_command(st
>  				      u32 scsi_status, struct scsi_cmnd *SCpnt,
>  				      void (*done)(struct scsi_cmnd *))
>  {
> -	SBP2_DEBUG("sbp2scsi_complete_command");
> +	SBP2_DEBUG_ENTER();
>  
>  	/*
>  	 * Sanity
> @@ -2434,15 +2395,10 @@ static void sbp2scsi_complete_command(st
>  	case SBP2_SCSI_STATUS_CHECK_CONDITION:
>  		SBP2_DEBUG("SBP2_SCSI_STATUS_CHECK_CONDITION");
>  		SCpnt->result = CHECK_CONDITION << 1 | DID_OK << 16;
> -
> -		/*
> -		 * Debug stuff
> -		 */
>  #if CONFIG_IEEE1394_SBP2_DEBUG >= 1
>  		scsi_print_command(SCpnt);
> -		scsi_print_sense("bh", SCpnt);
> +		scsi_print_sense(SBP2_DEVICE_NAME, SCpnt);
>  #endif
> -
>  		break;
>  
>  	case SBP2_SCSI_STATUS_SELECTION_TIMEOUT:
> @@ -2643,7 +2599,7 @@ static int sbp2_module_init(void)
>  {
>  	int ret;
>  
> -	SBP2_DEBUG("sbp2_module_init");
> +	SBP2_DEBUG_ENTER();
>  
>  	/* Module load debug option to force one command at a time (serializing I/O) */
>  	if (serialize_io) {
> @@ -2671,7 +2627,7 @@ static int sbp2_module_init(void)
>  
>  static void __exit sbp2_module_exit(void)
>  {
> -	SBP2_DEBUG("sbp2_module_exit");
> +	SBP2_DEBUG_ENTER();
>  
>  	hpsb_unregister_protocol(&sbp2_driver);
>  
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=103432&bid=230486&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



