Message-ID: <20040713044218.79262.qmail@web21108.mail.yahoo.com>
From: "Phani Babu G." <phani_babu_99@yahoo.com>
Subject: System crashes after changing bus_id
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1975522146-1089693738=:77877"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 12 21:43:03 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0-1975522146-1089693738=:77877
Content-Type: text/plain; charset=us-ascii



Hi Steve,

I am using a OHCI Complaint 1394 Card for communicating between two systems. When the bus_id field is changed from 3FF (the default local bus ) to 0 then the system freezes.  

The related code is listed below. 

in csr.c, write_regs()

case CSR_NODE_IDS:
                host->csr.node_ids &= NODE_MASK << 16;
                host->csr.node_ids |= be32_to_cpu(*(data++)) & (BUS_MASK << 16);
                host->node_id = host->csr.node_ids >> 16;
                host->driver->devctl(host, SET_BUS_ID, host->node_id >> 6);
                out;

in ohci1394.c, ohci_devctl()

case SET_BUS_ID:
                PRINT(KERN_ERR, ohci->id, "devctl command SET_BUS_ID err");
                break;


Is there any specific reason for not updating the bus_id field in OHCI1394_NodeID register??

I would appreciate your comments on this.

Regards,

Phani






		
---------------------------------
Do you Yahoo!?
New and Improved Yahoo! Mail - 100MB free storage!
--0-1975522146-1089693738=:77877
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<DIV>
<BLOCKQUOTE class=replbq style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid"><BR>
<DIV>
<DIV>
<P><FONT size=2>Hi Steve,<BR><BR>I am using a OHCI Complaint 1394 Card for communicating between two systems. When the <STRONG>bus_id</STRONG> field is changed from <STRONG>3FF </STRONG>(the default local bus ) to <STRONG>0</STRONG> then the system freezes.&nbsp; </FONT></P>
<P><FONT size=2>The related code is listed below.&nbsp;</FONT></P>
<P><FONT size=2>in <STRONG>csr.c</STRONG>, <STRONG>write_regs()</STRONG></FONT></P>
<P><FONT size=2>case CSR_NODE_IDS:<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; host-&gt;csr.node_ids &amp;= NODE_MASK &lt;&lt; 16;<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; host-&gt;csr.node_ids |= be32_to_cpu(*(data++)) &amp; (BUS_MASK &lt;&lt; 16);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; host-&gt;node_id = host-&gt;csr.node_ids &gt;&gt; 16;<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; host-&gt;driver-&gt;devctl(host, SET_BUS_ID, host-&gt;node_id &gt;&gt; 6);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; out;</FONT></P>
<P><FONT size=2>in <STRONG>ohci1394.c</STRONG>, <STRONG>ohci_devctl()</STRONG></FONT></P>
<P><FONT size=2>case <STRONG>SET_BUS_ID:<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; PRINT(KERN_ERR, ohci-&gt;id, "devctl command SET_BUS_ID err");<BR></STRONG>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<BR></FONT><FONT size=2></FONT></P>
<P><FONT size=2>Is there any specific reason for not updating the <STRONG>bus_id</STRONG> field in&nbsp;<STRONG>OHCI1394_NodeID</STRONG> register??</FONT></P>
<P><FONT size=2>I would appreciate your comments on this.</FONT></P>
<P><FONT size=2>Regards,</FONT></P>
<P><FONT size=2>Phani</FONT></P></DIV></DIV>
<P></P></BLOCKQUOTE></DIV><p>
		<hr size=1>Do you Yahoo!?<br>
<a href="http://us.rd.yahoo.com/mail_us/taglines/100/*http://promotions.yahoo.com/new_mail/static/efficiency.html">New and Improved Yahoo! Mail</a> - 100MB free storage!
--0-1975522146-1089693738=:77877--



