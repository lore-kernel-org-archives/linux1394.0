Message-ID: <402441AD.4050105@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: raw1394_iso_recv_flush()
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  6 18:09:08 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

What is the correct way to use the subject?

I want to sync off the sync bit of a start of frame, then loop_iterate 
to get data. But that might not drain the bus. So I have to call this 
guy. But I need to have timeout too, so I precursor any loop_iterate 
with a 5 second poll(). What exactly is the pattern one would use to get 
all of a fixed amount of data as quick as possible, but also support the 
timeout of 5 seconds? I don't want to wait 5 seconds to get all the data 
when it's really there.

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




