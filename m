Message-ID: <2df346410804160530p64562142jb6b37d9f5e25dc54@mail.gmail.com>
Date: Wed, 16 Apr 2008 20:30:47 +0800
From: "JiSheng Zhang" <jszhang3@gmail.com>
Subject: [PATCH] firewire: fix sourceID read from wrong quadlet
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_18762_15679194.1208349047224"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: krh@redhat.com
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

------=_Part_18762_15679194.1208349047224
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

>>>From JiSheng Zhang <jszhang3@gmail.com>

In Asynchronous Receive Requests, the sourceID is in the second
quadlet(OHCI  specification, section 8.7.1).


--- linux-2.6.24.4/drivers/firewire/fw-transaction.c.orig    2008-04-14
20:57:48.294718721 +0800
+++ linux-2.6.24.4/drivers/firewire/fw-transaction.c    2008-04-14
20:58:07.083525930 +0800
@@ -650,7 +650,7 @@ fw_core_handle_request(struct fw_card *c
          HEADER_GET_OFFSET_HIGH(p->header[1]) << 32) | p->header[2];
     tcode       = HEADER_GET_TCODE(p->header[0]);
     destination = HEADER_GET_DESTINATION(p->header[0]);
-    source      = HEADER_GET_SOURCE(p->header[0]);
+    source      = HEADER_GET_SOURCE(p->header[1]);

     spin_lock_irqsave(&address_handler_lock, flags);
     handler = lookup_enclosing_address_handler(&address_handler_list,

------=_Part_18762_15679194.1208349047224
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

>>>From JiSheng Zhang &lt;<a href="mailto:jszhang3@gmail.com">jszhang3@gmail.com</a>&gt;<br><br>In Asynchronous Receive Requests, the sourceID is in the second quadlet(OHCI&nbsp; specification, section 8.7.1).<br><br><br>--- linux-2.6.24.4/drivers/firewire/fw-transaction.c.orig&nbsp;&nbsp;&nbsp; 2008-04-14 20:57:48.294718721 +0800<br>
+++ linux-2.6.24.4/drivers/firewire/fw-transaction.c&nbsp;&nbsp;&nbsp; 2008-04-14 20:58:07.083525930 +0800<br>@@ -650,7 +650,7 @@ fw_core_handle_request(struct fw_card *c<br>&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;HEADER_GET_OFFSET_HIGH(p-&gt;header[1]) &lt;&lt; 32) | p-&gt;header[2];<br>
&nbsp;&nbsp;&nbsp;&nbsp; tcode&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; = HEADER_GET_TCODE(p-&gt;header[0]);<br>&nbsp;&nbsp;&nbsp;&nbsp; destination = HEADER_GET_DESTINATION(p-&gt;header[0]);<br>-&nbsp;&nbsp;&nbsp; source&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; = HEADER_GET_SOURCE(p-&gt;header[0]);<br>+&nbsp;&nbsp;&nbsp; source&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; = HEADER_GET_SOURCE(p-&gt;header[1]);<br>
&nbsp;<br>&nbsp;&nbsp;&nbsp;&nbsp; spin_lock_irqsave(&amp;address_handler_lock, flags);<br>&nbsp;&nbsp;&nbsp;&nbsp; handler = lookup_enclosing_address_handler(&amp;address_handler_list,<br><br><br>

------=_Part_18762_15679194.1208349047224--



