Message-ID: <403FCF64.7010201@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: sync bits
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 27 15:27:04 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

How exactly does use these? I thought the idea with the sync bit, was 
that if you had data alignment issues in your isoch stream, you could 
use these to align them. For example, let's say you had data which was 
in chunks, each chunk requiring N packets for the whole chunk to be 
sent, I thought the sync bit's intended use was to appear on the first 
packet of the chunk, but not subsequent ones. Furthermore, I thought the 
last parameter of raw1394_iso_recv_start was used to hold off starting 
until xmission started. But some tests we've run make it look like the 
sync field is similiar in function and operation to the tag bit. If this 
is the case, what's the point of the two different fields? And how does 
one align data? How do you make sure your reception of data starts at 
the right point, and isn't picking up data off of prior xmissions?

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




