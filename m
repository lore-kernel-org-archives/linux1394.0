Message-ID: <e6babb600607061139l190510ddv714ae8915ecfb543@mail.gmail.com>
Date: Thu, 6 Jul 2006 11:39:14 -0700
From: "Robert Crocombe" <rcrocomb@gmail.com>
Subject: Fwd: Backwards permission check in arm_write?
In-Reply-To: <e6babb600607051646o68f83a06v49909d61ca2ae041@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_3771_5489046.1152211154378"
References: <e6babb600607051646o68f83a06v49909d61ca2ae041@mail.gmail.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

------=_Part_3771_5489046.1152211154378
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Robert Crocombe <rcrocomb@gmail.com>

I set up an ARM-type area, but though writes were apparently succeeding
(data showed up on destination machine), the response was always ack_pending
and nothing else.

Further digging makes me thing that I am mistaken.  However, it does seem
like it is necessary to insert an assignment to set rcode in arm_write() for
cases where a call to the callback registered via raw1394_arm_register() is
made.  Something like:

--- /home/rcrocomb/kernel/orig-2.6.16/drivers/ieee1394/raw1394.c
2006-07-05 16:19:51.097256892 -0700
+++ /home/rcrocomb/kernel/linux-2.6.16/drivers/ieee1394/raw1394.c
2006-07-06 11:27:28.306254612 -0700
@@ -1239,6 +1239,7 @@
                            sizeof(struct arm_request_response) +
                            sizeof(struct arm_request));
                queue_complete_req(req);
+                rcode= RCODE_COMPLETE;
        }
        spin_unlock_irqrestore(&host_info_lock, irqflags);
        return (rcode);

If this is done, then in handle_incoming_packets() in ieee_core.c, the test
within the TCODE_WRITEB case does make the calls to PREP_REPLY_PACKET(),
etc.  This seems much more straight-forward than my earlier suggestion.

-- 
Robert Crocombe
rcrocomb@gmail.com

------=_Part_3771_5489046.1152211154378
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<span class="gmail_quote"><b class="gmail_sendername">Robert Crocombe</b> &lt;<a href="mailto:rcrocomb@gmail.com">rcrocomb@gmail.com</a>&gt;</span><br>
<blockquote>I set up an ARM-type area, but though writes were apparently succeeding
(data showed up on destination machine), the response was always
ack_pending and nothing else.<br>
</blockquote>
<div>Further digging makes me thing that I am mistaken.&nbsp; However,
it does seem like it is necessary to insert an assignment to set rcode
in arm_write() for cases where a call to the callback registered via
raw1394_arm_register() is made.&nbsp; Something like:<br>
<br>
---
/home/rcrocomb/kernel/orig-2.6.16/drivers/ieee1394/raw1394.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
2006-07-05 16:19:51.097256892 -0700<br>
+++
/home/rcrocomb/kernel/linux-2.6.16/drivers/ieee1394/raw1394.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
2006-07-06 11:27:28.306254612 -0700<br>
@@ -1239,6 +1239,7 @@<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
sizeof(struct arm_request_response) +<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
sizeof(struct arm_request));<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; queue_complete_req(req);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rcode= RCODE_COMPLETE;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; spin_unlock_irqrestore(&amp;host_info_lock, irqflags);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return (rcode);<br>
<br>
If this is done, then in handle_incoming_packets() in ieee_core.c, the
test within the TCODE_WRITEB case does make the calls to
PREP_REPLY_PACKET(), etc.&nbsp; This seems much more straight-forward
than my earlier suggestion.<br>
<br>
-- <br></div><div><span class="sg">
Robert Crocombe<br>
<a href="mailto:rcrocomb@gmail.com" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">rcrocomb@gmail.com</a><br>

</span></div>

------=_Part_3771_5489046.1152211154378--



