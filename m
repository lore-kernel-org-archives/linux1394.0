Subject: Re: SBP-2 device stopped working after 2.6.0-test1 - SBP-2 debug
	loggin
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040110203652.GH31486@phunnypharm.org>
References: <1073749526.9018.10.camel@paragon.slim>
	 <20040110203652.GH31486@phunnypharm.org>
Message-Id: <1073818394.9081.15.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 11 02:52:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Below is output from dmesg with both 2.6.0-test1 and 2.6.0 with latest
IEEE1394 sources from SVN. You can see that somehow the not working
device is messed up.

Output from 2.6.0-test1:

SCSI subsystem initialized
ieee1394: sbp2: sbp2_module_init
ieee1394: sbp2: sbp2_add_host
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2scsi_queuecommand
<snip>
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2scsi_queuecommand

This is from the working MO drive:

ieee1394: sbp2: sbp2_start_ud
ieee1394: sbp2: sbp2_parse_unit_directory
ieee1394: sbp2: sbp2_firmware_revision = 28
ieee1394: sbp2: sbp2_management_agent_addr = f0030000
ieee1394: sbp2: sbp2_unit_characteristics = 3c08
ieee1394: sbp2: sbp2_command_set_spec_id = 609e
ieee1394: sbp2: sbp2_command_set = 104d8
ieee1394: sbp2: sbp2_device_type_and_lun = 470000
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
ieee1394: sbp2: command_block_agent_lo = f0100000
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: sbp2_set_busy_timeout
ieee1394: sbp2: sbp2_agent_reset
ieee1394: sbp2: sbp2_max_speed_and_size
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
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
ieee1394: sbp2: SCSI transfer size = 28
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No scatter/gather
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: sbp2_check_sbp2_response
  Vendor: IomintSA  Model: MCE3130AP-MO1300  Rev: 0011
  Type:   Optical Device                     ANSI SCSI revision: 02

This looks all very nice. Now the non-functional CD-RW drive:

ieee1394: sbp2: sbp2_add_host
ieee1394: sbp2: sbp2_start_ud
ieee1394: sbp2: sbp2_parse_unit_directory
ieee1394: sbp2: sbp2_start_device
ieee1394: sbp2: New SBP-2 device inserted, SCSI ID = 1
ieee1394: sbp2: sbp2_login_device
ieee1394: sbp2: sbp2_login_device: password_hi/lo initialized
ieee1394: sbp2: sbp2_login_device: login_response_hi/lo initialized
ieee1394: sbp2: sbp2_login_device: lun_misc initialized
ieee1394: sbp2: sbp2_login_device: passwd_resp_lengths initialized
ieee1394: sbp2: sbp2_login_device: status FIFO initialized
ieee1394: sbp2: sbp2_login_device: orb byte-swapped
ieee1394: sbp2: sbp2_login_device: login_response/status FIFO memset

This doesn't look good at all:

ieee1394: sbp2: sbp2_login_device: prepared to write to 00000000

It should be something like 0xf0030000

ieee1394: sbp2: sbp2_login_device: written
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
Current bh?: sense = 70  2
ASC=3a ASCQ= 0
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x00 0x00 0x00 0x00 0x00 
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
Current bh?: sense = 70  2
ASC=3a ASCQ= 0
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x00 0x00 0x00 0x00 0x00 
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
Current bh?: sense = 70  2
ASC=3a ASCQ= 0
Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x3a 0x00 0x00 0x00 0x00 0x00 
Attached scsi removable disk sda at scsi0, channel 0, id 0, lun 0
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: sbp2_remove_device
ieee1394: sbp2: sbp2_complete_all_commands
ieee1394: sbp2: SBP-2 device removed, SCSI ID = 1

Of course this didn't work but wait here it comes again (??):

ieee1394: sbp2: sbp2_add_host
ieee1394: sbp2: sbp2_start_ud
ieee1394: sbp2: sbp2_parse_unit_directory

This looks really good:

ieee1394: sbp2: sbp2_management_agent_addr = f0030000
ieee1394: sbp2: sbp2_unit_characteristics = 1e08
ieee1394: sbp2: sbp2_device_type_and_lun = 450000
ieee1394: sbp2: sbp2_command_set_spec_id = 609e
ieee1394: sbp2: sbp2_command_set = 104d8
ieee1394: sbp2: sbp2_start_device
ieee1394: sbp2: New SBP-2 device inserted, SCSI ID = 1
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
ieee1394: sbp2: command_block_agent_hi = ffc1ffff
ieee1394: sbp2: command_block_agent_lo = f0010000

Yes!:

ieee1394: sbp2: Logged into SBP-2 device

ieee1394: sbp2: sbp2_set_busy_timeout
ieee1394: sbp2: sbp2_agent_reset
ieee1394: sbp2: sbp2_max_speed_and_size
ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [2048]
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

It magically works now.

ieee1394: sbp2: sbp2scsi_queuecommand
ieee1394: sbp2: sbp2_send_command
ieee1394: sbp2: SCSI transfer size = 80
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No scatter/gather
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: Convert MODE_SENSE_6 to MODE_SENSE_10
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: CHECK CONDITION
ieee1394: sbp2: sbp2_status_to_sense_data
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
0x1a 00 2a 00 80 00 
Current bh?: sense = 70  6
ASC=29 ASCQ= 0
Raw sense data:0x70 0x00 0x06 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00
0x00 0x29 0x00 0x00 0x00 0x00 0x00 
sr0: scsi-1 drive
Uniform CD-ROM driver Revision: 3.12
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 1, lun 0

Now the output from 2.6.0 with the latest drivers from SVN:

ieee1394: sbp2: sbp2_module_init
sbp2: $Rev: 1085 $ Ben Collins <bcollins@debian.org>
ieee1394: sbp2: sbp2_add_host
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: sbp2_start_ud
ieee1394: sbp2: sbp2_parse_unit_directory
ieee1394: sbp2: sbp2_bogus_romvalues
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

Oops, no good:

ieee1394: sbp2: sbp2_login_device: prepared to write to 00000000
ieee1394: sbp2: sbp2_login_device: written
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: sbp2_remove_device
ieee1394: sbp2: sbp2_complete_all_commands
ieee1394: sbp2: SBP-2 device removed, SCSI ID = 0

So no CD-RW to be found. The MO works as allways:

ieee1394: sbp2: sbp2_add_host
ieee1394: sbp2: sbp2_start_ud
ieee1394: sbp2: sbp2_parse_unit_directory
ieee1394: sbp2: sbp2_firmware_revision = 28
ieee1394: sbp2: sbp2_management_agent_addr = f0030000
ieee1394: sbp2: sbp2_unit_characteristics = 3c08
ieee1394: sbp2: sbp2_command_set_spec_id = 609e
ieee1394: sbp2: sbp2_command_set = 104d8
ieee1394: sbp2: sbp2_bogus_romvalues
ieee1394: sbp2: sbp2_bogus_romvalues
ieee1394: sbp2: sbp2_device_type_and_lun = 470000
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
ieee1394: sbp2: command_block_agent_lo = f0100000
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: sbp2_set_busy_timeout
ieee1394: sbp2: sbp2_agent_reset
ieee1394: sbp2: sbp2_max_speed_and_size
ieee1394: sbp2: Node 1-00:1023: Max speed [S400] - Max payload [2048]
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
ieee1394: sbp2: SCSI transfer size = 28
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No scatter/gather
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: sbp2_handle_status_write
ieee1394: sbp2: Found status for command ORB
ieee1394: sbp2: Completing SCSI command
ieee1394: sbp2: sbp2scsi_complete_command
ieee1394: sbp2: sbp2_check_sbp2_response
  Vendor: IomintSA  Model: MCE3130AP-MO1300  Rev: 0011
  Type:   Optical Device                     ANSI SCSI revision: 02

What can this be? Somehow the device and/or whole stack gets messed up. 

Jurgen




