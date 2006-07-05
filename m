Message-ID: <e6babb600607051646o68f83a06v49909d61ca2ae041@mail.gmail.com>
Date: Wed, 5 Jul 2006 16:46:18 -0700
From: "Robert Crocombe" <rcrocomb@gmail.com>
Subject: Backwards permission check in arm_write?
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_66203_15399059.1152143178280"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------=_Part_66203_15399059.1152143178280
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I set up an ARM-type area, but though writes were apparently succeeding
(data showed up on destination machine), the response was always ack_pending
and nothing else.  After some digging, I found the following conditional:

                      if (!(arm_addr->client_transactions & ARM_WRITE)) {

in arm_write() in raw1394.c.  client_transactions is set via
raw1394_arm_register, and in the call to that function in my code I have set
the flags as RAW1394_ARM_WRITE | RAW1394_ARM_READ | RAW1394_ARM_LOCK.  So it
seems like the conditional is backward, and the '!' should be removed.  If I
do this, then, indeed, I get a write response indicating completion
(recorded via DAP Firespy 810), and the return code from the writing machine
is no longer 'Resource temporarily unavailable' but simply success.

Am I missing something?  There are several other spots that seem to be
similarly inverted.

-- 
Robert Crocombe
rcrocomb@gmail.com

------=_Part_66203_15399059.1152143178280
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

I set up an ARM-type area, but though writes were apparently succeeding
(data showed up on destination machine), the response was always
ack_pending and nothing else.&nbsp; After some digging, I found the
following conditional:<br>
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
if (!(arm_addr-&gt;client_transactions &amp; ARM_WRITE)) {<br>
<br>
in arm_write() in raw1394.c.&nbsp; client_transactions is set via
raw1394_arm_register, and in the call to that function in my code I
have set the flags as RAW1394_ARM_WRITE | RAW1394_ARM_READ |
RAW1394_ARM_LOCK.&nbsp; So it seems like the conditional is backward,
and the '!' should be removed.&nbsp; If I do this, then, indeed, I get
a write response indicating completion (recorded via DAP Firespy 810),
and the return code from the writing machine is no longer 'Resource
temporarily unavailable' but simply success.<br>
<br>
Am I missing something?&nbsp; There are several other spots that seem to be similarly inverted.<br>
<br>
-- <br>
Robert Crocombe<br>
<a href="mailto:rcrocomb@gmail.com">rcrocomb@gmail.com</a><br>

------=_Part_66203_15399059.1152143178280--



