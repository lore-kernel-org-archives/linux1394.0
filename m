Message-ID: <4023E1D5.8010402@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: does start on sync work?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  6 10:51:09 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

The libraw api:

int raw1394_iso_recv_start(raw1394handle_t handle, int start_on_cycle, 
int tag_mask, int sync);

How does the last argument work? IIRC, there are two bits of sync... Do 
I set this be to the pattern I'm looking for. We're trying to capture a 
frame of data, sent by a camera. So I'm telling the camera guys to set 
the sync bit for the first packet, so we know where the frame starts. 
This is, if I remember right, the recommended/standard way to do this?

Also, this is single channel, we want to use DMA_DEFAULT in the init api?

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




