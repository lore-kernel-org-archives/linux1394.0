Subject: 2.6.0: Missing SBP-2 device working again! (workaround)
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
Message-Id: <1074355286.12923.12.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 17 08:00:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After further digging I got my CD-RW drive working again! Although
it is not the proper solution but it gives some ideas where the real
problem lies.

After commenting out a single line in the function sbp2_probe my
CD-RW is recognized again (still after some trouble). The problem seems
to be lying in the LUN directory area (nodemgr??).

<from sbp2.c:>
static int sbp2_probe(struct device *dev)
{
<snip>
        ud = container_of(dev, struct unit_directory, device);

        /* Don't probe UD's that have the LUN flag. We'll probe the
		LUN(s) instead. */
        if (ud->flags & UNIT_DIRECTORY_HAS_LUN_DIRECTORY)
                {
                SBP2_DEBUG("Found unit directory with LUNs,
skipping...");
                /* return -ENODEV; */		<--- *removed*
                }

Any suggestions for a real solution?

Jurgen

Full dmesg output with extra debug info I added:

ieee1394: sbp2: sbp2_module_init
sbp2: $Rev: 1085 $ Ben Collins <bcollins@debian.org>
ieee1394: sbp2: Entering: sbp2_probe
ieee1394: sbp2: sbp2_add_host
scsi3 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: sbp2_start_ud
ieee1394: sbp2: sbp2_parse_unit_directory
ieee1394: sbp2: sbp2_bogus_romvalues!!
ieee1394: sbp2: sbp2_start_device
ieee1394: sbp2: New SBP-2 device inserted, SCSI ID = 0
ieee1394: sbp2: sbp2_login_device
ieee1394: sbp2: sbp2_login_device: password_hi/lo initialized
ieee1394: sbp2: sbp2_login_device: login_response_hi/lo initialized
ieee1394: sbp2: sbp2_login_device: lun_misc initialized
ieee1394: sbp2: sbp2_login_device: passwd_resp_lengths initialized
ieee1394: sbp2: sbp2_login_device: status FIFO initialized
ieee1394: sbp2: sbp2_login_device: orb byte-swapped
ieee1394: sbp2: sbp2_login_device: login_response/status FIFO memset
ieee1394: sbp2: sbp2_login_device: prepared to write to 00000000
ieee1394: sbp2: sbp2_login_device: written
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: sbp2_remove_device
ieee1394: sbp2: sbp2_complete_all_commands
ieee1394: sbp2: SBP-2 device removed, SCSI ID = 0
ieee1394: sbp2: Entering: sbp2_probe
ieee1394: sbp2: Found unit directory with LUNs, not skipping...
ieee1394: sbp2: sbp2_add_host
ieee1394: sbp2: sbp2_start_ud
ieee1394: sbp2: sbp2_parse_unit_directory
ieee1394: sbp2: sbp2_management_agent_addr = f0030000
ieee1394: sbp2: sbp2_unit_characteristics = 1e08
ieee1394: sbp2: sbp2_device_type_and_lun = 450000
ieee1394: sbp2: sbp2_command_set_spec_id = 609e
ieee1394: sbp2: sbp2_command_set = 104d8
ieee1394: sbp2: sbp2_start_device
ieee1394: sbp2: New SBP-2 device inserted, SCSI ID = 0
ieee1394: sbp2: sbp2_login_device
ieee1394: sbp2: sbp2_login_device: password_hi/lo initialized
ieee1394: sbp2: sbp2_login_device: login_response_hi/lo initialized
ieee1394: sbp2: sbp2_query_logins: set lun to 0
ieee1394: sbp2: sbp2_login_device: lun_misc initialized
ieee1394: sbp2: sbp2_login_device: passwd_resp_lengths initialized
ieee1394: sbp2: sbp2_login_device: status FIFO initialized
ieee1394: sbp2: sbp2_login_device: orb byte-swapped
ieee1394: sbp2: sbp2_login_device: login_response/status FIFO memset
ieee1394: sbp2: sbp2_login_device: prepared to write to f0030000
ieee1394: sbp2: sbp2_login_device: written
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: command_block_agent_hi = ffc0ffff
ieee1394: sbp2: command_block_agent_lo = f0010000
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: sbp2_set_busy_timeout
ieee1394: sbp2: sbp2_agent_reset
ieee1394: sbp2: sbp2_max_speed_and_size
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 24
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No scatter/gather
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: sbp2_check_sbp2_response
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 60
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No scatter/gather
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: sbp2_check_sbp2_response
  Vendor: PLEXTOR   Model: CD-R   PX-W2410A  Rev: 1.04
  Type:   CD-ROM                             ANSI SCSI revision: 02
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 0
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No data transfer
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: CHECK CONDITION
ieee1394: sbp2: sbp2_status_to_sense_data
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
0x00 00 00 00 00 00
Current bh: sense = 70  2
ASC=3a ASCQ= 1
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x01 0x00 0x00 0x00 0x00
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 0
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No data transfer
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: CHECK CONDITION
ieee1394: sbp2: sbp2_status_to_sense_data
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
0x00 00 00 00 00 00
Current bh: sense = 70  2
ASC=3a ASCQ= 1
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x01 0x00 0x00 0x00 0x00
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 0
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No data transfer
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: CHECK CONDITION
ieee1394: sbp2: sbp2_status_to_sense_data
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
0x00 00 00 00 00 00
Current bh: sense = 70  2
ASC=3a ASCQ= 1
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x01 0x00 0x00 0x00 0x00
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 0
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No data transfer
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: CHECK CONDITION
ieee1394: sbp2: sbp2_status_to_sense_data
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
0x00 00 00 00 00 00
Current bh: sense = 70  2
ASC=3a ASCQ= 1
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x01 0x00 0x00 0x00 0x00
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 0
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No data transfer
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: CHECK CONDITION
ieee1394: sbp2: sbp2_status_to_sense_data
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
0x00 00 00 00 00 00
Current bh: sense = 70  2
ASC=3a ASCQ= 1
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x01 0x00 0x00 0x00 0x00
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 80
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No scatter/gather
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: Convert MODE_SENSE_6 to MODE_SENSE_10
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: sbp2_check_sbp2_response
ieee1394: sbp2: Modify mode sense response (10 byte version)
sr0: scsi3-mmc drive: 40x/40x writer cd/rw xa/form2 cdda tray
Attached scsi CD-ROM sr0 at scsi3, channel 0, id 0, lun 0





