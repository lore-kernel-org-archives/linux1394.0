Message-ID: <BAY120-F215D35918BF4F0D11A1470B0270@phx.gbl>
From: "Will ." <nodenet@hotmail.com>
Subject: Re: sbp2 scsi abort and reset of non responding devices
Date: Sun, 24 Sep 2006 22:16:45 +0000
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="----=_NextPart_000_784d_594b_1eb4"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_784d_594b_1eb4
Content-Type: text/plain; format=flowed

Hi Stefan,

Thanks for your feedback.

I've attached the diff files to the email, hope this is ok. I've put some 
comments in the files, my changes are derived from v156 experimental. Not 
sure whether what I did to the abort function has any effect on reliability, 
probably not, it didnt seem to make things any worse so I have left them in.

I should be arround tomorrow if you have any questions or recomendations 
about what I've done. Once again thanks for your time.


------=_NextPart_000_784d_594b_1eb4
Content-Type: text/x-diff; name="sbp2.c.diff"
Content-Transfer-Encoding: 8bit
Content-Disposition: attachment; filename="sbp2.c.diff"

88a89
> 
200c201
< /* #define CONFIG_IEEE1394_SBP2_DEBUG_ORBS */
---
> /*#define CONFIG_IEEE1394_SBP2_DEBUG_ORBS */
203,204c204,205
< /* #define CONFIG_IEEE1394_SBP2_DEBUG 2 */
< /* #define CONFIG_IEEE1394_SBP2_PACKET_DUMP */
---
> /* #define CONFIG_IEEE1394_SBP2_DEBUG 2*/
> /*#define CONFIG_IEEE1394_SBP2_PACKET_DUMP */
210a212,260
> 
> static void sbp2util_dumporblists(struct scsi_id_instance_data *scsi_id, dma_addr_t orb)
> {
>     struct sbp2scsi_host_info *hi = scsi_id->hi;
>     struct sbp2_command_info *command;
>     unsigned long flags;
> 
>     HPSB_DEBUG("Node " NODE_BUS_FMT " scsi_id %p SCSI ID = %d",NODE_BUS_ARGS(hi->host, scsi_id->ne->nodeid),scsi_id,scsi_id->ud->id);
>     
>     spin_lock_irqsave(&scsi_id->sbp2_command_orb_lock, flags);
>     if (!list_empty(&scsi_id->sbp2_command_orb_inuse)) 
>     {
>         list_for_each_entry(command, &scsi_id->sbp2_command_orb_inuse, list) 
>         {
>             SBP2_ORB_DEBUG("iu command orb (%p) lh next %p : prev %p",command,command->list.next,command->list.prev);
>             if (command->command_orb_dma == orb) 
>             {
>                 SBP2_ORB_DEBUG("iu matched command orb (%p) current %x : target %x",command,(unsigned int)command->command_orb_dma, (unsigned int)orb);
>             }
>             else
>             {
>                 SBP2_ORB_DEBUG("iu unmatched command orb (%p) current %x : target %x",command,(unsigned int)command->command_orb_dma, (unsigned int)orb);
>             }
>         }
>     }
>     else
>         SBP2_ORB_DEBUG("iu command orb list empty! lh next %p : prev %p",scsi_id->sbp2_command_orb_inuse.next,scsi_id->sbp2_command_orb_inuse.prev);
>             
>     if (!list_empty(&scsi_id->sbp2_command_orb_completed)) 
>     {
>         list_for_each_entry(command, &scsi_id->sbp2_command_orb_completed, list) 
>         {
>             SBP2_ORB_DEBUG("cp command orb (%p) lh next %p : prev %p",command,command->list.next,command->list.prev);
>             if (command->command_orb_dma == orb) 
>             {
>                 SBP2_ORB_DEBUG("cp matched command orb (%p) current %x : target %x",command,(unsigned int)command->command_orb_dma, (unsigned int)orb);
>             }
>             else
>             {
>                 SBP2_ORB_DEBUG("cp unmatched command orb (%p) current %x : target %x",command,(unsigned int)command->command_orb_dma, (unsigned int)orb);
>             }
>         }
>     }
>     else
>         SBP2_ORB_DEBUG("cp command orb list empty! lh next %p : prev %p",scsi_id->sbp2_command_orb_completed.next,scsi_id->sbp2_command_orb_completed.prev);
>             
>     spin_unlock_irqrestore(&scsi_id->sbp2_command_orb_lock, flags);
> }
> 
214a265
> #define sbp2util_dumporblists(scsi_id, orb)  do {} while (0)
419a471,486
> 
> static void sbp2util_dumpstatus(struct sbp2_status_block *sb)
> {
>     int nSrc=STATUS_GET_SRC(sb->ORB_offset_hi_misc);
>     int nResp=STATUS_GET_RESP(sb->ORB_offset_hi_misc);
>     int nLen=STATUS_GET_RESP(sb->ORB_offset_hi_misc);
>     int nSBPStatus=STATUS_GET_SBP_STATUS(sb->ORB_offset_hi_misc);
>     
>     printk("SBP Status: Src: %d  Resp: %d  Len: %d  SBPStatus: %d",nSrc,nResp,nLen,nSBPStatus);
>     
>     if(STATUS_TEST_DEAD(sb->ORB_offset_hi_misc))
>         printk(" - Fetch agent is dead\n");
>     else
>         printk(" - Fetch agent is not dead\n");
> }
> 
421a489
> #define sbp2util_dumpstatus(sb) do {} while (0)
603,604c671,688
< 
< 	SBP2_ORB_DEBUG("could not match command orb %x", (unsigned int)orb);
---
>         
> #ifdef CONFIG_IEEE1394_SBP2_DEBUG_ORBS
>         if (orb== scsi_id->reconnect_orb_dma)
>             SBP2_ORB_DEBUG("found reconnect orb %x", (unsigned int)orb);  
>         else if (orb == scsi_id->login_orb_dma)
>             SBP2_ORB_DEBUG("found login orb %x", (unsigned int)orb);
>         else if (orb == scsi_id->query_logins_orb_dma)
>             SBP2_ORB_DEBUG("found query logins orb %x", (unsigned int)orb);
>         else if (orb == scsi_id->task_management_orb_dma)
>             SBP2_ORB_DEBUG("found task management orb %x", (unsigned int)orb);
>         else if (orb == scsi_id->logout_orb_dma)
>             SBP2_ORB_DEBUG("found logout orb %x", (unsigned int)orb); 
>         else 
>         {
>             SBP2_ORB_DEBUG("could not match command orb %x", (unsigned int)orb);
>             sbp2util_dumporblists(scsi_id, orb);
>         }
> #endif /*CONFIG_IEEE1394_SBP2_DEBUG_ORBS*/
777c861
< 
---
>         
792a877
>                         
796c881
< 
---
>         
810c895
< 
---
>         
1005c1090,1099
< 
---
>         
>         /* Task Management ORB DMA */
>         scsi_id->task_management_orb =
> 		pci_alloc_consistent(hi->host->pdev,
>                                      sizeof(struct sbp2_task_management_orb),
>                                      &scsi_id->task_management_orb_dma);
>         if (!scsi_id->task_management_orb)
> 		goto alloc_fail;
> 	SBP2_DMA_ALLOC("consistent DMA region for task management ORB");
>         
1137a1232,1239
>         
>         if (scsi_id->task_management_orb) {
> 		pci_free_consistent(hi->host->pdev,
>                                     sizeof(struct sbp2_task_management_orb),
>                                     scsi_id->task_management_orb,
>                                     scsi_id->task_management_orb_dma);
> 		SBP2_DMA_FREE("single task management orb");
> 	}
1280a1383,1385
>         HPSB_DEBUG("Login Node " NODE_BUS_FMT " scsi_id %p SCSI ID = %d LUN=%d",NODE_BUS_ARGS(hi->host, scsi_id->ne->nodeid),scsi_id,scsi_id->ud->id,scsi_id->sbp2_lun);
> 
> 
1381a1487,1488
>         
>         HPSB_DEBUG("Logout Node " NODE_BUS_FMT " scsi_id %p SCSI ID = %d LUN=%d",NODE_BUS_ARGS(hi->host, scsi_id->ne->nodeid),scsi_id,scsi_id->ud->id,scsi_id->sbp2_lun);
1441a1549,1550
>         
>         HPSB_DEBUG("Reconnect Node " NODE_BUS_FMT " scsi_id %p SCSI ID = %d LUN=%d",NODE_BUS_ARGS(hi->host, scsi_id->ne->nodeid),scsi_id,scsi_id->ud->id,scsi_id->sbp2_lun);
1507a1617,1703
> /* This function is called in order to send a task management orb to a particular SBP-2
>  * device
>  */
>                
> static int sbp2_task_management(struct scsi_id_instance_data *scsi_id, u8 function, dma_addr_t ORB_offset_addr)
> {
>     struct sbp2scsi_host_info *hi = scsi_id->hi;
>     quadlet_t data[2];
>     int error;
> 
>     SBP2_DEBUG_ENTER();
> 
>     /*
>     * Set-up task management ORB
>     */
>     scsi_id->task_management_orb->reserved1 = 0x0;
>     scsi_id->task_management_orb->reserved2 = 0x0;
>     scsi_id->task_management_orb->reserved3 = 0x0;
>     
>     /*ORB Offset ignorned for all except ABORT_TASK*/
>     
>     scsi_id->task_management_orb->ORB_offset_hi = 0x0;
>     /*scsi_id->task_management_orb->ORB_offset_lo = 0x0; */
>     scsi_id->task_management_orb->ORB_offset_lo = ORB_offset_addr; /*FIXME is this the correct way to set the ORB offset ?? ... see sbp2util_cpu_to_be32_buffer*/
> 
>     scsi_id->task_management_orb->login_ID_misc = ORB_SET_FUNCTION(function);
>     scsi_id->task_management_orb->login_ID_misc |=
>             ORB_SET_LOGIN_ID(scsi_id->login_response->length_login_ID);
> 
>     /* Notify us when complete */
>     scsi_id->task_management_orb->login_ID_misc |= ORB_SET_NOTIFY(1);
> 
>     scsi_id->task_management_orb->status_fifo_hi =
>             ORB_SET_STATUS_FIFO_HI(scsi_id->status_fifo_addr, hi->host->node_id);
>     scsi_id->task_management_orb->status_fifo_lo =
>             ORB_SET_STATUS_FIFO_LO(scsi_id->status_fifo_addr);
> 
>    /*
>     * Byte swap ORB if necessary
>     */
>     
>     sbp2util_cpu_to_be32_buffer(scsi_id->task_management_orb, sizeof(struct sbp2_task_management_orb));
> 
>     sbp2util_packet_dump(scsi_id->task_management_orb, sizeof(struct sbp2_task_management_orb),
>                          "sbp2 task_management_orb", scsi_id->task_management_orb_dma);
> 
>     data[0] = ORB_SET_NODE_ID(hi->host->node_id);
>     data[1] = scsi_id->task_management_orb_dma;
>     sbp2util_cpu_to_be32_buffer(data, 8);
> 
>     error = hpsb_node_write(scsi_id->ne,
>                             scsi_id->sbp2_management_agent_addr, data, 8);
>     if (error)
>         return error;
> 
>    /*
>     * Wait for task management orb (up to 1 second)...
>     */
>     
>     /*FIXME not sure what an appropriate timeout would be */
>     
>     if (sbp2util_access_timeout(scsi_id, HZ)) {
>         SBP2_ERR("Error sending task management orb to SBP-2 device - timed out");
>         return -EIO;
>     }
> 
> 	/*
>     * Sanity. Make sure status returned matches reconnect orb.
>         */
>     if (scsi_id->status_block.ORB_offset_lo != scsi_id->task_management_orb_dma) {
>         SBP2_ERR("Error sending task management orb to SBP-2 device - status block mismatch");
>         return -EIO;
>     }
>     
>     /*DEAD status already handled in sbp2_handle_status_write - triggers agent reset*/
>     
>     if (STATUS_TEST_RDS(scsi_id->status_block.ORB_offset_hi_misc))  /*FIXME may need to test individual status codes here*/
>     {
>         SBP2_ERR("Error sending task management orb to SBP-2 device - failed");
>         /* return -EIO;*/
>     }
> 
>     HPSB_DEBUG("Sent task management orb to SBP-2 device");
>     return 0;
> }
> 
> 
1524a1721,1739
>  * This function is called in order to perform a command reset
>  * this may also be performed using the target reset task management function
>  */
> static int sbp2_reset_start(struct scsi_id_instance_data *scsi_id)
> {
> 	quadlet_t data;
> 
> 	SBP2_DEBUG_ENTER();
> 
>         /*does it matter what gets written?
>          *FIXME use something more appropriate just for readability*/
>         
>         data = cpu_to_be32(SBP2_BUSY_TIMEOUT_VALUE); 
>         if (hpsb_node_write(scsi_id->ne, SBP2_RESET_START_ADDRESS, &data, 4))
> 		SBP2_ERR("%s error", __FUNCTION__);
> 	return 0;
> }
> 
> /*
2090a2306,2308
>         
>         /*sbp2util_dumporblists(scsi_id, command->command_orb_dma);*/
>         
2187a2406,2408
>         
>         sbp2util_dumpstatus(sb);
> 
2268a2490
>                  * Added task_management orbs
2273c2495,2496
< 		    (sb->ORB_offset_lo == scsi_id->logout_orb_dma)) {
---
>                     (sb->ORB_offset_lo == scsi_id->task_management_orb_dma) ||
>                     (sb->ORB_offset_lo == scsi_id->logout_orb_dma)) {
2557a2781,2783
>         
>         int error=0;
>         dma_addr_t orb_addr=0;
2563c2789,2794
< 
---
>             /*
>             * Initiate a fetch agent reset.
>             */
>             
>             /* sbp2_agent_reset(scsi_id, 1);*/
>             
2570,2595c2801,2856
< 		if (command) {
< 			SBP2_DEBUG("Found command to abort");
< 			pci_dma_sync_single_for_cpu(hi->host->pdev,
< 						    command->command_orb_dma,
< 						    sizeof(struct sbp2_command_orb),
< 						    PCI_DMA_TODEVICE);
< 			pci_dma_sync_single_for_cpu(hi->host->pdev,
< 						    command->sge_dma,
< 						    sizeof(command->scatter_gather_element),
< 						    PCI_DMA_BIDIRECTIONAL);
< 			sbp2util_mark_command_completed(scsi_id, command);
< 			if (command->Current_SCpnt) {
< 				command->Current_SCpnt->result = DID_ABORT << 16;
< 				command->Current_done(command->Current_SCpnt);
< 			}
< 		}
< 		spin_unlock_irqrestore(&scsi_id->sbp2_command_orb_lock, flags);
< 
< 		/*
< 		 * Initiate a fetch agent reset.
< 		 */
< 		sbp2_agent_reset(scsi_id, 1);
< 		sbp2scsi_complete_all_commands(scsi_id, DID_BUS_BUSY);
< 	}
< 
< 	return SUCCESS;
---
> 		if (command) 
>                 {
> 		    SBP2_DEBUG("Found command to abort");
>                     
>                                         
>                     pci_dma_sync_single_for_cpu(hi->host->pdev,
>                             command->command_orb_dma,
>                             sizeof(struct sbp2_command_orb),
>                             PCI_DMA_TODEVICE);
>                     pci_dma_sync_single_for_cpu(hi->host->pdev,
>                             command->sge_dma,
>                             sizeof(command->scatter_gather_element),
>                             PCI_DMA_BIDIRECTIONAL);
>                                     
>                     
>                     /*the sbp2 draft says to update RQ_FMT to 3 to signal an abort*/
>                     /*FIXME ...not sure whether any of the following code is correct though*/
>                     
>                     command->command_orb.misc|=ORB_SET_RQ_FMT(3); /*used to signal abort task to fetch agent*/
>                     wmb();/*couldn't find refernce for this - I belive it may relate to the CPU cache*/
>                     
>                     orb_addr=command->command_orb_dma;
>                             
>                     pci_dma_sync_single_for_device(hi->host->pdev, command->command_orb_dma,
>                             sizeof(struct sbp2_command_orb),
>                             PCI_DMA_TODEVICE);
>                     
>                     sbp2util_mark_command_completed(scsi_id, command);
>                     if (command->Current_SCpnt) {
>                         command->Current_SCpnt->result = DID_ABORT << 16;
>                         command->Current_done(command->Current_SCpnt);
>                     }
> 		}                                  
>                 
>                 spin_unlock_irqrestore(&scsi_id->sbp2_command_orb_lock, flags);
>                     
>                 if(orb_addr)
>                 {
>                     /* sbp2 draft says in addition to setting RQ_FMT to 3 a task management ORB should be sent*/
>                     
>                     /*FIXME ...So far this just returns function rejected (9)
>                     .... perhaps its not implemented by my target device
>                     ... perhaps I didnt fill the orb offset in correctly
>                     .... perhaps what ever has gone wrong by this point prevents it working anyway?*/
>                     
>                     error=sbp2_task_management(scsi_id,SBP2_ABORT_TASK_REQUEST,orb_addr);
>                 }
> 
>                 /*sbp2scsi_complete_all_commands(scsi_id, DID_BUS_BUSY);*/
> 	}
>         /*
>         if(error)
>             return FAILED;
>         else*/
>         
>         return SUCCESS;
2603,2614c2864,2914
< 	struct scsi_id_instance_data *scsi_id =
< 		(struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
< 
< 	SBP2_ERR("reset requested");
< 
< 	if (sbp2util_node_is_available(scsi_id)) {
< 		SBP2_ERR("Generating sbp2 fetch agent reset");
< 		sbp2_agent_reset(scsi_id, 1);
< 	}
< 
< 	return SUCCESS;
< }
---
>     struct scsi_id_instance_data *scsi_id =
>             (struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
>     
>     SBP2_DEBUG_ENTER();;
> 
>     if(sbp2_task_management(scsi_id,SBP2_ABORT_TASK_SET,0)==0)
>         sbp2scsi_complete_all_commands(scsi_id, DID_RESET);
>     sbp2_agent_reset(scsi_id, 1);    
> 
>     return SUCCESS;
> }
> 
> static int sbp2scsi_host_reset(struct scsi_cmnd *SCpnt)
> {
>     struct scsi_id_instance_data *scsi_id =
>             (struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
>     struct hpsb_host *host = scsi_id->hi->host; 
>     
>     SBP2_DEBUG_ENTER();
>     
>     /* try to force a command reset */
>     sbp2_reset_start(scsi_id);
>     
>     /*this just marks the host in a reset state which I assume forces reconnect*/
>     highlevel_host_reset(host);
>     
>     sbp2_agent_reset(scsi_id, 1);
>     
>     /*if(sbp2_task_management(scsi_id,SBP2_LOGICAL_UNIT_RESET,0)==0)*/    
>     sbp2scsi_complete_all_commands(scsi_id, DID_RESET);
> 
>     return SUCCESS;
> }
> 
> /*static int sbp2scsi_bus_reset(struct scsi_cmnd *SCpnt)
> {
>     struct scsi_id_instance_data *scsi_id =
>             (struct scsi_id_instance_data *)SCpnt->device->host->hostdata[0];
>     struct hpsb_host *host = scsi_id->hi->host;
>     
>     SBP2_DEBUG_ENTER();
>     
>     highlevel_host_reset(host);
>     
>     if(sbp2_task_management(scsi_id,SBP2_TARGET_RESET_REQUEST,0)==0)
>         sbp2scsi_complete_all_commands(scsi_id, DID_ABORT);
>         
>     sbp2_agent_reset(scsi_id, 1);
>      
>     return SUCCESS;
> }*/
2654a2955,2956
>         /*   .eh_bus_reset_handler =         sbp2scsi_bus_reset,*/
>         .eh_host_reset_handler =        sbp2scsi_host_reset,


------=_NextPart_000_784d_594b_1eb4
Content-Type: text/x-diff; name="sbp2.h.diff"
Content-Transfer-Encoding: 8bit
Content-Disposition: attachment; filename="sbp2.h.diff"

142a143,153
> struct sbp2_task_management_orb {
>     u32 ORB_offset_hi;
>     u32 ORB_offset_lo;
>     u32 reserved1;
>     u32 reserved2;    
>     u32 login_ID_misc; 
>     u32 reserved3;
>     u32 status_fifo_hi;
>     u32 status_fifo_lo;
> } __attribute__((packed));
> 
223a235
> #define SBP2_RESET_START_ADDRESS				0xfffff000000CULL
299c311,312
< 
---
>         dma_addr_t task_management_orb_dma;
>         struct sbp2_task_management_orb *task_management_orb;
373a387
> 
410a425,426
> static int sbp2_task_management(struct scsi_id_instance_data *scsi_id, u8 function, dma_addr_t ORB_offset_addr);
> static int sbp2_reset_start(struct scsi_id_instance_data *scsi_id);


------=_NextPart_000_784d_594b_1eb4--



