Message-ID: <4416E069.9000702@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>	<4416B19F.7040601@s5r6.in-berlin.de> <m3irqhxjw1.fsf@localhost.localdomain>
In-Reply-To: <m3irqhxjw1.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 07:30:11 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Mathieu Chouquet-Stringer wrote:
> stefanr@s5r6.in-berlin.de (Stefan Richter) writes:
>>For the iPod problem, I suggest we fetch
>>	ud->vendor_id ? ud->vendor_id : ud->ne->vendor_id
>>and ud->model_id. The list of broken devices should then perhaps be
>>extended to an array of something like a
>>struct sbp2_match_breakage {
>>	u32 vendor_id;
>>	u32 model_id;
>>	u32 firmware_revision;
>>	unsigned match_flags;
>>	unsigned workaround_flags;
>>};
> 
> One question: what would you store and how would you use match_flags? The
> same thing / same way the USB people use it?

match_flags would signal which of vendor_id, model_id, firmware_revision 
should be looked at for each blacklist entry.

However on second thought, match_flags can be omitted. If one of the 
keys is 0, we ignore it.

const static sbp2_match_breakage sbp2_breakage_list[] = {
	/* TSB42AA9 */
	{0, 0, 0x00002800, SBP2_BREAKAGE_INQUIRY_36 | SBP2_BREAKAGE_MODE_SENSE_8},
	/* some Initio bridges */
	{0, 0, 0x00000200, SBP2_BREAKAGE_INQUIRY_36},
	/* Symbios bridge */
	{0, 0, 0x00a0b800, SBP2_BREAKAGE_128K_MAX_TRANSFER},
	/* Apple iPod */
	{0x000a27, 0x??????, 0, SBP2_BREAKAGE_READ_CAPACITY}
};

In sbp2_parse_unit_directory(), as replacement for the current loop over 
sbp2_breakage_list:

	struct sbp2_match_breakage *l = sbp2_breakage_list;

	/* All non-zero members of sbp2_breakage_list[i] must match. */
	for (; l < sbp2_breakage_list + ARRAY_SIZE(sbp2_breakage_list); l++) {
		if (l->firmware_revision &&
		    (firmware_revision & 0xffff00) != l->firmware_revision)
			continue;
		if (l->vendor_id &&
		    (ud->vendor_id ? ud->vendor_id : ud->ne->vendor_id)
		    != l->vendor_id)
			continue;
		if (l->model_id &&
		    ud->model_id != l->model_id)
			continue;
		workarounds |= l->workaround_flags;
		break;
	}

...or something more elegant.

Plus the necessary additions in sbp2.h and sbp2scsi_slave_configure().
-- 
Stefan Richter
-=====-=-==- --== -===-
http://arcgraph.de/sr/



