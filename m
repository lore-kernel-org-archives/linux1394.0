Message-Id: <200307022037.h62Kbgk2008745@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: SBP2 & bus reset
In-Reply-To: <3F02FF83.7090502@caldera.fr>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  2 13:39:01 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: thierry@caldera.fr

On  2 Jul, Thierry Pierron suggested:
> * Perform a login only to request from an upper layer (from user space, [...]

If this is implemented, a logout triggered from user space would
not be too hard to add, too.

> * Use some info in the CSR rom, especially CSR_Command_Set_Specifier_ID (0x38) and
>    CSR_Command_Set (0x39) entries of unit directory. For PPDT and PWG these equals both to
>    0x005029, whereas SCSI/SBP2 it equals to 0x00609e / 0x0104d8.

Are they mandatory fields that can be expected in all SBP-2
devices? (If not, sbp2 should perhaps still login in cases where
they are not there. IOW do not login if Command_Set_Spec.ID and
Command_Set are there && are different from 0x00609e/ 0x0104d8.)
-- 
Stefan Richter
-=====-=--== -=== ---=-
http://arcgraph.de/sr/




