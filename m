Message-ID: <3F03DD55.60807@caldera.fr>
From: Thierry Pierron <thierry@caldera.fr>
MIME-Version: 1.0
Subject: Re: SBP2 & bus reset
References: <200307022037.h62Kbgk2008745@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 00:39:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:

>>* Use some info in the CSR rom, especially CSR_Command_Set_Specifier_ID (0x38) and
>>   CSR_Command_Set (0x39) entries of unit directory. For PPDT and PWG these equals both to
>>   0x005029, whereas SCSI/SBP2 it equals to 0x00609e / 0x0104d8.
> 
> 
> Are they mandatory fields that can be expected in all SBP-2
> devices? (If not, sbp2 should perhaps still login in cases where
> they are not there. IOW do not login if Command_Set_Spec.ID and
> Command_Set are there && are different from 0x00609e/ 0x0104d8.)

That seems better, because it is not too hard to implement (I have some difficulties to
understand internal sbp2 module, otherwise I'd give you a patch since long ... )

For PPDT this is mandatory (section 8.6). For PWG, nothing is specified in the "standard", but
actually as far as I seen, only Epson is using this protocol. Every model I see, are shipped
with the same CSR ROM organisation, with this two entries set as above-mentionned. I think this
proto is too badly designed, to be used by another manufacturer (actually, it seems to be a
very early draft of PPDT).

For SCSI/SBP2, this is hopefully mandatory (annex B.3.1 and B.3.2):
"SCSI targets shall have a command_set_spec_ID value of 0x00609E"
"SCSI targets shall have a command_set value of 0x0104D8"

Although, I see only a few SCSI/SBP2 devices. Anyway it could be fine to not login into a
device that report values for such entries different that SBP2 has specified for
SCSI-compliant one (possibly, autologin for those which don't report something).

Remember the problem ! Autologin to device that do not support SCSI command set may cause the
device to be unusable with sbp2 module loaded ! Not really fun.

Thank for planning a such feature.

Thierry Pierron




