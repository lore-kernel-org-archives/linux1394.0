Message-ID: <20040714133121.57884.qmail@web13602.mail.yahoo.com>
From: Balbir Singh <balbir_soni@yahoo.com>
Subject: Re: System crashes after changing bus_id
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 14 06:34:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, Phani,

Yes, I have also seen that doing a bus reset causes the
bus_id to always go to the default value of 0x3FF. Even
if you supported writing to the NODE_IDs register correctly
you might want to remove all assumptions of/about LOCAL_BUS in
the code.

Regards,
Balbir
________________________________________
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Phani Babu G.
Sent: Tuesday, July 13, 2004 10:12 AM
To: linux1394-devel@lists.sourceforge.net
Subject: System crashes after changing bus_id


Hi Steve,

I am using a OHCI Complaint 1394 Card for communicating between two systems.
When the bus_id field is changed from 3FF (the default local bus ) to 0 then
the system freezes.  
The related code is listed below. 
in csr.c, write_regs()
case CSR_NODE_IDS:
                host->csr.node_ids &= NODE_MASK << 16;
                host->csr.node_ids |= be32_to_cpu(*(data++)) & (BUS_MASK <<
16);
                host->node_id = host->csr.node_ids >> 16;
                host->driver->devctl(host, SET_BUS_ID, host->node_id >> 6);
                out;
in ohci1394.c, ohci_devctl()
case SET_BUS_ID:
                PRINT(KERN_ERR, ohci->id, "devctl command SET_BUS_ID err");
                break;
Is there any specific reason for not updating the bus_id field in
OHCI1394_NodeID register??
I would appreciate your comments on this.
Regards,
Phani
________________________________________
Do you Yahoo!?
New and Improved Yahoo! Mail - 100MB free storage!



		
__________________________________
Do you Yahoo!?
Yahoo! Mail Address AutoComplete - You start. We finish.
http://promotions.yahoo.com/new_mail 



