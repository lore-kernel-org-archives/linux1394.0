Message-Id: <200309131101.h8DB1MBj029497@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: todo list
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 13 04:02:06 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here are two more bits to consider for http://www.linux1394.org/todo.html :

- Enable sbp2 to logout per unit, triggered from user space.

(This should probably not be done in the 2.4 branch.)

- Prevent sbp2 from login into units that do not support SCSI/SBP2.
  See thread
  http://marc.theaimsgroup.com/?l=linux1394-devel&m=105716127414766&w=2

(The initial posting of the thread even suggested to trigger all sbp2
logins from user space instead of automatic login.)

I just skimmed through sbp2.c. I am not sure, is sbp2_parse_unit_directory()
called after sbp2 logged in into a unit? If that is the case, and if the
order cannot be swapped, sbp2 should logout if
    scsi_id->sbp2_command_set_spec_id != 0x00609e ||
    scsi_id->sbp2_command_set != 0x0104d8,
shouldn't it?
-- 
Stefan Richter
-=====-=--== =--= -==-=
http://arcgraph.de/sr/




